#!/usr/bin/env python3
import re, json, os, pathlib, collections
ROOT=pathlib.Path(__file__).resolve().parents[2]
DIS=ROOT/'forensics'/'backend'/'disassembly_by_module'
OUT=ROOT/'forensics'/'backend'/'cfg_v5'
FUNC_RE=re.compile(r'^([0-9a-fA-F]+) <([^>]+)>:$')
INS_RE=re.compile(r'^([0-9a-fA-F]+):\s+([a-zA-Z0-9.]+)\s*(.*)$')
TARGET_RE=re.compile(r'0x([0-9a-fA-F]+)')
COND_PREFIX=('b.','cbz','cbnz','tbz','tbnz')
UNCOND={'b','br','ret'}
CALLS={'bl','blr'}

def parse_file(path):
    module=str(path.relative_to(DIS)).replace(os.sep,'.')[:-4]
    funcs=[]; cur=None
    for raw in path.read_text(errors='replace').splitlines():
        m=FUNC_RE.match(raw.strip())
        if m:
            if cur: funcs.append(cur)
            cur={'module':module,'address':int(m.group(1),16),'symbol':m.group(2),'instructions':[]}
            continue
        if cur:
            m=INS_RE.match(raw.strip())
            if m:
                addr=int(m.group(1),16); op=m.group(2); args=m.group(3)
                cur['instructions'].append({'address':addr,'op':op,'args':args,'text':raw.strip()})
    if cur: funcs.append(cur)
    return funcs

def build_cfg(fn):
    ins=fn['instructions']
    if not ins: return None
    addrs=[i['address'] for i in ins]; aset=set(addrs)
    leaders={addrs[0]}
    branches=[]; calls=[]
    for idx,i in enumerate(ins):
        op=i['op']; args=i['args']; target=None
        mt=TARGET_RE.search(args)
        if mt: target=int(mt.group(1),16)
        is_cond=op.startswith('b.') or op in ('cbz','cbnz','tbz','tbnz')
        is_uncond=op in ('b','br','ret')
        if op in CALLS:
            calls.append({'from':i['address'],'op':op,'target':target,'args':args})
        if is_cond or is_uncond:
            branches.append({'from':i['address'],'op':op,'target':target})
            if target in aset: leaders.add(target)
            if idx+1<len(ins) and (is_cond or op in ('b','br','ret')): leaders.add(ins[idx+1]['address'])
    leaders=sorted(leaders)
    # blocks by leader ranges
    addr_to_idx={a:n for n,a in enumerate(addrs)}
    blocks=[]
    for bi,start in enumerate(leaders):
        si=addr_to_idx[start]
        ei=(addr_to_idx[leaders[bi+1]] if bi+1<len(leaders) else len(ins))
        chunk=ins[si:ei]
        if not chunk: continue
        blocks.append({'id':f'B{bi}','start':chunk[0]['address'],'end':chunk[-1]['address'],'instruction_count':len(chunk),'instructions':chunk})
    by_start={b['start']:b for b in blocks}
    addr_block={}
    for b in blocks:
        for i in b['instructions']: addr_block[i['address']]=b['id']
    edges=[]
    for idx,b in enumerate(blocks):
        last=b['instructions'][-1]; op=last['op']; mt=TARGET_RE.search(last['args']); target=int(mt.group(1),16) if mt else None
        cond=op.startswith('b.') or op in ('cbz','cbnz','tbz','tbnz')
        if cond:
            if target in by_start: edges.append({'from':b['id'],'to':by_start[target]['id'],'kind':'branch','condition':op})
            if idx+1<len(blocks): edges.append({'from':b['id'],'to':blocks[idx+1]['id'],'kind':'fallthrough','condition':f'not {op}'})
        elif op=='b':
            if target in by_start: edges.append({'from':b['id'],'to':by_start[target]['id'],'kind':'jump'})
        elif op in ('ret','br'):
            pass
        else:
            if idx+1<len(blocks): edges.append({'from':b['id'],'to':blocks[idx+1]['id'],'kind':'fallthrough'})
    # complexity proxy E-N+2 for connected-ish graph, minimum 1
    complexity=max(1,len(edges)-len(blocks)+2)
    return {'module':fn['module'],'symbol':fn['symbol'],'address':fn['address'],'instruction_count':len(ins),'basic_blocks':blocks,'edges':edges,'calls':calls,'branch_count':len(branches),'cyclomatic_proxy':complexity}

