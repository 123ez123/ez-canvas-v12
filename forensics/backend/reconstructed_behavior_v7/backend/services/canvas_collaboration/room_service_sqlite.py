"""V7 high-confidence SQLite reconstruction of Canvas Collaboration room service.

SQL statements, limits, commands and user-facing errors come directly from the shipped Nuitka
constant table.  Transport/presence details that depend on other original modules remain separated.
"""
from __future__ import annotations
import hashlib,json,secrets,sqlite3,time
from contextlib import contextmanager

VERSION='0.7.14';MAX_ROOMS=100;MAX_MEMBERS=20
ROLES={'owner','admin','editor','viewer'};INVITE_ROLES={'admin','editor','viewer'}
VALIDITY_SECONDS={'1d':86400,'3d':3*86400,'7d':7*86400,'permanent':0}
SCHEMA='''
PRAGMA journal_mode=WAL;
CREATE TABLE IF NOT EXISTS rooms(id TEXT PRIMARY KEY, name TEXT NOT NULL, version TEXT NOT NULL, revision INTEGER NOT NULL, document TEXT NOT NULL, closed INTEGER NOT NULL DEFAULT 0);
CREATE TABLE IF NOT EXISTS members(room TEXT NOT NULL, actor TEXT NOT NULL, name TEXT NOT NULL, role TEXT NOT NULL, PRIMARY KEY(room,actor));
CREATE TABLE IF NOT EXISTS member_colors(room TEXT NOT NULL, actor TEXT NOT NULL, color INTEGER NOT NULL, PRIMARY KEY(room,actor));
CREATE TABLE IF NOT EXISTS invites(token TEXT PRIMARY KEY, room TEXT NOT NULL, role TEXT NOT NULL, expires REAL NOT NULL, uses INTEGER NOT NULL);
CREATE TABLE IF NOT EXISTS invitation_links(room TEXT NOT NULL, role TEXT NOT NULL, validity TEXT NOT NULL, invite TEXT NOT NULL, PRIMARY KEY(room,role,validity));
CREATE TABLE IF NOT EXISTS operations(room TEXT NOT NULL, id TEXT NOT NULL, actor TEXT NOT NULL, revision INTEGER NOT NULL, changes TEXT NOT NULL, PRIMARY KEY(room,id), UNIQUE(room,revision));
CREATE TABLE IF NOT EXISTS receipts(room TEXT NOT NULL, id TEXT NOT NULL, actor TEXT NOT NULL, revision INTEGER NOT NULL, hash TEXT NOT NULL, PRIMARY KEY(room,id));
CREATE TABLE IF NOT EXISTS assets(room TEXT NOT NULL, hash TEXT NOT NULL, size INTEGER NOT NULL, mime TEXT NOT NULL, PRIMARY KEY(room,hash));
CREATE TABLE IF NOT EXISTS asset_sources(room TEXT NOT NULL, hash TEXT NOT NULL, path TEXT NOT NULL, size INTEGER NOT NULL, mtime INTEGER NOT NULL, PRIMARY KEY(room,hash));
CREATE TABLE IF NOT EXISTS jobs(room TEXT NOT NULL, node TEXT NOT NULL, id TEXT NOT NULL, actor TEXT NOT NULL, client TEXT NOT NULL, status TEXT NOT NULL, PRIMARY KEY(room,node));
'''

class CollaborationError(RuntimeError):
    def __init__(self,code,message,status=400):super().__init__(message);self.code=code;self.message=message;self.status=status

def digest(value):return hashlib.sha256(str(value or '').encode('utf-8')).hexdigest()
def _json(value):return json.dumps(value,ensure_ascii=False,separators=(',',':'),sort_keys=True)
def _loads(value,default=None):
    try:return json.loads(value)
    except Exception:return default

def _require(condition,code,message,status=400):
    if not condition:raise CollaborationError(code,message,status)

def _display_name(value,default='成员'):
    value=str(value or '').strip()[:32];return value or default

