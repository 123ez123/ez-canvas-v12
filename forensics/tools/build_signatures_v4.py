#!/usr/bin/env python3
import json,pathlib,collections,re
ROOT=pathlib.Path('/mnt/data/SHUO_Canvas_Source_Recovery_V4')
fm=json.load(open(ROOT/'forensics/backend/native_symbols/backend_native_function_map_v4.json'))
v3=json.load(open(ROOT/'forensics/backend/backend_function_variables_v3.json'))
# only unique function name -> varnames within exact alignment modules
varlists=collections.defaultdict(lambda:collections.defaultdict(list))
for m in v3['modules']:
    for a in m.get('aligned_functions',[]):
        varlists[m['module']][a['function']].append(a['co_varnames_candidate'])

records=[]
for r in fm['functions']:
    if '$$$' in r['function_path'] or r['simple_name'] in ('lambda',None):
        # nested generated functions are kept in machine map, not signature stubs
        pass
    vals=varlists[r['module']].get(r['simple_name'],[])
    n=r.get('native_arg_slots')
    sig=None; locals_=None; confidence='arg_count_only' if n is not None else 'symbol_only'
    if n is not None and len(vals)==1 and n <= len(vals[0]):
        sig=vals[0][:n]; locals_=vals[0][n:]; confidence='high'
    elif n is not None:
        sig=[f'arg{i}' for i in range(n)]
    rec={
      'module':r['module'],'simple_name':r['simple_name'],'function_path':r['function_path'],'symbol':r['symbol'],
      'address':r['address'],'native_arg_slots':n,'parameters':sig,'locals_candidate':locals_,
      'qualname_candidates':[], 'confidence':confidence
    }
    # pull qualname from function evidence generated earlier
    records.append(rec)

# merge qualnames
fe=json.load(open(ROOT/'forensics/backend/native_symbols/backend_function_evidence_v4.json'))
qmap={x['symbol']:x.get('qualname_candidates',[]) for x in fe['functions']}
for r in records: r['qualname_candidates']=qmap.get(r['symbol'],[])

high=[r for r in records if r['confidence']=='high']
argonly=[r for r in records if r['confidence']=='arg_count_only']
out={'notes':['high = native argument slot count + unique V3 co_varnames candidate; defaults/types are not recovered.',
              'arg_count_only = only parameter count recovered; placeholder names are synthetic.',
              'Nested/generated functions remain in the full native function map.'],
     'counts':{'functions_total':len(records),'high_confidence_parameter_names':len(high),'arg_count_only':len(argonly),'symbol_only':sum(r['confidence']=='symbol_only' for r in records)},
     'functions':records}
(ROOT/'forensics/backend/native_symbols/backend_signature_recovery_v4.json').write_text(json.dumps(out,ensure_ascii=False,indent=2))

# pyi-style evidence stubs per module, only top-level/class named functions with high confidence names
stubroot=ROOT/'forensics/backend/recovered_signatures'
stubroot.mkdir(parents=True,exist_ok=True)
by=collections.defaultdict(list)
for r in high:
    if '$$$' in r['function_path']: continue
    by[r['module']].append(r)
for mod,rs in by.items():
    path=stubroot/pathlib.Path(*mod.split('.')).with_suffix('.pyi'); path.parent.mkdir(parents=True,exist_ok=True)
    classes=collections.defaultdict(list); tops=[]
    for r in rs:
        q=r['qualname_candidates'][0] if r['qualname_candidates'] else ''
        if q and '.' in q:
            cls,method=q.rsplit('.',1)
            if method==r['simple_name'] and re.match(r'^[A-Za-z_]\w*$',cls): classes[cls].append(r); continue
        tops.append(r)
    lines=['# Forensic signature reconstruction from shipped Nuitka binary.','# NOT the original source. Types/default values were not recovered.','']
    def emit(r,indent=''):
        params=', '.join(r['parameters'] or [])
        lines.append(f"{indent}# native {r['address']} | locals: {', '.join(r['locals_candidate'] or [])}")
        name=r['simple_name'] if re.match(r'^[A-Za-z_]\w*$',r['simple_name'] or '') else '_generated'
        lines.append(f'{indent}def {name}({params}): ...')
    for r in sorted(tops,key=lambda x:x['address']): emit(r); lines.append('')
    for cls,items in sorted(classes.items()):
        lines.append(f'class {cls}:')
        for r in sorted(items,key=lambda x:x['address']): emit(r,'    ')
        lines.append('')
    path.write_text('\n'.join(lines))
print(json.dumps(out['counts'],indent=2))
print('stub modules',len(by))
