from pathlib import Path
import importlib.util, json, tempfile, os, hashlib, sqlite3, sys
ROOT=Path(__file__).resolve().parents[1]/'backend/reconstructed_behavior_v6/backend/services'
def load(name,path):
    spec=importlib.util.spec_from_file_location(name,ROOT/path);m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);return m
results=[]
def check(name,fn):
    try: fn();results.append({'name':name,'ok':True})
    except Exception as e:results.append({'name':name,'ok':False,'error':repr(e)})

c=load('c','comfyui_route_service.py')
l=load('l','local_media_processing_route_service.py')
p=load('p','person_replacement_model_pack_route_service.py')
d=load('d','dreamina_cli_service_helpers.py')
r=load('r','canvas_collaboration/room_service_contract.py')
check('comfy_local_base',lambda: (_ for _ in ()).throw(AssertionError()) if c.ComfyUiRouteService()._normalize_base_url('http://127.0.0.1:8188')!='http://127.0.0.1:8188' else None)
def comfy_block():
    try:c.ComfyUiRouteService(resolve_host_addresses=lambda h,p:['8.8.8.8'])._normalize_base_url('http://example.com:8188')
    except ValueError:return
    raise AssertionError('public host not blocked')
check('comfy_public_block',comfy_block)
check('fps_ratio',lambda: (_ for _ in ()).throw(AssertionError()) if l._normalize_fps_int('30000/1001')!=30 else None)
check('storyboard_equal',lambda: (_ for _ in ()).throw(AssertionError()) if len(l._build_equal_storyboard_segments(10,5))!=5 else None)
check('ffmpeg_cut_command',lambda: (_ for _ in ()).throw(AssertionError()) if '-c:v' not in l.build_video_cut_command('ffmpeg','in.mp4','out.mp4',1,3,30) else None)
check('bbox_expand',lambda: (_ for _ in ()).throw(AssertionError()) if p._expand_detection_bbox({'x':.2,'y':.2,'width':.2,'height':.2})['width']<=.2 else None)
check('progress_shape',lambda: (_ for _ in ()).throw(AssertionError()) if p._new_progress()['state']!='idle' else None)
check('dreamina_json_extract',lambda: (_ for _ in ()).throw(AssertionError()) if d._parse_json_value_from_output('x {"a":1}')!={'a':1} else None)
check('dreamina_status',lambda: (_ for _ in ()).throw(AssertionError()) if d._normalize_gen_status('completed')!='success' else None)
check('dreamina_outputs',lambda: (_ for _ in ()).throw(AssertionError()) if d._extract_outputs({'result':{'videoUrl':'https://a/b.mp4'}})[0]['url']!='https://a/b.mp4' else None)
def inline_png():
    import base64
    mime,data=d.decode_inline_image_data_url('data:image/png;base64,'+base64.b64encode(b'\x89PNG\r\n\x1a\nabc').decode())
    assert mime=='image/png' and data.startswith(b'\x89PNG')
check('dreamina_inline_image',inline_png)
check('room_digest',lambda: (_ for _ in ()).throw(AssertionError()) if len(r.digest('abc'))!=64 else None)
check('room_rpc',lambda: (_ for _ in ()).throw(AssertionError()) if r.classify_rpc({'command':'sync'})!='sync' else None)
def room_db():
    with tempfile.TemporaryDirectory() as td:
        asset=Path(td)/'a.bin';asset.write_bytes(b'abc');h=hashlib.sha256(b'abc').hexdigest();db=Path(td)/'r.db'
        con=sqlite3.connect(db);con.execute('create table assets(room text, hash text, asset_source text, size integer, mime text)');con.execute('insert into assets values(?,?,?,?,?)',('room1',h,str(asset),3,'application/octet-stream'));con.commit();con.close()
        row=r.local_asset(str(db),'room1',h);assert row['size']==3
check('room_local_asset',room_db)
print(json.dumps(results,ensure_ascii=False,indent=2))
if not all(x['ok'] for x in results):sys.exit(1)
