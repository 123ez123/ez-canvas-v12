#!/usr/bin/env python3
import re, pathlib, sys
out=pathlib.Path('/mnt/data/SHUO_Canvas_Source_Recovery_V4/forensics/backend/disassembly_by_module')
out.mkdir(parents=True,exist_ok=True)
label=re.compile(r'^([0-9a-fA-F]+) <(_impl_backend\$([^>]+))>:$')
handles={}
counts={}
try:
  for name in sys.argv[1:]:
    p=pathlib.Path(name)
    if not p.exists(): continue
    current=None
    for line in p.open(errors='ignore'):
      m=label.match(line.strip())
      if m:
        sym=m.group(2)
        body=sym[len('_impl_'):]
        mod=body.split('$$$',1)[0].replace('$','.')
        current=mod
        if mod not in handles:
          rel=pathlib.Path(*mod.split('.')).with_suffix('.asm')
          dest=out/rel; dest.parent.mkdir(parents=True,exist_ok=True)
          handles[mod]=dest.open('w')
          handles[mod].write(f'; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend\n; module: {mod}\n; NOT original source code.\n\n')
          counts[mod]=0
        handles[mod].write(line); counts[mod]+=1
        continue
      # Any new non-backend top-level function label ends capture.
      if re.match(r'^[0-9a-fA-F]+ <[^>]+>:$', line.strip()):
        current=None
        continue
      if current:
        handles[current].write(line); counts[current]+=1
finally:
  for f in handles.values(): f.close()
print('modules',len(handles),'lines',sum(counts.values()))
for mod,n in sorted(counts.items(), key=lambda x:x[1], reverse=True)[:15]: print(n,mod)
