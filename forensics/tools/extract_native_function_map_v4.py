#!/usr/bin/env python3
import json, re, bisect, pathlib, collections, sys
from typing import List, Dict, Tuple

SYMS = pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else pathlib.Path('/mnt/data/shuo_v4_symbols.txt')
DISASM_FILES = [pathlib.Path(x) for x in sys.argv[2:]] or [pathlib.Path('/mnt/data/backend_normal_disasm_v4.txt'), pathlib.Path('/mnt/data/backend_tail_disasm_v4.txt')]
OUTDIR = pathlib.Path('/mnt/data/SHUO_Canvas_Source_Recovery_V4/forensics/backend')
OUTDIR.mkdir(parents=True, exist_ok=True)

sym_re = re.compile(r'^([0-9a-fA-F]+)\s+([^\n]*?)\s(_?\S+)$')
funcs=[]
all_f=[]
make=[]
module_code=[]
var_accessors=[]
for raw in SYMS.read_text(errors='ignore').splitlines():
    m=sym_re.match(raw.strip())
    if not m: continue
    addr=int(m.group(1),16); attrs=m.group(2); name=m.group(3)
    is_f = ' F ' in (' '+attrs+' ')
    if is_f:
        all_f.append((addr,name))
    if name.startswith('_impl_backend$'):
        funcs.append((addr,name))
    elif name.startswith('_MAKE_FUNCTION_backend$'):
        make.append((addr,name))
    elif name.startswith('_module_code_backend$'):
        module_code.append((addr,name))
    elif name.startswith('_module_var_accessor_backend$'):
        var_accessors.append((addr,name))

all_f.sort()
unique_addrs=sorted(set(a for a,_ in all_f))

def next_addr(a):
    i=bisect.bisect_right(unique_addrs,a)
    return unique_addrs[i] if i<len(unique_addrs) else None

def parse_impl(name):
    body=name[len('_impl_'):]
    mod, _, fpart = body.partition('$$$')
    module=mod.replace('$','.')
    cold=None
    m=re.search(r'\.cold\.(\d+)$', fpart)
    if m:
        cold=int(m.group(1)); fpart=fpart[:m.start()]
    # every nested function marker becomes a path segment
    parts=[]
    rest=fpart
    for mm in re.finditer(r'(?:^|\$\$\$)(function__\d+_[^$]+|genobj__\d+_[^$]+|genexpr__\d+_[^$]+|listcomp__\d+_[^$]+|dictcomp__\d+_[^$]+|setcomp__\d+_[^$]+)', rest):
        parts.append(mm.group(1))
    simple=None
    if parts:
        simple=re.sub(r'^(?:function|genobj|genexpr|listcomp|dictcomp|setcomp)__\d+_','',parts[-1])
    return module,fpart,parts,simple,cold

# Parse disassembly calls for backend implementation labels.
call_map=collections.defaultdict(list)
dyn_calls=collections.Counter()
insn_counts=collections.Counter()
branch_counts=collections.Counter()
label_re=re.compile(r'^([0-9a-fA-F]+) <([^>]+)>:$')
call_re=re.compile(r'\bbl\s+0x[0-9a-fA-F]+\s+<([^>]+)>')
branch_re=re.compile(r'\bb(?:\.[a-z]+)?\s+0x[0-9a-fA-F]+\s+<([^>]+)>')
cur=None
for fp in DISASM_FILES:
    if not fp.exists(): continue
    with fp.open(errors='ignore') as f:
        for line in f:
            s=line.strip()
            lm=label_re.match(s)
            if lm:
                lab=lm.group(2)
                cur=lab if lab.startswith('_impl_backend$') else None
                continue
            if not cur: continue
            if ':' in s:
                insn_counts[cur]+=1
            cm=call_re.search(s)
            if cm:
                call_map[cur].append(cm.group(1)); continue
            if '\tblr\t' in line or re.search(r'\bblr\b',s):
                dyn_calls[cur]+=1
            bm=branch_re.search(s)
            if bm and bm.group(1).startswith('_impl_backend$'):
                branch_counts[cur]+=1

