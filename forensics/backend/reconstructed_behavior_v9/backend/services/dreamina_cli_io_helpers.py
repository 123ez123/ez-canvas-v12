"""V7 reconstruction of Dreamina CLI configuration/media/output helper behavior.

No network request is performed unless a caller explicitly supplies ``transport``.
"""
from __future__ import annotations
import json,os,re,shutil,subprocess,tempfile,urllib.parse
from pathlib import Path
from dreamina_cli_service_helpers import (_extract_json_candidates,_extract_outputs,_extract_fail_reason,_extract_gen_status,_is_terminal_query_fail_reason,_is_transient_query_error,_normalize_virtual_media_path,_is_path_inside)

DOWNLOAD_BASE='https://lf3-static.bytednsdoc.com/obj/eden-cn/psj_hupthlyk/ljhwZthlaukjlkulzlp/dreamina_cli_beta'
MANAGED_NAMES={'win32':'dreamina_cli_windows_amd64.exe','darwin-amd64':'dreamina_cli_darwin_amd64','darwin-arm64':'dreamina_cli_darwin_arm64'}

def _load_config(path):
    try:
        with open(path,encoding='utf-8-sig') as f:data=json.load(f)
        return data if isinstance(data,dict) else {}
    except (OSError,json.JSONDecodeError):return {}

def _load_settings(config):
    data=config if isinstance(config,dict) else {}
    settings=data.get('dreaminaCli')
    return dict(settings) if isinstance(settings,dict) else {}

def _candidate_commands(settings=None,managed_command_path='',env=None):
    settings=settings or {};env=os.environ if env is None else env;out=[]
    def push(value):
        value=str(value or '').strip()
        if value and value not in out:out.append(os.path.expanduser(value))
    push(settings.get('commandPath'));push(settings.get('command'));push(env.get('AIC_DREAMINA_CLI_EXE'));push(managed_command_path)
    push(shutil.which('dreamina'));push(shutil.which('dreamina.exe'))
    home=os.path.expanduser('~');push(os.path.join(home,'bin','dreamina'));push(os.path.join(home,'bin','dreamina.exe'))
    return out

def _resolve_command_path(settings=None,managed_command_path='',env=None):
    for candidate in _candidate_commands(settings,managed_command_path,env):
        if os.path.isfile(candidate) and os.access(candidate,os.X_OK):return candidate
    return ''

def _run_command(command_path,args,timeout=45,env=None,cwd=None):
    if not command_path:return {'ok':False,'installed':False,'commandPath':'','returncode':None,'output':'即梦组件尚未准备完成'}
    try:
        proc=subprocess.run([command_path,*list(args or [])],capture_output=True,text=True,encoding='utf-8',errors='replace',timeout=timeout,env=env,cwd=cwd)
        output='\n'.join(x for x in (proc.stdout,proc.stderr) if x).strip()
        return {'ok':proc.returncode==0,'installed':True,'commandPath':command_path,'returncode':proc.returncode,'output':output}
    except subprocess.TimeoutExpired:
        return {'ok':False,'installed':True,'commandPath':command_path,'returncode':None,'output':'即梦组件执行超时'}

def _parse_json_from_output(text):
    values=_extract_json_candidates(text);return values[-1] if values else None

def _extract_oauth_material_from_text(text):
    parsed=_parse_json_from_output(text);material={}
    aliases={'verificationUrl':('verification_uri_complete','verification_url','verification_uri','verificationUrl'),'userCode':('user_code','userCode'),'deviceCode':('device_code','deviceCode'),'authorizeUrl':('authorize_url','authorizeUrl'),'callbackUrl':('callback_url','callbackUrl')}
    if isinstance(parsed,dict):
        for dest,keys in aliases.items():
            for key in keys:
                if parsed.get(key):material[dest]=str(parsed[key]).strip();break
    for dest,keys in aliases.items():
        if dest in material:continue
        for key in keys:
            m=re.search(rf'(?i)(?:^|[\s,{{]){re.escape(key)}\s*[:=]\s*[\'\"]?([^\'\"\s,;}}]+)',str(text or ''))
            if m:material[dest]=m.group(1).strip();break
    return material

def _append_runtime_output(runtime,line,max_lines=90):
    text=re.sub(r'\x1B\[[0-9;?]*[ -/]*[@-~]','',str(line or '')).strip()
    if not text:return runtime
    tail=list(runtime.get('outputTail') or []);tail.append(text);runtime['outputTail']=tail[-max_lines:]
    return runtime

def _sync_oauth_material_locked(runtime,text):
    material=_extract_oauth_material_from_text(text);runtime.update({k:v for k,v in material.items() if v})
    if runtime.get('verificationUrl') or runtime.get('authorizeUrl'):
        runtime['manualLoginAvailable']=True;runtime['phase']='oauth';runtime['message']='正在等待即梦 OAuth 授权完成...'
    return runtime

def _sync_manual_login_links_locked(runtime,lines):
    urls=[]
    for line in lines or []:
        urls.extend(re.findall(r'https?://[^\s]+',str(line)))
    urls=[u.rstrip('.,;') for u in urls]
    if urls:
        runtime['manualLoginAvailable']=True
        runtime.setdefault('authorizeUrl',urls[0]);runtime.setdefault('loginPageUrl','https://jimeng.jianying.com/')
    return runtime

