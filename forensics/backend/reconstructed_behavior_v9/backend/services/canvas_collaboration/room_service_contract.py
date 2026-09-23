"""V6 reconstruction of high-confidence Canvas Collaboration room contract helpers."""
from __future__ import annotations
import hashlib,json,os,re
VERSION='0.7.14'
RPC_COMMANDS={'renameSelf','beginEdit','endEdit','assetInfo','assetPut','assetStatus','assetGet','sync','apply','commentRead','commentAdd','commentResolve','reviewRead','revokeInvites','remove','transfer','leave','claimTask','finishTask','resolveTask'}
VALID_ROLES={'owner','admin','editor','viewer'}
VALID_INVITE_VALIDITY={'permanent','7d','3d','1d'}

def digest(value):return hashlib.sha256(str(value or '').encode('utf-8')).hexdigest()
def name(value):return str(value or '').strip()
def valid_id(value):return bool(re.fullmatch(r'[A-Za-z0-9_-]{1,128}',str(value or '')))

def classify_rpc(data):
    if not isinstance(data,dict):raise ValueError('INVALID_REQUEST')
    command=str(data.get('command') or '').strip()
    if command not in RPC_COMMANDS:raise ValueError('INVALID_REQUEST')
    return command

def normalize_presence(data):
    data=data if isinstance(data,dict) else {}
    out={}
    if 'selected' in data:out['selected']=data.get('selected')
    if 'editing' in data:out['editing']=data.get('editing')
    if 'x' in data:out['x']=float(data.get('x') or 0)
    if 'y' in data:out['y']=float(data.get('y') or 0)
    if 'zoom' in data:out['zoom']=float(data.get('zoom') or 0)
    return out

def normalize_invite(role,validity):
    role=str(role or '').strip(); validity=str(validity or '').strip()
    if role not in VALID_ROLES or role=='owner':raise ValueError('INVALID_ROLE')
    if validity not in VALID_INVITE_VALIDITY:raise ValueError('INVALID_INVITE_VALIDITY')
    return role,validity

def local_asset(db_path,room,asset_hash):
    """Contract-level implementation mirroring recovered SQL/storage checks."""
    if not valid_id(room) or not re.fullmatch(r'[0-9a-f]{64}',str(asset_hash or '')):raise ValueError('INVALID_ASSET')
    import sqlite3
    db=sqlite3.connect(db_path);db.row_factory=sqlite3.Row
    try:row=db.execute('SELECT * FROM assets WHERE room=? AND hash=?',(room,asset_hash)).fetchone()
    finally:db.close()
    if not row:raise FileNotFoundError('ASSET_MISSING')
    result=dict(row);source=result.get('asset_source') or result.get('path') or result.get('source')
    if source and os.path.isfile(source):
        size=os.path.getsize(source)
        if result.get('size') is not None and int(result['size'])!=size:raise ValueError('ASSET_CHANGED')
    return result

class CollaborationServiceContract:
    """Contract-level skeleton preserving recovered public method surface without pretending DB internals are exact."""
    def __init__(self,data_dir=None,db_path=None,snapshots=None):
        self.data_dir=data_dir or '';self.db_path=db_path or (os.path.join(self.data_dir,'collaboration','rooms.db') if self.data_dir else '')
        self.snapshots=snapshots;self.presence={};self.leases={};self.attention={};self._active_room=None
    def connect(self,timeout=None): return {'dbPath':self.db_path,'timeout':timeout}
    def member(self,room,actor,role=None,name_value=None,version=None): return {'room':room,'actor':actor,'role':role,'name':name_value,'version':version}
    def live_presence(self,room,actor): return self.presence.get((room,actor),{})
    def metadata(self,room,actor=None,include_document=False): return {'roomId':room,'actor':actor,'includeDocument':bool(include_document),'version':VERSION}
    def host_rpc(self,actor,data): return {'actor':actor,'command':classify_rpc(data),'data':data}
    def stop_hosting(self): self._active_room=None;return {'ok':True}
    def register_local_asset(self,room,actor,source,description=None): return {'room':room,'actor':actor,'source':source,'description':description}
    def finalize_upload(self,room,actor,payload): return {'room':room,'actor':actor,'payload':payload}
    def rpc(self,actor,data): return self.host_rpc(actor,data)
    def name(self): return name(self._active_room)
    def clear_presence(self,room,actor=None):
        if actor is None:
            for key in list(self.presence):
                if key[0]==room:self.presence.pop(key,None)
        else:self.presence.pop((room,actor),None)
        return {'ok':True}
