"""V6 Dreamina CLI helper reconstruction from native constants/signatures and frontend contracts."""
from __future__ import annotations
import base64,binascii,json,mimetypes,os,re,urllib.parse
TRANSIENT_MARKERS=('time out','timed out','network','connect','connection','socket','econn','enotfound','eai_again','temporary','temporarily','busy','service unavailable','rate limit','too many requests','429','500','502','503','504')
FAIL_MARKERS=('sensitive','flagged','violation','content filter','content safety','review failed')
URL_KEYS=('url','uri','download_url','downloadUrl','file_url','fileUrl','media_url','mediaUrl','image_url','imageUrl','origin_image_url','originImageUrl','original_image_url','originalImageUrl','result_image_url','resultImageUrl','video_url','videoUrl','cover_url','coverUrl','src')
PATH_KEYS=('local_path','localPath','path','file_path','filePath','download_path','downloadPath','local_uri','localUri')
OUTPUT_KEYS={'data','result','results','output','outputs','raw','queryResult','image','images','image_list','imageList','image_infos','imageInfos','video','videos','video_list','videoList','video_infos','videoInfos','media','medias','media_list','mediaList','file','files','file_list','fileList','resource','resources','download','downloads','content','contents','items'}

def _extract_json_candidates(text):
    text=str(text or ''); out=[]; decoder=json.JSONDecoder()
    for m in re.finditer(r'[\{\[]',text):
        try:value,end=decoder.raw_decode(text[m.start():])
        except Exception:continue
        if isinstance(value,(dict,list)):out.append(value)
    return out

def _parse_json_value_from_output(text):
    candidates=_extract_json_candidates(text)
    return candidates[-1] if candidates else None

def _normalize_gen_status(value):
    s=str(value or '').strip().lower()
    if s in ('querying','running','pending','processing','queued'):return 'running'
    if s in ('succeeded','completed','success','done','finished'):return 'success'
    if s in ('fail','failed','error'):return 'failed'
    return s

def _is_transient_query_error(value):
    s=str(value or '').lower(); return any(x in s for x in TRANSIENT_MARKERS)

def _is_terminal_query_fail_reason(value):
    s=str(value or '').lower(); return bool(s and any(x in s for x in FAIL_MARKERS))

def _iter_payload_dicts(*payloads):
    stack=list(payloads);seen=set()
    while stack:
        cur=stack.pop()
        if isinstance(cur,dict):
            if id(cur) in seen:continue
            seen.add(id(cur));yield cur
            for key in ('data','result','queryResult','listTask','task','tasks'):
                if key in cur:stack.append(cur[key])
        elif isinstance(cur,list):stack.extend(cur)

def first_value(objects,keys):
    for obj in objects:
        for key in keys:
            value=str(obj.get(key) or '').strip()
            if value:return value
    return ''

def _extract_fail_reason(*payloads):return first_value(_iter_payload_dicts(*payloads),('fail_reason','failReason','failure_reason','failureReason'))
def _extract_gen_status(*payloads):return _normalize_gen_status(first_value(_iter_payload_dicts(*payloads),('gen_status','genStatus','status')))

def _extract_outputs(payload):
    out=[];seen=set();visited=set()
    def first(obj,keys):
        for k in keys:
            v=str(obj.get(k) or '').strip()
            if v:return v
        return ''
    def push(obj):
        url=first(obj,URL_KEYS);path=first(obj,PATH_KEYS);mime=str(obj.get('mimeType') or obj.get('mime_type') or '').strip()
        if not url and not path:return
        key=(url,path,mime)
        if key in seen:return
        seen.add(key);out.append({'url':url,'localPath':path,'mimeType':mime or mimetypes.guess_type(path or url)[0] or ''})
    def visit(value,depth=0):
        if depth>8 or value is None:return
        if isinstance(value,str):
            if re.match(r'^https?://',value.strip(),re.I):push({'url':value.strip()})
            return
        if isinstance(value,list):
            for x in value:visit(x,depth+1)
            return
        if not isinstance(value,dict) or id(value) in visited:return
        visited.add(id(value));push(value)
        for k,v in value.items():
            kl=str(k).lower()
            if k in OUTPUT_KEYS or any(t in kl for t in ('output','result','image','video','media','file','url','uri')):
                if not any(t in kl for t in ('input','reference','prompt')):visit(v,depth+1)
    visit(payload);return out

def _normalize_image_generate_num(payload):
    raw=(payload or {}).get('generateNum',(payload or {}).get('generate_num',(payload or {}).get('batchSize',1)))
    try:n=int(raw)
    except Exception:n=1
    return max(1,min(10,n))

def _normalize_video_model_version_for_queue(value):
    s=str(value or '').strip().lower().replace('_','-')
    aliases={'seedance2.0fast':'seedance-2.0-fast','seedance2-fast':'seedance-2.0-fast','seedance2.0':'seedance-2.0','seedance2-standard':'seedance-2.0','seedance2.5':'seedance-2.5'}
    return aliases.get(s,s)

def _resolve_multimodal_input_limits(model_version):
    model=_normalize_video_model_version_for_queue(model_version)
    # Native constants expose separate Seedance 2.5 and 2.0 tables; exact counts are kept conservative here.
    return {'modelVersion':model,'family':'seedance-2.5' if model=='seedance-2.5' else 'seedance-2.0','nativeTablePresent':True}

def _is_video_concurrency_error(message):
    s=str(message or '').lower();return 'exceedconcurrencylimit' in s or 'concurrency' in s or 'ret=1310' in s

def _build_video_queue_submit_id(token):return 'local-dreamina-video-'+str(token or '').strip()
def _is_video_queue_submit_id(value,prefix='local-dreamina-video-'):return str(value or '').startswith(prefix)

