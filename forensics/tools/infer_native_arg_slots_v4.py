#!/usr/bin/env python3
import re,json,pathlib,sys,collections
ROOT=pathlib.Path('/mnt/data/SHUO_Canvas_Source_Recovery_V4')
fm_path=ROOT/'forensics/backend/native_symbols/backend_native_function_map_v4.json'
fm=json.load(open(fm_path))
base_syms={r['symbol'] for r in fm['functions']}
label_re=re.compile(r'^[0-9a-fA-F]+ <([^>]+)>:$')
mem_re=re.compile(r'\[(x2|w2)(?:,\s*#(0x[0-9a-fA-F]+|\d+))?\]')
cur=None; slots={}; active=False; insn_seen=0
for fn in sys.argv[1:]:
 p=pathlib.Path(fn)
 if not p.exists(): continue
 for line in p.open(errors='ignore'):
  s=line.strip(); lm=label_re.match(s)
  if lm:
   name=lm.group(1); cur=name if name in base_syms else None; active=bool(cur); insn_seen=0; continue
  if not active or ':' not in s: continue
  text=s.split(':',1)[1].strip(); insn_seen += 1
  # collect arg-array loads from x2
  mm=mem_re.search(text)
  if mm:
   off=int(mm.group(2),0) if mm.group(2) else 0
   if re.match(r'ldp\b',text): count=2
   elif re.match(r'ldr\b|ldur\b',text): count=1
   else: count=0
   if count:
    slots[cur]=max(slots.get(cur,0),off//8+count)
  # x2 is repurposed for MAKE_FUNCTION_FRAME / runtime calls after args are copied.
  # Stop at first instruction that writes x2/w2 from something other than the original x2 arg array.
  # Accept stp/str stores and comparisons as non-writes.
  mwrite=re.match(r'(?:mov|ldr|ldur|add|sub|adrp|adr|orr|and|eor|ubfx|sxtw|uxtw)\s+(x2|w2)\b',text)
  if mwrite:
   # if this is "ldr x2, [x2,...]" it still transforms x2 and ends reliable scanning after accounting for it.
   active=False; continue
  if '_MAKE_FUNCTION_FRAME' in text or insn_seen>120:
   active=False

hist=collections.Counter(slots.values())
for r in fm['functions']: r['native_arg_slots']=slots.get(r['symbol'])
fm['counts']['functions_with_native_arg_slots']=len(slots)
fm['arg_slot_histogram']={str(k):v for k,v in sorted(hist.items())}
fm_path.write_text(json.dumps(fm,ensure_ascii=False,indent=2))
(ROOT/'forensics/backend/native_symbols/native_arg_slots_v4.json').write_text(json.dumps({'count':len(slots),'histogram':dict(sorted(hist.items())),'functions':slots},ensure_ascii=False,indent=2))
print('inferred',len(slots),'of',len(base_syms),'hist',dict(sorted(hist.items())))
