"""High-confidence helper reconstruction from ComfyUiRouteService. Not original source."""
from __future__ import annotations
import ipaddress, json, socket, urllib.parse
DEFAULT_COMFYUI_BASE_URL='http://127.0.0.1:8188'

def _normalize_host(value):
    return str(value or '').strip().strip('[]').rstrip('.').lower()

def _parse_ip_address(value):
    try:
        return ipaddress.ip_address(_normalize_host(value).split('%',1)[0])
    except ValueError:
        return None

def _is_numeric_ipv4_literal_variant(host):
    text=_normalize_host(host)
    parts=text.split(':')[0].split('.')
    return bool(parts) and all(part.isdigit() for part in parts)

def _is_truthy(value):
    if isinstance(value,(int,float)):
        return bool(value)
    return str(value or '').strip().lower() in ('1','true','yes','on')

def _parse_json_object(body):
    if isinstance(body,(bytes,bytearray)):
        body=bytes(body).decode('utf-8')
    data=json.loads(body or '{}')
    if not isinstance(data,dict):
        raise ValueError('Invalid JSON')
    return data

def _parse_query(raw_path,max_num_fields=20):
    return urllib.parse.parse_qs(urllib.parse.urlparse(raw_path).query, keep_blank_values=True, max_num_fields=max_num_fields)

def _resolve_host_addresses_default(host, port=80):
    addresses=[]
    for info in socket.getaddrinfo(host, port, type=socket.SOCK_STREAM):
        address=info[4][0]
        if address not in addresses:
            addresses.append(address)
    return addresses

def _join_url(base_url,path,query=None):
    return base_url.rstrip('/') + '/' + str(path or '').lstrip('/') + ((('?' + query) if query else ''))
