from __future__ import annotations
import json,re,sys
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'compat_server_v10'))
import app as appmod
inv=json.loads((ROOT/'docs'/'FRONTEND_API_INVENTORY_V10.json').read_text('utf-8'))

CAPTURE_ONLY={'/api/v2/{tail:path}'}
LIMITED_TEMPLATES={
 '/api/v2/desktop/{tail:path}','/api/v2/proxy/{tail:path}','/api/v2/runninghubwf/{tail:path}',
 '/api/v2/custom-providers/{tail:path}','/api/v2/custom-providers','/api/collaboration/v1/{tail:path}','/api/collaboration/v1',
 '/api/v2/object-storage/test','/api/v2/object-storage/upload','/api/v2/matting/sam3/prepare','/api/v2/matting/sam3/segment',
 '/api/v2/matting/sam3/segment_raw','/api/v2/story-workspace/assets/extract-local','/api/v2/canvas-mcp/control',
 '/api/v2/cli-providers/generate-text','/api/v2/cli-providers/generate-image','/api/v2/cli-providers/{provider}/login',
 '/api/v2/storyboard3d/model-pack/install','/api/v2/collaboration/control',
}

def route_rx(t):
    parts=[]; i=0
    for m in re.finditer(r'\{([^}:]+)(?::([^}]+))?\}', t):
        parts.append(re.escape(t[i:m.start()])); parts.append('.*' if m.group(2)=='path' else '[^/]+'); i=m.end()
    parts.append(re.escape(t[i:])); return re.compile('^'+''.join(parts)+'$')
server=[]
for r in appmod.app.routes:
    p=getattr(r,'path',None); methods=set(getattr(r,'methods',[]) or [])
    if p and p.startswith('/api'):
        server.append({'path':p,'methods':sorted(methods-{'HEAD','OPTIONS'}),'rx':route_rx(p)})

def matches(path,method=None):
    concrete=re.sub(r'\{param\}','x',path); out=[]
    for s in server:
        hit=bool(s['rx'].match(concrete))
        # A frontend literal can be only the constant prefix before runtime concatenation.
        if not hit and '{' in s['path']:
            prefix=s['path'].split('{',1)[0].rstrip('/')
            if concrete.rstrip('/')==prefix: hit=True
        if hit and (method is None or method in s['methods'] or (method=='HEAD' and 'GET' in s['methods'])):
            out.append(s)
    return out

def level(hits):
    paths=[x['path'] for x in hits]
    if any(p not in CAPTURE_ONLY|LIMITED_TEMPLATES for p in paths): return 'implemented'
    if any(p in LIMITED_TEMPLATES for p in paths): return 'limited'
    if hits:return 'captured'
    return 'missing'

# unique method routes
u={}
for item in inv['methodRoutes']:
    k=(item['method'],item['route']); x=u.setdefault(k,{'method':item['method'],'route':item['route'],'sources':set()});x['sources'].add(item['source'])
method_rows=[]
for x in u.values():
    hits=matches(x['route'],x['method']); method_rows.append({'method':x['method'],'route':x['route'],'sources':sorted(x['sources']),'level':level(hits),'matched':[{'path':h['path'],'methods':h['methods']} for h in hits]})
method_rows.sort(key=lambda x:(x['level'],x['route'],x['method']))
lit_rows=[]
for item in inv['routeLiterals']:
    hits=matches(item['route']);lit_rows.append({**item,'level':level(hits),'matched':[{'path':h['path'],'methods':h['methods']} for h in hits]})

def stats(rows):
    c={k:sum(1 for x in rows if x['level']==k) for k in ('implemented','limited','captured','missing')}; total=len(rows)
    c['total']=total;c['contractCovered']=total-c['missing'];c['contractCoveragePercent']=round(100*c['contractCovered']/total,1) if total else 100;c['implementedPercent']=round(100*c['implemented']/total,1) if total else 100;return c
out={'version':'V10','serverRouteTemplates':len(server),'methodRouteStats':stats(method_rows),'routeLiteralStats':stats(lit_rows),'methodRouteDetails':method_rows,'routeLiteralDetails':lit_rows}
(ROOT/'docs'/'WHOLE_APP_COVERAGE_V10.json').write_text(json.dumps(out,ensure_ascii=False,indent=2),encoding='utf-8')
print(json.dumps({'serverRouteTemplates':len(server),'methodRouteStats':out['methodRouteStats'],'routeLiteralStats':out['routeLiteralStats']},ensure_ascii=False,indent=2))
print('Missing literals:',[x['route'] for x in lit_rows if x['level']=='missing'])
