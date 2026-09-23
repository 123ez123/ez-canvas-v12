from __future__ import annotations
import json,re
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
SCAN_ROOTS=[ROOT/'source'/'api',ROOT/'source'/'src',ROOT/'source'/'electron']
LOCAL_PREFIXES=('/api/v2/','/api/projects','/api/upload','/api/config','/api/generate','/api/result','/api/collaboration/v1')
LIT_RE=re.compile(r'''["'`](/api[^"'`\s\\]*)["'`]''')
CALL_PATTERNS=[
 ('GET',re.compile(r'''\bget\s*\(\s*["'`](/api[^"'`]*)["'`]''')),
 ('POST',re.compile(r'''\bpost\s*\(\s*["'`](/api[^"'`]*)["'`]''')),
 ('DELETE',re.compile(r'''\bdel\s*\(\s*["'`](/api[^"'`]*)["'`]''')),
]
FETCH_RE=re.compile(r'''\bfetch\s*\(\s*(?:buildApiUrl\s*\(\s*)?["'`](/api[^"'`]*)["'`]''')

def norm(s):
    s=s.strip()
    if not s.startswith(LOCAL_PREFIXES): return None
    s=s.split('#',1)[0].split('?',1)[0]
    s=re.sub(r'\$\{[^}]+\}','{param}',s)
    s=s.replace('{taskId}','{param}')
    s=re.sub(r'/+','/',s)
    if len(s)>1 and s.endswith('/'): s=s[:-1]
    return s

records=[]; literals={}
for base in SCAN_ROOTS:
  if not base.exists(): continue
  for path in base.rglob('*.js'):
    if '/vendor/' in path.as_posix() or '/i18n/' in path.as_posix(): continue
    text=path.read_text('utf-8',errors='ignore')
    rel=path.relative_to(ROOT/'source').as_posix()
    for method,rx in CALL_PATTERNS:
      for m in rx.finditer(text):
        r=norm(m.group(1))
        if r: records.append({'method':method,'route':r,'source':rel,'evidence':'wrapper-call'})
    for m in FETCH_RE.finditer(text):
      r=norm(m.group(1))
      if not r: continue
      tail=text[m.end():m.end()+300]
      mm=re.search(r'''method\s*:\s*["'](GET|POST|PUT|PATCH|DELETE)["']''',tail,re.I)
      records.append({'method':(mm.group(1).upper() if mm else 'GET'),'route':r,'source':rel,'evidence':'fetch-call'})
    for m in LIT_RE.finditer(text):
      r=norm(m.group(1))
      if r: literals.setdefault(r,set()).add(rel)
# dedupe
u={}
for x in records:u[(x['method'],x['route'],x['source'])]=x
records=sorted(u.values(),key=lambda x:(x['route'],x['method'],x['source']))
out={
 'version':'V10','methodSpecificCallSites':len(records),
 'uniqueMethodRoutes':len({(x['method'],x['route']) for x in records}),
 'uniqueRouteLiterals':len(literals),
 'methodRoutes':records,
 'routeLiterals':[{'route':k,'sources':sorted(v)} for k,v in sorted(literals.items())]
}
(ROOT/'docs'/'FRONTEND_API_INVENTORY_V10.json').write_text(json.dumps(out,ensure_ascii=False,indent=2),encoding='utf-8')
print(json.dumps({k:out[k] for k in ('methodSpecificCallSites','uniqueMethodRoutes','uniqueRouteLiterals')},indent=2))
