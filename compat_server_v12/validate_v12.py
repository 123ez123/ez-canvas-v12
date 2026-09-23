from __future__ import annotations
import json, os, socket, subprocess, sys, tempfile, time
from pathlib import Path
import requests

HERE=Path(__file__).resolve().parent
ROOT=HERE.parent
DOCS=ROOT/'docs'
DOCS.mkdir(exist_ok=True)

def free_port():
    with socket.socket() as s:
        s.bind(('127.0.0.1',0)); return s.getsockname()[1]

def wait(base, proc, timeout=25):
    end=time.time()+timeout; last=''
    while time.time()<end:
        if proc.poll() is not None:
            out,err=proc.communicate(timeout=2)
            raise RuntimeError(f'process exited {proc.returncode}: {err[-3000:]} {out[-1000:]}')
        try:
            r=requests.get(base+'/api/v2/_recovery/health',timeout=.8)
            if r.status_code==200: return
            last=f'HTTP {r.status_code}'
        except Exception as e: last=str(e)
        time.sleep(.25)
    raise RuntimeError('server not ready: '+last)

def assert_ok(cond,msg):
    if not cond: raise AssertionError(msg)

def run_case(name, fn, results):
    try:
        detail=fn() or {}
        results.append({'name':name,'ok':True,'detail':detail})
    except Exception as e:
        results.append({'name':name,'ok':False,'error':repr(e)})

def server_checks(command,cwd,label):
    port=free_port(); state=Path(tempfile.mkdtemp(prefix='shuo-v12-'))
    env=os.environ.copy(); env['SHUO_V12_STATE_DIR']=str(state)
    proc=subprocess.Popen(command(port),cwd=cwd,env=env,stdout=subprocess.PIPE,stderr=subprocess.PIPE,text=True)
    base=f'http://127.0.0.1:{port}'
    try:
        wait(base,proc)
        h=requests.get(base+'/api/v2/_recovery/health',timeout=3)
        assert_ok(h.json().get('recoveryVersion')=='V12',label+' recovery version')
        assert_ok(h.headers.get('x-aicanvas-server')=='AI CanvasPro',label+' server identity header')
        root=requests.get(base+'/',timeout=5)
        assert_ok(root.status_code==200,label+' root status')
        assert_ok('EZ Canvas' in root.text and 'id="v2-canvas"' in root.text,label+' renderer html')
        assert_ok('SHUO Canvas' not in root.text,label+' renderer has no previous product name')
        css=requests.get(base+'/style.css',timeout=5); assert_ok(css.status_code==200 and len(css.content)>1000,label+' css')
        js=requests.get(base+'/src/services/startupLoaderBootstrap.js',timeout=5); assert_ok(js.status_code==200 and len(js.content)>100,label+' startup js')
        icon=requests.get(base+'/images/favicon.svg',timeout=5)
        assert_ok(icon.status_code==200 and b'<svg' in icon.content and b'EZ Canvas app icon' in icon.content,label+' EZ icon')
        zh=requests.get(base+'/src/i18n/messages/zh-CN.js',timeout=5)
        assert_ok(zh.status_code==200 and 'EZ Canvas' in zh.text and 'SHUO Canvas' not in zh.text,label+' Chinese product branding')
        runtime=requests.get(base+'/api/v2/runtime/info',timeout=3)
        assert_ok(runtime.status_code==200,label+' runtime')
        # Project persistence smoke test.
        payload={'projectName':'V12 Verify','activeCanvasId':'main','canvases':[{'id':'main','name':'Main','nodes':[{'id':'n1','type':'SourceTextNode'}],'edges':[]}]}
        saved=requests.post(base+'/api/v2/projects',json=payload,timeout=5)
        if saved.status_code not in (200,201):
            saved=requests.post(base+'/api/projects',json=payload,timeout=5)
        assert_ok(saved.status_code in (200,201),label+' project save '+saved.text[:300])
        listing=requests.get(base+'/api/v2/projects',timeout=5)
        assert_ok(listing.status_code==200,label+' project list')
        return {'port':port,'rootBytes':len(root.content),'cssBytes':len(css.content),'jsBytes':len(js.content),'serverHeader':h.headers.get('x-aicanvas-server')}
    finally:
        proc.terminate()
        try: proc.wait(timeout=5)
        except subprocess.TimeoutExpired: proc.kill()

results=[]
run_case('python-syntax',lambda: (__import__('py_compile').compile(str(HERE/'app.py'),doraise=True),__import__('py_compile').compile(str(ROOT/'source'/'server.py'),doraise=True),{'files':2})[-1],results)
run_case('direct-v12-launcher',lambda: server_checks(lambda p:[sys.executable,str(HERE/'launch_v12.py'),'--host=127.0.0.1',f'--port={p}'],HERE,'direct'),results)
run_case('electron-server-shim',lambda: server_checks(lambda p:[sys.executable,str(ROOT/'source'/'server.py'),'--host=127.0.0.1',f'--port={p}'],ROOT/'source','shim'),results)

def package_check():
    data=json.loads((ROOT/'source'/'package.json').read_text('utf-8'))
    assert_ok(data.get('scripts',{}).get('start:recovery')=='electron .','package start script')
    for name in ['START_EZ_CANVAS_V12_WINDOWS.cmd','START_EZ_CANVAS_V12_ELECTRON_WINDOWS.cmd','START_SHUO_CANVAS_V12_WINDOWS.cmd','START_SHUO_CANVAS_V12_ELECTRON_WINDOWS.cmd','VERIFY_V12_WINDOWS.cmd']:
        assert_ok((ROOT/name).is_file(),name)
    icon=ROOT/'source'/'build'/'app-icon.ico'
    assert_ok(icon.is_file() and icon.read_bytes()[:4]==b'\0\0\1\0', 'Windows EZ app icon')
    return {'scripts':data.get('scripts',{}),'windowsLaunchers':5,'desktopIcon':str(icon.relative_to(ROOT))}
run_case('package-and-windows-launchers',package_check,results)

ok=all(x['ok'] for x in results)
out={'version':'V12','ok':ok,'passed':sum(x['ok'] for x in results),'total':len(results),'results':results,'timestamp':int(time.time())}
(DOCS/'V12_LAUNCH_VALIDATION.json').write_text(json.dumps(out,ensure_ascii=False,indent=2),encoding='utf-8')
print(json.dumps(out,ensure_ascii=False,indent=2))
raise SystemExit(0 if ok else 1)
