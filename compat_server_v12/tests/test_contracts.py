from __future__ import annotations
import io, json, sys, tempfile, zipfile
from pathlib import Path

HERE=Path(__file__).resolve().parents[1]
if str(HERE) not in sys.path:sys.path.insert(0,str(HERE))
from fastapi.testclient import TestClient
from app import app

client=TestClient(app)

def test_health():
    r=client.get('/api/v2/_recovery/health');assert r.status_code==200;assert r.json()['recoveryVersion']=='V12';assert r.headers['x-shuo-recovery']=='V12'

def test_dreamina_status():
    r=client.get('/api/v2/dreamina/status');assert r.status_code==200;body=r.json();assert 'loggedIn' in body;assert 'runtime' in body

def test_dreamina_missing_query_id():
    r=client.get('/api/v2/dreamina/query_result');assert r.status_code==400

def test_dreamina_validation():
    r=client.post('/api/v2/dreamina/text2image',json={});assert r.status_code>=400

def test_comfy_prompt_validation():
    r=client.post('/api/v2/comfyui/prompt',json={});assert r.status_code==400

def test_comfy_history_validation():
    r=client.get('/api/v2/comfyui/history');assert r.status_code==400

def test_person_pack_status():
    r=client.get('/api/v2/person-replacement/model-pack/status');assert r.status_code==200;body=r.json();assert body['packId']=='person-replacement-model-pack';assert 'models' in body

def test_person_pack_install_no_longer_uses_native_required():
    r=client.post('/api/v2/person-replacement/model-pack/install',json={});assert r.status_code in {200,404};assert r.json().get('recoveryCode')!='NATIVE_REQUIRED'

def test_default_project_is_materialized_and_recovery_snapshot_persists(tmp_path, monkeypatch):
    monkeypatch.setenv('SHUO_V12_STATE_DIR',str(tmp_path))
    from app import make_app
    isolated=TestClient(make_app())
    first=isolated.get('/api/v2/projects/default_v2_project.aicanvas')
    assert first.status_code==200 and first.json()['canvases'][0]['id']=='canvas_1'
    snapshot={'projectId':'default_v2_project','projectName':'我的画布','multiData':{'activeCanvasId':'canvas_1','canvases':[{'id':'canvas_1','name':'默认画布','nodes':[{'id':'node-1','type':'text'}],'edges':[],'viewport':{'x':12,'y':34,'zoom':1.2}}]}}
    saved=isolated.post('/api/v2/desktop/project/write-recovery-snapshot',json=snapshot)
    assert saved.status_code==200 and saved.json()['project']['success']
    restored=isolated.get('/api/v2/projects/default_v2_project.aicanvas').json()
    assert restored['canvases'][0]['nodes'][0]['id']=='node-1'
    assert restored['canvases'][0]['viewport']['zoom']==1.2

def test_media_missing_src():
    r=client.post('/api/v2/video/meta',json={});assert r.status_code==400

def test_story_txt_multipart():
    r=client.post('/api/v2/story-workspace/document/extract',files={'file':('test.txt','第一场\n你好'.encode('utf-8'),'text/plain')})
    assert r.status_code==200;body=r.json();assert '第一场' in body.get('text','')

def test_route_inventory():
    r=client.get('/api/v2/_recovery/routes');assert r.status_code==200;routes=r.json()['routes'];assert any('/api/v2/dreamina/{tail:path}' in x for x in routes)
