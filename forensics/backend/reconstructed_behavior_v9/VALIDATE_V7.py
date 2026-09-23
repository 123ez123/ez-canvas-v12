from __future__ import annotations
import importlib, json, os, sys, tempfile, time
from pathlib import Path
import numpy as np
ROOT=Path(__file__).resolve().parent
SERVICES=ROOT/'backend'/'services';COLLAB=SERVICES/'canvas_collaboration'
sys.path.insert(0,str(SERVICES));sys.path.insert(0,str(COLLAB))
results=[]
def check(name,fn):
    try:fn();results.append({'name':name,'ok':True})
    except Exception as exc:results.append({'name':name,'ok':False,'error':f'{type(exc).__name__}: {exc}'})

def eq(a,b):
    if a!=b:raise AssertionError(f'{a!r} != {b!r}')

def truth(v):
    if not v:raise AssertionError(v)

# Dreamina state/queue
from dreamina_cli_service_state import DreaminaCliServiceReconstruction
calls=[]
def command_runner(sub,args,payload):
    calls.append((sub,list(args),dict(payload)))
    if sub=='import_login_response':return {'success':True}
    return {'submitId':'remote-'+str(len(calls)),'genStatus':'querying'}
def query_runner(sid,auto):return {'submitId':sid,'genStatus':'success','outputs':[{'url':'https://example.invalid/out.mp4'}]}
svc=DreaminaCliServiceReconstruction(command_runner,query_runner,login_runner=lambda mode:{'success':True,'message':'ok'})
check('dreamina_text2image_args',lambda:(truth(svc.submit_text2image({'prompt':'hello','ratio':'16:9','generateNum':2}).get('submitId')),truth('--generate_num' in calls[-1][1])))
def video_queue():
    out=svc.submit_text2video({'prompt':'move','modelVersion':'seedance-2.5','duration':5});eq(out['lane'],'vip');truth(out['submitId'].startswith('local-dreamina-video-'));truth(svc.wait_for_video_queue_idle(3));q=svc.query_result(out['submitId']);eq(q['genStatus'],'success');truth(q['remoteSubmitId'])
check('dreamina_video_queue',video_queue)
check('dreamina_image_upscale_validation',lambda:eq(svc.submit_image_upscale({'image':'x.png','resolution_type':'4k'}).get('submitId').startswith('remote-'),True))
check('dreamina_import_login',lambda:eq(svc.import_login_response('{"cookie":"x"}')['loggedIn'],True))
def login():
    svc.logout();svc.start_login(force=True,mode='oauth')
    for _ in range(100):
        if not svc.get_login_runtime().get('active'):break
        time.sleep(.01)
    eq(svc.get_status()['loggedIn'],True)
check('dreamina_login_runtime',login)

# Collaboration document + SQLite room store
import document as doc
from room_service_sqlite import CollaborationRoomStore, CollaborationError
check('collab_reject_secret',lambda:_expect_error(lambda:doc.validate_value({'apiKey':'x'}),'PRIVATE_DATA')) if False else None

def expect_error(fn,code):
    try:fn()
    except Exception as exc:
        eq(getattr(exc,'code',None),code);return
    raise AssertionError('expected error')
check('collab_reject_secret',lambda:expect_error(lambda:doc.validate_value({'apiKey':'x'}),'PRIVATE_DATA'))

def collaboration_flow():
    with tempfile.TemporaryDirectory() as td:
        store=CollaborationRoomStore(Path(td)/'rooms.db');room=store.create_room('owner','Test',{'nodes':{},'edges':{}});rid=room['roomId']
        inv=store.create_invite(rid,'owner','editor','1d');joined=store.join_room('editor',inv['invite'],'Editor');eq(joined['member']['role'],'editor')
        changes=[{'kind':'nodes','key':'n1','before':None,'after':{'id':'n1','type':'text','x':0,'y':0}}]
        res=store.apply(rid,'editor','op1',changes,doc.apply_changes);eq(res['acceptedRevision'],1)
        dup=store.apply(rid,'editor','op1',changes,doc.apply_changes);truth(dup['deduplicated'])
        sync=store.sync(rid,0);eq(sync['revision'],1);eq(len(sync['operations']),1)
        claimed=store.claim_task(rid,'editor','client','n1','t1');truth(claimed['ok']);truth(store.finish_task(rid,'editor','n1','t1')['ok'])
        truth(store.leave(rid,'editor')['ok']);truth(store.close_room(rid,'owner')['ok'])
check('collaboration_sqlite_transaction_flow',collaboration_flow)

# Person inference deterministic helpers
from person_replacement_inference_helpers import _normalise_embedding,_decode_yolox_tensor,_resolve_person_orientation,_yolox_grids
check('person_embedding_normalization',lambda:truth(abs(float(np.linalg.norm(_normalise_embedding([3,4])))-1.0)<1e-6))
def yolox():
    grids,_=_yolox_grids();pred=np.zeros((len(grids),6),dtype=np.float32);dec=_decode_yolox_tensor(pred);eq(dec.shape[0],8400);eq(dec.shape[1],5)
check('person_yolox_decode_shape',yolox)
check('person_orientation_front',lambda:eq(_resolve_person_orientation([.9,.05,.05])['orientation'],'front'))
check('person_orientation_unknown',lambda:eq(_resolve_person_orientation([.5,.4,.1])['orientation'],'unknown'))

# Existing key helpers
from dreamina_cli_service_helpers import decode_inline_image_data_url,_normalize_video_model_version_for_queue
check('dreamina_model_alias',lambda:eq(_normalize_video_model_version_for_queue('seedance2.5'),'seedance-2.5'))
from local_media_processing_route_service import _parse_ratio,_format_storyboard_frame_time
check('media_ratio',lambda:eq(_parse_ratio('30000/1001')>29.9,True))
check('media_time_format',lambda:truth(isinstance(_format_storyboard_frame_time(1.25),str)))

# Compile/import all files
import py_compile
def compile_all():
    for p in ROOT.rglob('*.py'):
        if p.name=='VALIDATE_V7.py':continue
        py_compile.compile(str(p),doraise=True)
check('all_python_compile',compile_all)

summary={'total':len(results),'passed':sum(r['ok'] for r in results),'failed':sum(not r['ok'] for r in results),'results':results}
print(json.dumps(summary,ensure_ascii=False,indent=2))
(ROOT/'VALIDATION_V7.json').write_text(json.dumps(summary,ensure_ascii=False,indent=2),encoding='utf-8')
if summary['failed']:raise SystemExit(1)