class CollaborationRoomStore:
    def __init__(self,db_path):
        self.db_path=str(db_path);self._initialize()
    def _initialize(self):
        with self.connect() as db:
            db.executescript(SCHEMA)
            db.execute("UPDATE rooms SET version=? WHERE version='0.7.13'",(VERSION,))
    def connect(self,timeout=30):
        db=sqlite3.connect(self.db_path,timeout=timeout,isolation_level=None);db.row_factory=sqlite3.Row;return db
    @contextmanager
    def transaction(self,immediate=True):
        db=self.connect()
        try:
            db.execute('BEGIN IMMEDIATE' if immediate else 'BEGIN');yield db;db.commit()
        except Exception:
            db.rollback();raise
        finally:db.close()
    @staticmethod
    def _member(db,room,actor):
        row=db.execute('SELECT * FROM members WHERE room=? AND actor=?',(room,actor)).fetchone()
        return dict(row) if row else None
    @staticmethod
    def _room(db,room):
        row=db.execute('SELECT * FROM rooms WHERE id=? AND closed=0',(room,)).fetchone();return dict(row) if row else None
    def list_rooms(self,actor):
        with self.connect() as db:return [dict(r) for r in db.execute("SELECT r.id,r.name,m.role FROM rooms r JOIN members m ON m.room=r.id WHERE m.actor=? AND r.closed=0 ORDER BY r.rowid DESC LIMIT 100",(actor,))]
    def create_room(self,actor,name='协作画布',document=None,room_id=None):
        document=document if isinstance(document,dict) else {'nodes':{},'edges':{}}
        with self.transaction() as db:
            count=db.execute("SELECT COUNT(*) FROM members m JOIN rooms r ON r.id=m.room WHERE m.actor=? AND m.role='owner' AND r.closed=0",(actor,)).fetchone()[0]
            _require(count<MAX_ROOMS,'ROOM_LIMIT','已达到创建房间上限')
            rid=str(room_id or secrets.token_hex(16));title=str(name or '协作画布').strip()[:80] or '协作画布'
            db.execute('INSERT INTO rooms VALUES(?,?,?,?,?,0)',(rid,title,VERSION,0,_json(document)))
            db.execute("INSERT INTO members VALUES(?,?,?,'owner')",(rid,actor,_display_name(actor)))
            return {'roomId':rid,'name':title,'role':'owner','revision':0,'document':document,'version':VERSION}
    def join_room(self,actor,invite_token,display_name=None):
        now=time.time()
        with self.transaction() as db:
            invite=db.execute('SELECT * FROM invites WHERE token=? AND (expires=0 OR expires>?) AND uses!=0',(invite_token,now)).fetchone()
            _require(invite is not None,'INVITE_EXPIRED','邀请已失效，请向管理员索取新邀请',410)
            room=self._room(db,invite['room']);_require(room is not None,'ROOM_OFFLINE','协作已关闭',409)
            _require(room['version']==VERSION,'VERSION_MISMATCH','协作版本不兼容',426)
            existing=db.execute('SELECT 1 FROM members WHERE room=? AND actor=?',(room['id'],actor)).fetchone()
            if not existing:
                count=db.execute('SELECT COUNT(*) FROM members WHERE room=?',(room['id'],)).fetchone()[0]
                _require(count<MAX_MEMBERS,'ROOM_LIMIT','第一版每张画布最多 20 位成员')
                db.execute('INSERT INTO members VALUES(?,?,?,?)',(room['id'],actor,_display_name(display_name,actor),invite['role']))
                if invite['uses']>0:db.execute('UPDATE invites SET uses=uses-1 WHERE token=? AND uses>0',(invite_token,))
            return self.metadata(db,room['id'],actor,include_document=True)
    def metadata(self,db,room,actor=None,include_document=False):
        r=self._room(db,room);_require(r is not None,'ROOM_OFFLINE','协作已关闭',409)
        members=[dict(x) for x in db.execute('SELECT actor AS id,name,role FROM members WHERE room=? ORDER BY role,name',(room,))]
        jobs=[dict(x) for x in db.execute('SELECT node,id,actor,client,status FROM jobs WHERE room=?',(room,))]
        result={'roomId':r['id'],'name':r['name'],'version':r['version'],'revision':r['revision'],'members':members,'jobs':jobs}
        if actor:result['member']=self._member(db,room,actor)
        if include_document:result['document']=_loads(r['document'],{})
        return result
    def rename_self(self,room,actor,display_name):
        name=_display_name(display_name,'');_require(bool(name),'INVALID_REQUEST','昵称请输入 1–32 个字符')
        with self.transaction() as db:
            _require(self._member(db,room,actor),'FORBIDDEN','成员不存在',403);db.execute('UPDATE members SET name=? WHERE room=? AND actor=?',(name,room,actor));return {'actorId':actor,'displayName':name}
    def asset_info(self,room,hashes):
        result={}
        with self.connect() as db:
            for h in list(hashes or [])[:200]:
                row=db.execute('SELECT hash,size,mime FROM assets WHERE room=? AND hash=?',(room,h)).fetchone()
                if row:result[h]=dict(row)
        return result
    def sync(self,room,revision):
        try:revision=int(revision)
        except Exception:raise CollaborationError('INVALID_REVISION','版本无效，请重新进入协作')
        with self.connect() as db:
            current=self._room(db,room);_require(current is not None,'ROOM_OFFLINE','协作已关闭',409)
            if revision<0:return {'revision':current['revision'],'document':_loads(current['document'],{}),'operations':[]}
            ops=[dict(r) for r in db.execute('SELECT * FROM operations WHERE room=? AND revision>? ORDER BY revision',(room,revision))]
            for op in ops:op['changes']=_loads(op['changes'],[])
            return {'revision':current['revision'],'operations':ops}
    def apply(self,room,actor,operation_id,changes,apply_changes_func):
        _require(bool(str(operation_id or '').strip()),'INVALID_OPERATION','操作身份无效')
        changes=changes if isinstance(changes,list) else []
        encoded=_json(changes);change_hash=digest(encoded)
        with self.transaction() as db:
            member=self._member(db,room,actor);_require(member is not None,'FORBIDDEN','成员不存在',403);_require(member['role'] in {'owner','admin','editor'},'FORBIDDEN','只读成员不能修改画布',403)
            receipt=db.execute('SELECT * FROM receipts WHERE room=? AND id=?',(room,operation_id)).fetchone()
            if receipt:
                _require(receipt['hash']==change_hash,'OPERATION_REUSED','操作身份已使用',409)
                return {'acceptedRevision':receipt['revision'],'operationId':operation_id,'deduplicated':True}
            row=self._room(db,room);_require(row is not None,'ROOM_OFFLINE','协作已关闭',409)
            graph=_loads(row['document'],{})
            updated=apply_changes_func(graph,changes)
            # support reconstruction returning graph directly or (graph,touched)
            if isinstance(updated,tuple):updated=updated[0]
            revision=int(row['revision'])+1
            db.execute('UPDATE rooms SET revision=?,document=? WHERE id=?',(revision,_json(updated),room))
            db.execute('INSERT INTO operations VALUES(?,?,?,?,?)',(room,operation_id,actor,revision,encoded))
            db.execute('INSERT INTO receipts VALUES(?,?,?,?,?)',(room,operation_id,actor,revision,change_hash))
            db.execute('DELETE FROM operations WHERE room=? AND revision<=?',(room,max(0,revision-200),))
            return {'acceptedRevision':revision,'operationId':operation_id}
    def create_invite(self,room,actor,role='editor',validity='permanent'):
        _require(role in INVITE_ROLES,'INVALID_ROLE','邀请权限无效');_require(validity in VALIDITY_SECONDS,'INVALID_INVITE_VALIDITY','请选择 1 天、3 天、7 天或永久')
        with self.transaction() as db:
            member=self._member(db,room,actor);_require(member and member['role'] in {'owner','admin'},'FORBIDDEN','无权创建邀请',403)
            previous=db.execute('SELECT invite FROM invitation_links WHERE room=? AND role=? AND validity=?',(room,role,validity)).fetchone()
            if previous:
                valid=db.execute('SELECT expires FROM invites WHERE token=? AND (expires=0 OR expires>?) AND uses!=0',(previous['invite'],time.time())).fetchone()
                if valid:return {'invite':previous['invite'],'role':role,'validity':validity,'expires':valid['expires']}
            token=secrets.token_urlsafe(24);seconds=VALIDITY_SECONDS[validity];expires=0 if not seconds else time.time()+seconds
            db.execute('INSERT INTO invites VALUES(?,?,?,?,?)',(token,room,role,expires,-1))
            db.execute('INSERT OR REPLACE INTO invitation_links VALUES(?,?,?,?)',(room,role,validity,token))
            return {'invite':token,'role':role,'validity':validity,'expires':expires}
    def revoke_invites(self,room,actor):
        with self.transaction() as db:
            member=self._member(db,room,actor);_require(member and member['role'] in {'owner','admin'},'FORBIDDEN','无权撤销邀请',403)
            db.execute('DELETE FROM invites WHERE room=?',(room,));db.execute('DELETE FROM invitation_links WHERE room=?',(room,));return {'ok':True}
    def manage_member(self,room,actor,member_id,action,role=None):
        with self.transaction() as db:
            caller=self._member(db,room,actor);target=self._member(db,room,member_id)
            _require(caller and target,'INVALID_REQUEST','不能修改此成员')
            _require(member_id!=actor,'INVALID_REQUEST','不能修改此成员')
            if target['role']=='admin':_require(caller['role']=='owner','FORBIDDEN','只有所有者可以管理管理员',403)
            busy=db.execute("SELECT 1 FROM jobs WHERE room=? AND actor=? AND status='running'",(room,member_id)).fetchone();_require(not busy,'TASK_BUSY','该成员仍有生成任务，请等待结束或处理离线任务',409)
            if action=='remove':db.execute('DELETE FROM members WHERE room=? AND actor=?',(room,member_id));return {'ok':True}
            if action=='transfer':raise CollaborationError('INVALID_REQUEST','本机开房不支持转移服务器，请改为分配管理员')
            _require(role in {'viewer','editor','admin'},'INVALID_ROLE','不能分配此权限')
            if role=='admin':_require(caller['role']=='owner','FORBIDDEN','只有所有者可以管理管理员',403)
            db.execute('UPDATE members SET role=? WHERE room=? AND actor=?',(role,room,member_id));return {'ok':True,'role':role}
    def close_room(self,room,actor):
        with self.transaction() as db:
            member=self._member(db,room,actor);_require(member and member['role']=='owner','OWNER_REQUIRED','房主请结束本次联机或关闭协作',403)
            busy=db.execute("SELECT 1 FROM jobs WHERE room=? AND status='running'",(room,)).fetchone();_require(not busy,'TASK_BUSY','画布仍有生成任务，请等待结束或处理离线任务',409)
            db.execute('UPDATE rooms SET closed=1 WHERE id=?',(room,));return {'ok':True}
    def leave(self,room,actor):
        with self.transaction() as db:
            member=self._member(db,room,actor);_require(member is not None,'INVALID_REQUEST','成员不存在')
            _require(member['role']!='owner','OWNER_REQUIRED','房主请结束本次联机或关闭协作',409)
            busy=db.execute("SELECT 1 FROM jobs WHERE room=? AND actor=? AND status='running'",(room,actor)).fetchone();_require(not busy,'TASK_BUSY','请先结束自己的生成任务',409)
            db.execute('DELETE FROM members WHERE room=? AND actor=?',(room,actor));return {'ok':True}
    def claim_task(self,room,actor,client,node_id,task_id):
        _require(node_id and task_id,'INVALID_TASK','请先同步生成节点')
        with self.transaction() as db:
            member=self._member(db,room,actor);_require(member and member['role'] in {'owner','admin','editor'},'FORBIDDEN','无权生成',403)
            existing=db.execute('SELECT * FROM jobs WHERE room=? AND node=?',(room,node_id)).fetchone()
            if existing and existing['status']=='running':
                if existing['id']==task_id and existing['actor']==actor:return {'ok':True,'record':dict(existing)}
                raise CollaborationError('TASK_BUSY','该节点已有生成任务，请等待完成或确认结束',409)
            db.execute("INSERT OR REPLACE INTO jobs VALUES(?,?,?,?,?,'running')",(room,node_id,task_id,actor,client));return {'ok':True,'record':{'room':room,'node':node_id,'id':task_id,'actor':actor,'client':client,'status':'running'}}
    def finish_task(self,room,actor,node_id,task_id,confirmed_stopped=False):
        with self.transaction() as db:
            member=self._member(db,room,actor);record=db.execute('SELECT * FROM jobs WHERE room=? AND node=?',(room,node_id)).fetchone();_require(record is not None,'INVALID_TASK','请先同步生成节点')
            _require(record['id']==task_id,'TASK_FORBIDDEN','任务归属已变化',409)
            _require(record['actor']==actor or (member and member['role']=='owner'),'TASK_FORBIDDEN','只有任务发起人或画布所有者可以处理',403)
            if record['actor']!=actor and not confirmed_stopped:raise CollaborationError('TASK_FORBIDDEN','执行端仍在线，请在执行端结束任务；离线后需确认外部任务已停止',409)
            db.execute("UPDATE jobs SET status='finished' WHERE room=? AND node=?",(room,node_id));return {'ok':True,'status':'finished'}