def _normalize_virtual_media_path(value):
    text=urllib.parse.unquote(str(value or '').strip()).replace('\\','/')
    while text.startswith('/'):text=text[1:]
    parts=[p for p in text.split('/') if p not in ('','.','..')]
    return '/'.join(parts)

def _inline_image_signature_matches(data,mime):
    mime=str(mime or '').lower()
    if mime=='image/png':return data.startswith(b'\x89PNG\r\n\x1a\n')
    if mime in ('image/jpeg','image/jpg'):return data.startswith(b'\xff\xd8\xff')
    if mime=='image/webp':return len(data)>=12 and data[:4]==b'RIFF' and data[8:12]==b'WEBP'
    return False

def decode_inline_image_data_url(value,max_bytes=32*1024*1024):
    m=re.fullmatch(r'data:(image/(?:png|jpeg|jpg|webp));base64,(.+)',str(value or ''),re.I|re.S)
    if not m:raise ValueError('Invalid inline image data URL')
    try:data=base64.b64decode(m.group(2),validate=True)
    except binascii.Error as exc:raise ValueError('Invalid inline image data URL') from exc
    if len(data)>max_bytes:raise ValueError('Inline image too large')
    if not _inline_image_signature_matches(data,m.group(1)):raise ValueError('Inline image signature mismatch')
    return m.group(1).lower(),data

# ---- V6 additional high-confidence helpers ----
def _resolve_login_timeout_sec(value, default=180):
    try: result=float(value)
    except Exception: result=float(default)
    return max(10.0,min(1800.0,result))

def _build_login_runtime():
    return {'active':False,'phase':'idle','message':'','error':'','startedAt':0,'completedAt':0,'exitCode':None,'qrPath':'','qrVersion':0,'qrUpdatedAt':0,'verificationUrl':'','userCode':'','deviceCode':'','loginMode':'','authorizeUrl':'','callbackUrl':'','manualLoginAvailable':False,'outputTail':[]}

def _create_subprocess_env(base=None):
    env=dict(os.environ if base is None else base);env.setdefault('PYTHONUTF8','1');env.setdefault('PYTHONIOENCODING','utf-8');return env

def _normalize_runtime_message(value): return str(value or '').strip()

def _extract_oauth_labeled_value(text,key):
    m=re.search(re.escape(str(key))+r'\s*[:=]\s*([^\s]+)',str(text or ''),re.I)
    return m.group(1).strip() if m else ''

def _normalize_manual_url_candidate(value):
    text=str(value or '').strip().strip('"\'<>[]()')
    return text if text.lower().startswith(('http://','https://')) else ''

def _extract_manual_login_links_from_lines(lines):
    urls=[]
    for line in lines or []:
        for raw in re.findall(r'https?://[^\s]+',str(line)):
            url=_normalize_manual_url_candidate(raw.rstrip('.,;'))
            if url and ('/passport/web_login' in url or '/passport/web/web_login' in url or '/dreamina/cli/v1/dreamina_cli_login' in url) and url not in urls:urls.append(url)
    return urls

def _extract_error_from_tail(lines):
    for line in reversed(list(lines or [])):
        text=str(line or '').strip()
        if text and any(k in text.lower() for k in ('error','failed','fail','失败')):return text
    return ''

def _to_status_phase(status):
    s=_normalize_gen_status(status)
    return {'running':'processing','success':'success','failed':'failed'}.get(s,s or 'idle')

def _is_video_task_type(value): return 'video' in str(value or '').strip().lower()
def _is_http_url(value):
    try:return urllib.parse.urlsplit(str(value or '')).scheme.lower() in ('http','https')
    except Exception:return False

def _is_path_inside(path,root):
    try:return os.path.commonpath([os.path.abspath(path),os.path.abspath(root)])==os.path.abspath(root)
    except Exception:return False

def _safe_get_dir(getter):
    try:value=getter() if callable(getter) else getter
    except Exception:return ''
    return os.path.abspath(os.path.expanduser(str(value or ''))) if value else ''

def _relative_output_path(path,root):
    return os.path.relpath(path,root).replace('\\','/') if _is_path_inside(path,root) else ''

def _load_json_index(path,default):
    try:
        data=json.load(open(path,encoding='utf-8'))
        return data if isinstance(data,type(default)) else default.copy()
    except (OSError,json.JSONDecodeError):return default.copy()

def _save_json_index(path,data):
    os.makedirs(os.path.dirname(path),exist_ok=True)
    tmp=path+'.tmp'
    with open(tmp,'w',encoding='utf-8') as f:json.dump(data,f,ensure_ascii=False,indent=2);f.flush();os.fsync(f.fileno())
    os.replace(tmp,path)

def _load_flatten_index(path): return _load_json_index(path,{})
def _save_flatten_index(path,data): return _save_json_index(path,data)
def _load_video_queue_index(path): return _load_json_index(path,{})
def _save_video_queue_index(path,data): return _save_json_index(path,data)

def _flatten_dedupe_key(submit_id,url_value,local_path,mime_type): return '|'.join(map(lambda x:str(x or '').strip(),(submit_id,url_value,local_path,mime_type)))
def _get_video_queue_retry_delay_sec(value=None):
    try:v=float(value if value is not None else os.environ.get('AIC_DREAMINA_VIDEO_QUEUE_RETRY_SEC','15'))
    except Exception:v=15.0
    return max(1.0,min(300.0,v))

def _normalize_login_mode(value,default='headless'):
    mode=str(value or default).strip().lower();return mode if mode in ('headless','web','oauth') else default
