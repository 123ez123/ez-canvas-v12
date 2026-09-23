"""V6 evidence-grounded reconstruction of backend.services.comfyui_route_service.
Not original source. Network clients are injectable for safe testing.
"""
from __future__ import annotations
import ipaddress, json, socket, urllib.parse, urllib.request, urllib.error
DEFAULT_COMFYUI_BASE_URL = "http://127.0.0.1:8188"
TRUE_VALUES={"1","true","yes","on"}

def _normalize_host(value): return str(value or '').strip().strip('[]').rstrip('.').lower()
def _parse_ip_address(value):
    try: return ipaddress.ip_address(_normalize_host(value).split('%',1)[0])
    except ValueError: return None

def _is_allowed_comfyui_address(value):
    ip=_parse_ip_address(value)
    return bool(ip and (ip.is_loopback or ip.is_private))

def _is_public_comfyui_address(value):
    ip=_parse_ip_address(value)
    return bool(ip and ip.is_global)

def _is_numeric_ipv4_literal_variant(host):
    text=_normalize_host(host).split(':',1)[0]
    parts=text.split('.')
    return len(parts)==4 and all(p.isdigit() and 0<=int(p)<=255 for p in parts)

def _is_truthy(value):
    if isinstance(value,(int,float)): return bool(value)
    return str(value or '').strip().lower() in TRUE_VALUES

def _parse_json_object(body):
    if isinstance(body,(bytes,bytearray)): body=bytes(body).decode('utf-8')
    data=json.loads(body or '{}')
    if not isinstance(data,dict): raise ValueError('Invalid JSON')
    return data

def _parse_query(raw_path,max_num_fields=20):
    return urllib.parse.parse_qs(urllib.parse.urlparse(str(raw_path or '')).query, keep_blank_values=True, max_num_fields=max_num_fields)

def _resolve_host_addresses_default(host,port=80):
    out=[]
    for info in socket.getaddrinfo(host,port,type=socket.SOCK_STREAM):
        value=info[4][0]
        if value not in out: out.append(value)
    return out

def _join_url(base_url,path,query=None):
    result=base_url.rstrip('/')+'/'+str(path or '').lstrip('/')
    return result+(('?'+query) if query else '')

