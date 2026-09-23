#!/usr/bin/env python3
import json, pathlib, re, collections
ROOT=pathlib.Path('/mnt/data/SHUO_Canvas_Source_Recovery_V4')
fm=json.load(open(ROOT/'forensics/backend/native_symbols/backend_native_function_map_v4.json'))
vars3=json.load(open(ROOT/'forensics/backend/backend_function_variables_v3.json'))
varmap={}
for m in vars3.get('modules',[]):
    mod=m['module']
    for a in m.get('aligned_functions',[]):
        varmap[(mod,a['function'])]=a.get('co_varnames_candidate',[])

def flat_strings(x):
    out=[]
    if isinstance(x,str): out.append(x)
    elif isinstance(x,list):
        for y in x: out.extend(flat_strings(y))
    elif isinstance(x,dict):
        for k,v in x.items():
            if k not in ('_type','hex','size'): out.extend(flat_strings(k)); out.extend(flat_strings(v))
            elif k=='text' and isinstance(v,str): out.append(v)
    return out

constdir=ROOT/'forensics/backend/decoded_constants'
module_ev={}
for p in constdir.glob('*.json'):
    d=json.load(open(p)); mod=d.get('module')
    strings=[]
    for c in d.get('constants',[]): strings.extend(flat_strings(c))
    strings=list(dict.fromkeys(strings))
    module_ev[mod]={
        'source_paths':[s for s in strings if s.endswith('.py')],
        'routes':[s for s in strings if s.startswith('/api/')],
        'qualnames':[s for s in strings if '.' in s and not s.startswith('/') and len(s)<180 and not s.endswith('.py')],
        'diagnostic_strings':[s for s in strings if any(w in s.lower() for w in ['error','invalid','missing','failed','unavailable','required','too large','not found','denied','busy','timeout']) and len(s)<240],
        'string_count':len(strings),
    }

op_groups={
 'attribute':['LOOKUP_ATTRIBUTE','SET_ATTRIBUTE'],
 'subscript':['LOOKUP_SUBSCRIPT','SET_SUBSCRIPT'],
 'comparison':['RICH_COMPARE','CONTAINS'],
 'call':['CALL_FUNCTION','CALL_METHOD'],
 'dict':['MAKE_DICT','DICT_'],
 'sequence':['MAKE_LIST','MAKE_TUPLE','MAKE_SET'],
 'filesystem':['OS_PATH_','IMPORT_HARD_OS'],
 'exception':['MAKE_TRACEBACK','RAISE_','EXCEPTION','RERAISE'],
 'iteration':['ITERATOR','UNPACK','CONSIDER_THREADING'],
 'string':['UNICODE','BUILTIN_UNICODE','FORMAT'],
}
records=[]
for r in fm['functions']:
    simple=r.get('simple_name')
    # nested names like lambda aren't useful for exact V3 variable map
    vm=varmap.get((r['module'],simple),[])
    q=[]
    mev=module_ev.get(r['module'],{})
    if simple:
        for qual in mev.get('qualnames',[]):
            if qual==simple or qual.endswith('.'+simple): q.append(qual)
    counts=collections.Counter()
    for c in r.get('calls',[]):
        sym=c['symbol']; n=c['count']
        for g,needles in op_groups.items():
            if any(x in sym for x in needles): counts[g]+=n
    rec={
        'module':r['module'],'function_path':r['function_path'],'simple_name':simple,
        'symbol':r['symbol'],'address':r['address'],'size_to_next_symbol':r['size_to_next_symbol'],'native_arg_slots':r.get('native_arg_slots'),
        'instruction_lines':r['instruction_lines'],'cold_blocks':r.get('cold_blocks',[]),
        'co_varnames_candidate':vm,'qualname_candidates':q,
        'module_source_paths':mev.get('source_paths',[]),'module_routes':mev.get('routes',[]),
        'operation_fingerprint':dict(counts),
        'top_native_calls':r.get('calls',[])[:20],
        'backend_direct_calls':r.get('backend_calls',[]),
        'backend_support_calls':r.get('backend_support_calls',[])[:30],
    }
    records.append(rec)

out={'note':'Evidence-grounded function cards. co_varnames_candidate is not a guaranteed signature. Machine-code size is span to next symbol, not source LOC.',
     'counts':{'functions':len(records),'with_varnames':sum(bool(r['co_varnames_candidate']) for r in records),'with_qualname':sum(bool(r['qualname_candidates']) for r in records)},
     'module_evidence':module_ev,'functions':records}
path=ROOT/'forensics/backend/native_symbols/backend_function_evidence_v4.json'
path.write_text(json.dumps(out,ensure_ascii=False,indent=2))
print(json.dumps(out['counts'],indent=2))