def dot(cfg):
    lines=['digraph CFG {','  rankdir=TB;','  node [shape=box,fontname="Menlo",fontsize=9];']
    for b in cfg['basic_blocks']:
        label=f"{b['id']}\\n0x{b['start']:x}–0x{b['end']:x}\\n{b['instruction_count']} ins"
        lines.append(f'  {b["id"]} [label="{label}"];')
    for e in cfg['edges']:
        lab=e.get('condition',e['kind'])
        lines.append(f'  {e["from"]} -> {e["to"]} [label="{lab}"];')
    lines.append('}')
    return '\n'.join(lines)

def main():
    OUT.mkdir(parents=True,exist_ok=True)
    allcfg=[]
    for p in DIS.rglob('*.asm'):
        for fn in parse_file(p):
            c=build_cfg(fn)
            if c: allcfg.append(c)
    primary=[c for c in allcfg if '.cold.' not in c['symbol']]
    cold=[c for c in allcfg if '.cold.' in c['symbol']]
    summary=[]
    for c in allcfg:
        summary.append({k:c[k] for k in ('module','symbol','address','instruction_count','branch_count','cyclomatic_proxy')} | {'basic_block_count':len(c['basic_blocks']),'edge_count':len(c['edges']),'call_count':len(c['calls'])})
    (OUT/'backend_cfg_index_v5.json').write_text(json.dumps(summary,ensure_ascii=False,indent=2))
    # detailed JSON for all functions, module-grouped
    grouped=collections.defaultdict(list)
    for c in allcfg: grouped[c['module']].append(c)
    detail=OUT/'by_module'; detail.mkdir(exist_ok=True)
    for m,items in grouped.items():
        compact=[]
        for c in items:
            compact.append({
                'module': c['module'], 'symbol': c['symbol'], 'address': c['address'],
                'instruction_count': c['instruction_count'], 'branch_count': c['branch_count'],
                'cyclomatic_proxy': c['cyclomatic_proxy'],
                'basic_blocks': [
                    {'id': b['id'], 'start': b['start'], 'end': b['end'], 'instruction_count': b['instruction_count']}
                    for b in c['basic_blocks']
                ],
                'edges': c['edges'],
                'calls': [
                    {'from': x['from'], 'op': x['op'], 'target': x['target']} for x in c['calls']
                ],
            })
        path=detail/(m.replace('.','__')+'.json')
        path.write_text(json.dumps(compact,ensure_ascii=False,separators=(',',':')))
    # DOT for high-value functions (largest/complex within selected modules)
    selected_prefixes=(
      'backend.services.story_document_route_service',
      'backend.services.canvas_collaboration.assets',
      'backend.services.canvas_collaboration.document',
      'backend.services.canvas_collaboration.room_service',
      'backend.services.media_file_route_service',
      'backend.services.local_media_processing_route_service',
      'backend.services.comfyui_route_service',
      'backend.services.runninghub_definition_service',
      'backend.services.person_replacement_model_pack_route_service',
      'backend.services.dreamina_route_service',
      'backend.services.dreamina_cli_service',
    )
    dots=OUT/'selected_dot'; dots.mkdir(exist_ok=True)
    picks=[]
    for m in selected_prefixes:
        candidates=[c for c in primary if c['module']==m]
        candidates=sorted(candidates,key=lambda c:(c['cyclomatic_proxy'],c['instruction_count']),reverse=True)[:12]
        for c in candidates:
            safe=c['symbol'].replace('/','_').replace('$','_').replace('<','').replace('>','')
            (dots/(safe+'.dot')).write_text(dot(c))
            picks.append({k:c[k] for k in ('module','symbol','address','instruction_count','branch_count','cyclomatic_proxy')} | {'basic_block_count':len(c['basic_blocks']),'edge_count':len(c['edges'])})
    (OUT/'selected_cfg_targets_v5.json').write_text(json.dumps(picks,ensure_ascii=False,indent=2))
    counts={'function_labels_total':len(allcfg),'primary_functions':len(primary),'cold_blocks_as_symbols':len(cold),'modules':len(grouped),'primary_basic_blocks':sum(len(c['basic_blocks']) for c in primary),'primary_edges':sum(len(c['edges']) for c in primary),'primary_calls':sum(len(c['calls']) for c in primary),'selected_dot':len(picks)}
    (OUT/'cfg_stats_v5.json').write_text(json.dumps(counts,indent=2))
    print(json.dumps(counts,indent=2))
if __name__=='__main__': main()
