#!/usr/bin/env python3
import importlib.util, pathlib, tempfile, zipfile, io, json
ROOT=pathlib.Path(__file__).resolve().parents[2]
B=ROOT/'forensics'/'backend'/'reconstructed_behavior_v5'/'backend'/'services'

def load(name,path):
    spec=importlib.util.spec_from_file_location(name,path); m=importlib.util.module_from_spec(spec); spec.loader.exec_module(m); return m
results=[]
def ok(name, fn):
    try:
        detail=fn(); results.append({'test':name,'ok':True,'detail':detail})
    except Exception as e: results.append({'test':name,'ok':False,'error':repr(e)})

story=load('story',B/'story_document_route_service.py')
ok('story normalize',lambda: story.StoryDocumentRouteService(lambda *_:b'')._normalize_text('a\r\nb\x00c')=='a\nbc')
ok('story txt utf8',lambda: story.StoryDocumentRouteService(lambda *_:b'')._extract_txt('你好'.encode())=='你好')
def docx_test():
    buf=io.BytesIO()
    with zipfile.ZipFile(buf,'w') as z:
        z.writestr('[Content_Types].xml','<Types/>')
        z.writestr('word/document.xml','''<w:document xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main"><w:body><w:p><w:r><w:t>第一场</w:t></w:r></w:p></w:body></w:document>''')
    return '第一场' in story.StoryDocumentRouteService(lambda *_:b'')._extract_docx(buf.getvalue())
ok('story minimal docx',docx_test)

assets=load('assets',B/'canvas_collaboration'/'assets.py')
def asset_test():
    with tempfile.NamedTemporaryFile(suffix='.png') as f:
        f.write(b'abc'); f.flush(); d=assets.describe_source(f.name)
        return d['size']==3 and d['mime']=='image/png' and len(d['hash'])==64
ok('collaboration asset helpers',asset_test)

comfy=load('comfy',B/'comfyui_route_service_helpers.py')
ok('comfy helpers',lambda: comfy._is_truthy('yes') and comfy._join_url('http://127.0.0.1:8188/','history/1')=='http://127.0.0.1:8188/history/1')

ident=load('ident',B/'person_replacement_identity_service.py')
ok('identity cosine',lambda: ident._similarity([1,0],[1,0])==1.0 and ident._similarity([1,0],[0,1])==0.0)
def identity_test():
    samples=[
      {'shotId':'s1','personId':'p1','sourceId':'v','shotIndex':0,'personIndex':0,'detectionConfidence':.9,'cropQuality':.9,'embedding':[1,0,0]},
      {'shotId':'s2','personId':'p2','sourceId':'v','shotIndex':1,'personIndex':0,'detectionConfidence':.9,'cropQuality':.9,'embedding':[.99,.01,0]},
      {'shotId':'s1','personId':'p3','sourceId':'v','shotIndex':0,'personIndex':1,'detectionConfidence':.9,'cropQuality':.9,'embedding':[0,1,0]},
      {'shotId':'s2','personId':'p4','sourceId':'v','shotIndex':1,'personIndex':1,'detectionConfidence':.9,'cropQuality':.9,'embedding':[.01,.99,0]},
    ]
    r=ident.associate_person_embeddings(samples)
    return r['stats']['sampleCount']==4 and r['stats']['identityCount']>=2 and len(r['assignments'])==4
ok('identity association basic',identity_test)

dream=load('dream',B/'dreamina_route_service.py')
class CLI:
    def get_status(self,force_refresh=False): return {'installed':True,'loggedIn':True,'force':force_refresh}
    def get_login_runtime(self): return {'phase':'done'}
    def get_qr_png(self): return b'png'
    def query_result(self,submit_id,auto_download=False): return {'submitId':submit_id,'autoDownload':auto_download}
    def submit_text2image(self,data): return {'submitId':'x'}
class Gate:
    def check_vip_subscription_gate(self,**kw): return {'allowed':True}
    def build_subscription_denial_payload(self,d): return d
svc=dream.DreaminaRouteService(CLI(),Gate(),'video-model')
ok('dreamina status route',lambda: svc.handle_get(None,'/api/v2/dreamina/status?refresh=1')['data']['force'] is True)
ok('dreamina submit dispatch',lambda: svc.handle_post(None,'/api/v2/dreamina/text2image',b'{}')['data']['submitId']=='x')

run=load('rh',B/'runninghub_definition_service.py')
class Resp:
    status_code=200
    def json(self): return {'code':0,'data':{'webappName':'demo','nodeInfoList':[]}}
class Req:
    @staticmethod
    def post(*a,**kw): return Resp()
ok('runninghub definition',lambda: run.fetch_runninghub_definition({'resourceId':'123','sourceType':'runninghub-ai-app','providerProfileId':'p','apiKey':'k'},Req,lambda d:{'ok':d},lambda c,m:{'err':(c,m)},{'p':'https://example.com'})['ok']['data']['webappName']=='demo')

out={'passed':sum(x['ok'] for x in results),'total':len(results),'results':results}
print(json.dumps(out,ensure_ascii=False,indent=2))
(ROOT/'docs'/'BEHAVIOR_SMOKE_TEST_V5.json').write_text(json.dumps(out,ensure_ascii=False,indent=2))
if out['passed'] != out['total']: raise SystemExit(1)