def _output_dir(root,task_type=''):
    target=os.path.abspath(os.path.join(str(root or ''),str(task_type or '').strip())) if task_type else os.path.abspath(str(root or ''))
    os.makedirs(target,exist_ok=True);return target

def _download_tmp_root(root):return _output_dir(root,'dreamina_downloads')
def _uploads_dir(getter):return os.path.abspath(str(getter() if callable(getter) else getter or ''))
def _assets_dir(getter):return os.path.abspath(str(getter() if callable(getter) else getter or ''))

def _resolve_local_media_path(value,*roots):
    text=_normalize_virtual_media_path(value)
    for root in roots:
        if not root:continue
        candidate=os.path.abspath(os.path.join(str(root),text))
        if _is_path_inside(candidate,str(root)) and os.path.isfile(candidate):return candidate
    return ''

def _materialize_inline_image_data_url(value,target_path,decoder):
    mime,data=decoder(value);Path(target_path).parent.mkdir(parents=True,exist_ok=True);Path(target_path).write_bytes(data);return {'path':str(target_path),'mimeType':mime,'bytes':len(data)}

def _download_file(url,target_path,transport,max_bytes=20*1024*1024):
    """Transport-injected equivalent of native bounded download helper."""
    if transport is None:raise RuntimeError('outbound transport is required')
    data=transport(url,max_bytes=max_bytes)
    if hasattr(data,'read'):data=data.read(max_bytes+1)
    if len(data)>max_bytes:raise ValueError('download exceeds limit')
    Path(target_path).parent.mkdir(parents=True,exist_ok=True);Path(target_path).write_bytes(data);return str(target_path)

def _download_remote_media(url,temp_dir,transport):
    parsed=urllib.parse.urlsplit(str(url or ''));ext=os.path.splitext(parsed.path)[1][:10] or '.bin';fd,path=tempfile.mkstemp(prefix='dreamina-media-',suffix=ext,dir=temp_dir);os.close(fd)
    try:return _download_file(url,path,transport)
    except Exception:
        try:os.remove(path)
        except OSError:pass
        raise

def _build_download_dir(output_root,task_type,submit_id):
    safe_task=re.sub(r'[^A-Za-z0-9_.-]+','_',str(task_type or 'task'));safe_sid=re.sub(r'[^A-Za-z0-9_.-]+','_',str(submit_id or 'unknown'))
    path=os.path.join(output_root,safe_task,safe_sid);os.makedirs(path,exist_ok=True);return path

def _next_flat_output_path(output_root,source_path,index=0):
    base=os.path.basename(str(source_path or 'output'));stem,ext=os.path.splitext(base);candidate=os.path.join(output_root,base)
    counter=max(0,int(index))
    while os.path.exists(candidate):counter+=1;candidate=os.path.join(output_root,f'{stem}-{counter}{ext}')
    return candidate

def _move_file_with_retry(source,target,retries=3):
    Path(target).parent.mkdir(parents=True,exist_ok=True);last=None
    for _ in range(max(1,int(retries))):
        try:os.replace(source,target);return target
        except OSError as exc:last=exc
    if last:raise last

def _cleanup_empty_parents(path,stop_dir):
    current=Path(path).parent;boundary=Path(stop_dir).resolve()
    while True:
        try:resolved=current.resolve()
        except Exception:break
        if resolved==boundary or boundary not in resolved.parents:break
        try:current.rmdir()
        except OSError:break
        current=current.parent

def _flatten_local_output_path(source,output_root,index=0):
    target=_next_flat_output_path(output_root,source,index);_move_file_with_retry(source,target);return target

def _build_query_fallback_response(submit_id,download_dir_rel='',fallback=None,raw_extra=None):
    raw=raw_extra if isinstance(raw_extra,dict) else {};fallback=fallback if isinstance(fallback,dict) else {}
    status=_extract_gen_status(raw,fallback) or 'querying';fail_reason=_extract_fail_reason(raw,fallback);outputs=_extract_outputs(raw or fallback)
    response={'submitId':submit_id,'genStatus':status,'outputs':outputs,'raw':raw or fallback}
    if download_dir_rel:response['downloadDir']=download_dir_rel
    if fail_reason:response['failReason']=fail_reason
    if _is_terminal_query_fail_reason(fail_reason):response['genStatus']='failed'
    return response

def _query_task_list_entry(payload,submit_id):
    for obj in (payload or {}).get('listTask',[]) if isinstance(payload,dict) else []:
        if str(obj.get('submitId') or obj.get('submit_id') or obj.get('id') or '')==str(submit_id):return obj
    return None

def _resolve_video_query_fallback(payload,submit_id):
    entry=_query_task_list_entry(payload,submit_id)
    return entry if isinstance(entry,dict) else {}

def _extract_explicit_fail_reason(*payloads):return _extract_fail_reason(*payloads)
def _is_explicit_terminal_fail_reason(value):return _is_terminal_query_fail_reason(value)

def _run_credit_query_singleflight(command_runner,cache=None):
    cache=dict(cache or {})
    result=command_runner('user_credit',[],{})
    if isinstance(result,str):
        try:result=json.loads(result)
        except Exception:result={}
    if isinstance(result,dict):
        cache['loggedIn']=bool(result.get('loggedIn',result.get('success',True)));cache['credit']=result.get('credit');cache['checkedAt']=__import__('time').time()
    return cache
