#!/usr/bin/env python3
from __future__ import annotations
import json, os, shutil, subprocess, sys, tempfile, time, traceback
from pathlib import Path
HERE=Path(__file__).resolve().parent
ROOT=HERE.parent
STATE=Path(tempfile.mkdtemp(prefix='shuo-v12-contract-'))
os.environ['SHUO_V12_STATE_DIR']=str(STATE)
sys.path.insert(0,str(HERE))
from fastapi.testclient import TestClient
from app import app
client=TestClient(app)

def _assert(v,msg='assertion failed'):
    if not v:raise AssertionError(msg)
def check(name,fn):
    try:value=fn();return {'name':name,'passed':True,'value':value}
    except Exception as exc:return {'name':name,'passed':False,'error':repr(exc),'trace':traceback.format_exc()[-2000:]}
def req(method,path,**kw):return client.request(method,path,**kw)

def main():
    tests=[]
    tests.append(check('health',lambda:(_assert(req('GET','/api/v2/_recovery/health').json()['recoveryVersion']=='V12'))))
    tests.append(check('recovery_header',lambda:(_assert(req('GET','/api/v2/_recovery/health').headers.get('x-shuo-recovery')=='V12'))))
    tests.append(check('dreamina_status',lambda:(_assert(req('GET','/api/v2/dreamina/status').status_code==200))))
    tests.append(check('comfy_prompt_validation',lambda:(_assert(req('POST','/api/v2/comfyui/prompt',json={}).status_code==400))))
    tests.append(check('person_pack_status',lambda:(_assert(req('GET','/api/v2/person-replacement/model-pack/status').status_code==200))))
    tests.append(check('story_txt_multipart',lambda:(_assert('第一场' in req('POST','/api/v2/story-workspace/document/extract',files={'file':('scene.txt','第一场\n你好'.encode(),'text/plain')}).json().get('text','')))))

    project={'projectName':'Contract Project','activeCanvasId':'canvas_1','canvases':[{'id':'canvas_1','name':'Main','nodes':[{'id':'n1'}],'edges':[]}]}
    def project_roundtrip():
        r=req('POST','/api/v2/projects/save',json=project);_assert(r.status_code==200,r.text);fn=r.json()['filename']
        got=req('GET','/api/v2/projects/'+fn);_assert(got.status_code==200 and got.json()['canvases'][0]['nodes'][0]['id']=='n1')
        listing=req('GET','/api/v2/projects').json();_assert(any(x['filename']==fn for x in listing));return fn
    tests.append(check('project_save_load_list',project_roundtrip))
    def project_empty_guard():
        r=req('POST','/api/v2/projects/save',json={'projectName':'Contract Project','activeCanvasId':'canvas_1','canvases':[]});_assert(r.status_code==409,r.text);return r.json()
    tests.append(check('project_nonempty_guard',project_empty_guard))
    def project_rename_delete():
        r=req('PATCH','/api/v2/projects/Contract%20Project.aicanvas',json={'name':'Contract Renamed'});_assert(r.status_code==200,r.text)
        _assert(req('DELETE','/api/v2/projects/Contract%20Renamed.aicanvas').status_code==200);return r.json()
    tests.append(check('project_rename_delete',project_rename_delete))

    def settings_roundtrip():
        _assert(req('POST','/api/v2/user/settings.json',json={'theme':'dark','x':7}).status_code==200)
        r=req('GET','/api/v2/user/settings.json');_assert(r.json()=={'theme':'dark','x':7});return r.json()
    tests.append(check('user_settings_roundtrip',settings_roundtrip))
    def shortcuts_roundtrip():
        req('POST','/api/v2/user/shortcuts.json',json={'save':'Cmd+S'});r=req('GET','/api/v2/user/shortcuts.json');_assert(r.json()['save']=='Cmd+S');return r.json()
    tests.append(check('user_shortcuts_roundtrip',shortcuts_roundtrip))
    def presets_roundtrip():
        req('POST','/api/v2/user/presets/settings',json={'defaultQuickCaptureNodeType':'note'})
        req('POST','/api/v2/user/presets/save',json={'nodeType':'note','title':'P1','template':'hello'})
        s=req('GET','/api/v2/user/presets/settings').json();p=req('GET','/api/v2/user/presets').json();_assert(s['defaultQuickCaptureNodeType']=='note');_assert(len(p.get('items',[]))==1)
        req('POST','/api/v2/user/presets/delete',json={'nodeType':'note','title':'P1'});_assert(req('GET','/api/v2/user/presets').json().get('items')==[]);return {'settings':s}
    tests.append(check('prompt_presets_roundtrip',presets_roundtrip))

    def asset_roundtrip():
        _assert(req('POST','/api/v2/assets/save',json={'id':'asset1','name':'Hero','category':'character'}).status_code==200)
        p=req('GET','/api/v2/assets?category=character&limit=10&offset=0').json();_assert(p['total']==1 and p['items'][0]['id']=='asset1')
        _assert(req('DELETE','/api/v2/assets/asset1.json').status_code==200);return p
    tests.append(check('asset_save_list_delete',asset_roundtrip))
    def stage_roundtrip():
        r=req('POST','/api/v2/assets/stage?filename=a.png',content=b'abc');_assert(r.status_code==200);sid=r.json()['stageId'];d=req('POST','/api/v2/assets/stage/discard',json={'stageId':sid});_assert(d.json()['removed'] is True);return {'stageId':sid}
    tests.append(check('asset_stage_discard',stage_roundtrip))
    def upload_route():
        r=req('POST','/api/upload?filename=hello.txt',files={'file':('hello.txt',b'hello','text/plain')});_assert(r.status_code==200 and r.json()['success']);return r.json()
    tests.append(check('legacy_upload',upload_route))

    def output_roundtrip():
        r=req('POST','/api/v2/save_output?ext=txt&kind=text',content=b'hello-v12',headers={'content-type':'application/octet-stream'});_assert(r.status_code==200);local=r.json()['localPath']
        page=req('GET','/api/v2/output-files?limit=20').json();_assert(any(x['localPath']==local for x in page['items']))
        head=req('HEAD','/'+local);_assert(head.status_code==200 and int(head.headers['content-length'])==len(b'hello-v12'))
        copy=req('POST','/api/v2/save_output_from_url',json={'url':'/'+local,'ext':'txt'});_assert(copy.status_code==200,copy.text)
        d=req('POST','/api/v2/output-files/delete',json={'localPaths':[local,copy.json()['localPath']]});_assert(len(d.json()['deleted'])==2);return {'deleted':d.json()['deleted']}
    tests.append(check('output_save_list_head_copy_delete',output_roundtrip))

    video=STATE/'smartclip-test.mp4'
    ffmpeg=shutil.which('ffmpeg')
    if ffmpeg:
        subprocess.run([ffmpeg,'-hide_banner','-loglevel','error','-f','lavfi','-i','testsrc=size=320x180:rate=24:duration=2','-c:v','libx264','-pix_fmt','yuv420p',str(video),'-y'],check=True)
        def smart_analysis():
            r=req('POST','/api/v2/video/smart_clip',json={'src':'smartclip-test.mp4','options':{'maxSegments':4,'fps':24,'outputMode':'analysis'}});_assert(r.status_code==200);j=r.json()['jobId'];s=req('GET','/api/v2/video/smart_clip/status',params={'jobId':j});_assert(s.json()['status']=='done' and len(s.json()['segments'])==4);return {'count':4}
        tests.append(check('smart_clip_analysis',smart_analysis))
        def smart_keyframes():
            r=req('POST','/api/v2/video/smart_clip',json={'src':'smartclip-test.mp4','options':{'maxSegments':2,'fps':24,'outputMode':'keyframes'}});j=r.json()['jobId'];s=req('GET','/api/v2/video/smart_clip/status',params={'jobId':j}).json();_assert(len(s['segments'])==2);_assert(all(x['localPath'] for x in s['segments']));_assert(all(req('HEAD','/'+x['localPath']).status_code==200 for x in s['segments']));return {'files':[x['fileName'] for x in s['segments']]}
        tests.append(check('smart_clip_keyframes',smart_keyframes))
        def smart_segments():
            r=req('POST','/api/v2/video/smart_clip',json={'src':'smartclip-test.mp4','options':{'maxSegments':2,'fps':24,'outputMode':'videoSegments'}});j=r.json()['jobId'];s=req('GET','/api/v2/video/smart_clip/status',params={'jobId':j}).json();_assert(all(x['localPath'].endswith('.mp4') for x in s['segments']));return {'count':len(s['segments'])}
        tests.append(check('smart_clip_video_segments',smart_segments))
    tests.append(check('smart_clip_missing_source',lambda:(_assert(req('POST','/api/v2/video/smart_clip',json={}).status_code==400))))
    tests.append(check('video_matting_validation',lambda:(_assert(req('POST','/api/v2/video/matting/run',json={}).status_code==400))))
    def matting_safe():
        r=req('POST','/api/v2/video/matting/run',json={'apiKey':'x','appId':'1','nodeInfoList':[{'nodeId':'1'}]});_assert(r.status_code==503 and r.json()['recoveryCode']=='EXTERNAL_NETWORK_DISABLED');return r.json()
    tests.append(check('video_matting_safe_mode',matting_safe))
    tests.append(check('runninghub_safe_mode',lambda:(_assert(req('POST','/api/v2/runninghubwf/definition',json={'resourceId':'1'}).status_code==503))))
    def route_inventory():
        routes=req('GET','/api/v2/_recovery/routes').json()['routes'];needed=['POST /api/v2/video/smart_clip','POST /api/v2/video/matting/run','GET /api/v2/projects','POST /api/v2/projects/save','GET /api/v2/assets','GET /api/v2/output-files','GET /api/v2/user/{user_path:path}'];_assert(all(x in routes for x in needed));return {'routes':len(routes)}
    tests.append(check('route_inventory_v12',route_inventory))

    # --- V12 whole-application compatibility surfaces ---
    def config_roundtrip():
        payload={'providers':{'comfyui':{'apiUrl':'http://127.0.0.1:8188'}},'marker':'v12'}
        r=req('POST','/api/config',json=payload);_assert(r.status_code==200,r.text)
        got=req('GET','/api/config').json();_assert(got.get('marker')=='v12');return got
    tests.append(check('v12_config_roundtrip',config_roundtrip))
    tests.append(check('v12_runtime_info',lambda:(_assert(req('GET','/api/v2/runtime/info').json().get('recoveryVersion')=='V12'))))
    def canvas_shortcuts():
        p={'catalog':{'save':'Cmd+S'},'revision':3,'developerMode':True};_assert(req('POST','/api/v2/canvas-shortcuts',json=p).status_code==200);g=req('GET','/api/v2/canvas-shortcuts').json();_assert(g.get('revision')==3);return g
    tests.append(check('v12_canvas_shortcuts',canvas_shortcuts))
    tests.append(check('v12_subscription_recovery',lambda:(_assert(req('GET','/api/v2/subscription/status?installId=x').json().get('recoveryBypass') is True))))
    tests.append(check('v12_update_check',lambda:(_assert(req('GET','/api/v2/update/check').json().get('updateAvailable') is False))))
    tests.append(check('v12_model_catalog',lambda:(_assert(req('GET','/api/v2/model-catalog?provider=binghuo').status_code==200))))
    def director_camera():
        c=req('POST','/api/v2/storyboard3d/director-camera',json={'action':'create','enableLan':True});_assert(c.status_code==200,c.text);t=c.json()['readToken'];_assert(req('POST','/api/v2/storyboard3d/director-camera',json={'action':'read','readToken':t}).status_code==200);_assert(req('POST','/api/v2/storyboard3d/director-camera',json={'action':'close','readToken':t}).json()['closed'] is True);return {'token':bool(t)}
    tests.append(check('v12_director_camera',director_camera))
    def secure_settings():
        _assert(req('POST','/api/v2/desktop/secure-settings/set',json={'key':'k','value':'secret'}).status_code==200);g=req('POST','/api/v2/desktop/secure-settings/get',json={'key':'k'}).json();_assert(g.get('value')=='secret');req('POST','/api/v2/desktop/secure-settings/delete',json={'key':'k'});return g
    tests.append(check('v12_secure_settings',secure_settings))
    def image_tools():
        try: from PIL import Image
        except Exception: return {'skipped':'Pillow unavailable'}
        src=STATE/'output'/'grid.png';src.parent.mkdir(parents=True,exist_ok=True);Image.new('RGB',(120,80),(120,60,30)).save(src)
        d=req('POST','/api/v2/images/derivatives/ensure',json={'localPath':'output/grid.png'});_assert(d.status_code==200,d.text);dj=d.json();_assert(dj.get('thumbLocalPath') and req('HEAD','/'+dj['thumbLocalPath']).status_code==200)
        c=req('POST','/api/v2/grid_tiles/crop',json={'localPath':'output/grid.png','cols':3,'rows':2,'ext':'jpg'});_assert(c.status_code==200,c.text);cj=c.json();_assert(len(cj.get('tiles',[]))==6);return {'tiles':6,'thumb':dj['thumbLocalPath']}
    tests.append(check('v12_image_tools',image_tools))
    def unrecovered_contract():
        r=req('POST','/api/v2/desktop/dialog/select-directory',json={});_assert(r.status_code==501 and r.json().get('recoveryCode')=='DESKTOP_ONLY');u=req('GET','/api/v2/some-future-route');_assert(u.status_code==501 and u.json().get('recoveryCode')=='NOT_RECONSTRUCTED');return {'desktop':r.status_code,'generic':u.status_code}
    tests.append(check('v12_structured_unrecovered',unrecovered_contract))
    def telemetry():
        req('GET','/api/v2/runtime/info');r=req('GET','/api/v2/_recovery/telemetry?limit=50');_assert(r.status_code==200);items=r.json().get('items',[]);_assert(any(x.get('path')=='/api/v2/runtime/info' for x in items));return {'items':len(items)}
    tests.append(check('v12_request_telemetry',telemetry))
    result={'passed':sum(x['passed'] for x in tests),'total':len(tests),'tests':tests,'generatedAt':time.time(),'stateDirWasTemporary':True}
    (ROOT/'docs'/'COMPAT_HTTP_TESTS_V12.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf-8')
    print(json.dumps(result,ensure_ascii=False,indent=2))
    shutil.rmtree(STATE,ignore_errors=True)
    return 0 if result['passed']==result['total'] else 1
if __name__=='__main__':raise SystemExit(main())