# Group cold symbols by parent.
cold_by_parent=collections.defaultdict(list)
records=[]
for addr,name in sorted(funcs):
    module,fpath,parts,simple,cold=parse_impl(name)
    na=next_addr(addr)
    rec={
        'address': f'0x{addr:016x}',
        'address_int': addr,
        'symbol': name,
        'module': module,
        'function_path': fpath,
        'segments': parts,
        'simple_name': simple,
        'cold_index': cold,
        'is_cold': cold is not None,
        'size_to_next_symbol': (na-addr if na else None),
        'next_symbol_address': (f'0x{na:016x}' if na else None),
        'instruction_lines': insn_counts.get(name,0),
        'dynamic_calls': dyn_calls.get(name,0),
    }
    c=collections.Counter(call_map.get(name,[]))
    rec['calls']=[{'symbol':k,'count':v} for k,v in c.most_common()]
    rec['backend_calls']=[{'symbol':k,'count':v} for k,v in c.most_common() if k.startswith('_impl_backend$')]
    rec['backend_support_calls']=[{'symbol':k,'count':v} for k,v in c.most_common() if 'backend$' in k and not k.startswith('_impl_backend$')]
    rec['nuitka_helper_calls']=[{'symbol':k,'count':v} for k,v in c.most_common() if k.startswith('_') and 'backend$' not in k and not k.startswith('_Py')]
    rec['python_capi_calls']=[{'symbol':k,'count':v} for k,v in c.most_common() if k.startswith('_Py')]
    records.append(rec)
    if cold is not None:
        parent=name.rsplit('.cold.',1)[0]
        cold_by_parent[parent].append(rec)

base=[r for r in records if not r['is_cold']]
for r in base:
    r['cold_blocks']=[{'address':x['address'],'cold_index':x['cold_index'],'size_to_next_symbol':x['size_to_next_symbol']} for x in cold_by_parent.get(r['symbol'],[])]

# module summaries
mods=collections.defaultdict(lambda:{'functions':0,'cold_blocks':0,'instruction_lines':0,'machine_bytes':0,'backend_call_edges':0})
for r in records:
    m=mods[r['module']]
    if r['is_cold']: m['cold_blocks']+=1
    else: m['functions']+=1
    m['instruction_lines']+=r['instruction_lines']
    if r['size_to_next_symbol'] and r['size_to_next_symbol']<0x100000:
        m['machine_bytes']+=r['size_to_next_symbol']
    m['backend_call_edges']+=sum(x['count'] for x in r['backend_calls'])

payload={
    'source_symbol_file':str(SYMS),
    'disassembly_files':[str(x) for x in DISASM_FILES],
    'counts':{
        'backend_impl_symbols_total':len(records),
        'backend_base_impl_functions':len(base),
        'backend_cold_impl_blocks':len(records)-len(base),
        'make_function_symbols':len(make),
        'module_code_symbols':len(module_code),
        'module_var_accessors':len(var_accessors),
        'modules_with_impls':len(mods),
    },
    'modules':dict(sorted(mods.items())),
    'functions':base,
    'cold_symbols':[r for r in records if r['is_cold']],
    'make_function_symbols':[{'address':f'0x{a:016x}','symbol':n} for a,n in sorted(make)],
    'module_code_symbols':[{'address':f'0x{a:016x}','symbol':n} for a,n in sorted(module_code)],
    'module_var_accessors':[{'address':f'0x{a:016x}','symbol':n} for a,n in sorted(var_accessors)],
}

native_dir=OUTDIR/'native_symbols'; native_dir.mkdir(exist_ok=True)
(native_dir/'backend_native_function_map_v4.json').write_text(json.dumps(payload,ensure_ascii=False,indent=2))

# compact call graph
cg=[]
for r in base:
    for x in r['backend_calls']:
        cg.append({'source':r['symbol'],'source_module':r['module'],'target':x['symbol'],'count':x['count']})
call_dir=OUTDIR/'native_call_graph'; call_dir.mkdir(exist_ok=True)
(call_dir/'backend_native_call_graph_v4.json').write_text(json.dumps({'edges':cg},ensure_ascii=False,indent=2))

# TSV helpful for humans
with (native_dir/'backend_native_function_map_v4.tsv').open('w') as f:
    f.write('module\tfunction\taddress\tsize_to_next_symbol\tinstruction_lines\tdynamic_calls\tcold_blocks\n')
    for r in base:
        f.write(f"{r['module']}\t{r['function_path']}\t{r['address']}\t{r['size_to_next_symbol']}\t{r['instruction_lines']}\t{r['dynamic_calls']}\t{len(r['cold_blocks'])}\n")

print(json.dumps(payload['counts'],indent=2))
print('call edges',len(cg))