class ComfyUiRouteService:
    def __init__(self, read_body=None, resolve_host_addresses=None, requests_module_getter=None):
        self._read_body=read_body
        self._resolve_host_addresses=resolve_host_addresses or _resolve_host_addresses_default
        self._requests_module_getter=requests_module_getter

    @staticmethod
    def _json_ok(data): return {'kind':'json_ok','data':data}
    @staticmethod
    def _json_err(code,message): return {'kind':'json_err','code':int(code),'message':str(message)}
    @staticmethod
    def _proxy_response(status,body,content_type='application/json; charset=utf-8'):
        return {'kind':'binary','status':int(status),'body':body,'contentType':content_type}
    @staticmethod
    def _parse_json_object(body): return _parse_json_object(body)
    @staticmethod
    def _parse_query(raw_path,max_num_fields=20): return _parse_query(raw_path,max_num_fields)
    @staticmethod
    def _resolve_host_addresses_default(host,port=80): return _resolve_host_addresses_default(host,port)

    def _normalize_base_url(self, base_value, allow_cloud=False):
        raw=str(base_value or DEFAULT_COMFYUI_BASE_URL).strip()
        try: parsed=urllib.parse.urlsplit(raw)
        except Exception as exc: raise ValueError('Invalid ComfyUI baseUrl') from exc
        if parsed.scheme not in ('http','https') or not parsed.hostname or parsed.username or parsed.password or parsed.fragment:
            raise ValueError('Invalid ComfyUI baseUrl')
        host=_normalize_host(parsed.hostname)
        if not allow_cloud:
            local_name = host=='localhost' or host.endswith('.localhost')
            literal_ok = _is_allowed_comfyui_address(host)
            if _is_numeric_ipv4_literal_variant(host) and not literal_ok:
                raise ValueError('Blocked non-local ComfyUI baseUrl')
            if not local_name and not literal_ok:
                try: addresses=list(self._resolve_host_addresses(host, parsed.port or (443 if parsed.scheme=='https' else 80)))
                except Exception as exc: raise ValueError('Unable to resolve ComfyUI baseUrl host') from exc
                if not addresses or any(not _is_allowed_comfyui_address(a) for a in addresses):
                    raise ValueError('Blocked non-local ComfyUI baseUrl')
        netloc=host + ((f':{parsed.port}') if parsed.port else '')
        return urllib.parse.urlunsplit((parsed.scheme,netloc,parsed.path.rstrip('/'),'',''))

    def _requests_module(self):
        return self._requests_module_getter() if self._requests_module_getter else None

    @staticmethod
    def _join_url(base_url,path,query=None): return _join_url(base_url,path,query)

    def _post_json(self, base_url, path, payload, allow_cloud=False, timeout=30):
        base=self._normalize_base_url(base_url,allow_cloud)
        url=self._join_url(base,path)
        requests=self._requests_module()
        if requests is not None:
            resp=requests.post(url,json=payload,headers={'Content-Type':'application/json','User-Agent':'AI-CanvasPro'},timeout=timeout,allow_redirects=False)
            return self._proxy_response(resp.status_code,resp.content,resp.headers.get('Content-Type','application/json; charset=utf-8'))
        body=json.dumps(payload,ensure_ascii=False).encode('utf-8')
        req=urllib.request.Request(url,data=body,method='POST',headers={'Content-Type':'application/json','User-Agent':'AI-CanvasPro'})
        try:
            with urllib.request.urlopen(req,timeout=timeout) as response:
                return self._proxy_response(response.status,response.read(),response.headers.get_content_type())
        except urllib.error.HTTPError as exc:
            return self._proxy_response(exc.code,exc.read(),exc.headers.get_content_type() if exc.headers else 'application/json; charset=utf-8')

    def _get_remote(self, base_url, path, query=None, allow_cloud=False, timeout=30):
        base=self._normalize_base_url(base_url,allow_cloud)
        url=self._join_url(base,path,query)
        requests=self._requests_module()
        if requests is not None:
            resp=requests.get(url,headers={'User-Agent':'AI-CanvasPro'},timeout=timeout,allow_redirects=False)
            return self._proxy_response(resp.status_code,resp.content,resp.headers.get('Content-Type','application/json; charset=utf-8'))
        req=urllib.request.Request(url,method='GET',headers={'User-Agent':'AI-CanvasPro'})
        try:
            with urllib.request.urlopen(req,timeout=timeout) as response:
                return self._proxy_response(response.status,response.read(),response.headers.get_content_type())
        except urllib.error.HTTPError as exc:
            return self._proxy_response(exc.code,exc.read(),exc.headers.get_content_type() if exc.headers else 'application/json; charset=utf-8')

    def _base_from_payload(self,payload):
        allow=_is_truthy(payload.get('allowCloudBaseUrl'))
        return self._normalize_base_url(payload.get('baseUrl') or DEFAULT_COMFYUI_BASE_URL,allow),allow

    def _handle_prompt(self, body):
        payload=self._parse_json_object(body)
        if not isinstance(payload.get('prompt'),dict): return self._json_err(400,'Missing ComfyUI prompt')
        base,allow=self._base_from_payload(payload)
        remote={'prompt':payload['prompt']}
        if payload.get('clientId') or payload.get('client_id'): remote['client_id']=payload.get('clientId') or payload.get('client_id')
        return self._post_json(base,'/prompt',remote,allow)

    def _handle_history(self, raw_path, base_url=None):
        q=self._parse_query(raw_path)
        prompt_id=str((q.get('promptId') or q.get('prompt_id') or [''])[-1]).strip()
        if not prompt_id: return self._json_err(400,'Missing ComfyUI promptId')
        allow=_is_truthy((q.get('allowCloudBaseUrl') or ['0'])[-1])
        base=self._normalize_base_url(base_url or (q.get('baseUrl') or [DEFAULT_COMFYUI_BASE_URL])[-1],allow)
        return self._get_remote(base,'/history/'+urllib.parse.quote(prompt_id,safe=''),None,allow)

    def _handle_view(self, raw_path):
        q=self._parse_query(raw_path)
        filename=str((q.get('filename') or [''])[-1]).strip()
        if not filename: return self._json_err(400,'Missing ComfyUI filename')
        allow=_is_truthy((q.get('allowCloudBaseUrl') or ['0'])[-1])
        base=self._normalize_base_url((q.get('baseUrl') or [DEFAULT_COMFYUI_BASE_URL])[-1],allow)
        remote_q=urllib.parse.urlencode({k:(v[-1] if isinstance(v,list) else v) for k,v in q.items() if k not in ('baseUrl','allowCloudBaseUrl')})
        return self._get_remote(base,'/view',remote_q,allow)

    def _handle_upload(self, body):
        # Exact multipart construction remains native-only; payload forwarding contract is recovered.
        payload=self._parse_json_object(body)
        base,allow=self._base_from_payload(payload)
        upload=payload.get('upload') or payload.get('image') or payload
        return self._post_json(base,'/upload/image',upload,allow,timeout=120)

    def _handle_system_stats(self, raw_path):
        q=self._parse_query(raw_path); allow=_is_truthy((q.get('allowCloudBaseUrl') or ['0'])[-1])
        base=self._normalize_base_url((q.get('baseUrl') or [DEFAULT_COMFYUI_BASE_URL])[-1],allow)
        return self._get_remote(base,'/system_stats',None,allow)

    def _handle_queue(self, raw_path):
        q=self._parse_query(raw_path); allow=_is_truthy((q.get('allowCloudBaseUrl') or ['0'])[-1])
        base=self._normalize_base_url((q.get('baseUrl') or [DEFAULT_COMFYUI_BASE_URL])[-1],allow)
        return self._get_remote(base,'/queue',None,allow)

    def handle_get(self, path, raw_path=None):
        raw_path=raw_path or path
        dispatch={
            '/api/v2/comfyui/history':lambda:self._handle_history(raw_path),
            '/api/v2/comfyui/view':lambda:self._handle_view(raw_path),
            '/api/v2/comfyui/system-stats':lambda:self._handle_system_stats(raw_path),
            '/api/v2/comfyui/queue':lambda:self._handle_queue(raw_path),
        }
        return dispatch[path]() if path in dispatch else None

    def handle_post(self, path, body):
        dispatch={'/api/v2/comfyui/prompt':self._handle_prompt,'/api/v2/comfyui/upload':self._handle_upload}
        return dispatch[path](body) if path in dispatch else None
