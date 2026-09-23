"""V6 reconstruction of high-confidence model-pack/status/geometry behavior.
Detection neural-network execution remains native-authoritative.
"""
from __future__ import annotations
import hashlib,json,math,os,urllib.parse
PACK_ID='person-replacement-model-pack'; PACK_VERSION='2'
MODEL_ID='opencv-yolox-s-coco'; MODEL_FILENAME='object_detection_yolox_2022nov.onnx'; MODEL_SHA256='c5c2d13e59ae883e6af3b45daea64af4833a4951c92d116ec270d9ddbe998063'
REID_MODEL_ID='torchreid-osnet-x0-25-msmt17'; REID_MODEL_FILENAME='osnet_x0_25_msmt17.onnx'; REID_MODEL_SHA256='e78604f4ccda49b8f41cd0f8f7303800ce75d2361895ebb0729513c1bf53d277'
ORIENTATION_MODEL_ID='paddleclas-pp-lcnet-x1-0-pedestrian-attribute'; ORIENTATION_MODEL_FILENAME='pp_lcnet_x1_0_pedestrian_attribute.aicmodel'; ORIENTATION_MODEL_SHA256='e44972e4dcfe78e124590949b0193a3c84e559b433c6ceffcf54ddabf8208985'
ORIENTATION_LABELS=('front','back')

def _sha256(path):
    h=hashlib.sha256()
    with open(path,'rb') as f:
        for block in iter(lambda:f.read(262144),b''):h.update(block)
    return h.hexdigest()

def _source_label(source):
    if isinstance(source,dict):return str(source.get('id') or source.get('label') or source.get('url') or '').strip()
    text=str(source or '').strip()
    try:return urllib.parse.urlparse(text).hostname or text
    except Exception:return text

def _new_progress(state='idle'):
    return {'state':state,'downloadedBytes':0,'totalBytes':0,'percent':0.0,'currentSource':'','completedSources':0,'totalSources':0,'message':''}

def _normalise_bbox(box):
    x=max(0.0,min(1.0,float((box or {}).get('x',0) or 0))); y=max(0.0,min(1.0,float((box or {}).get('y',0) or 0)))
    w=max(0.0,min(1.0-x,float((box or {}).get('width',0) or 0))); h=max(0.0,min(1.0-y,float((box or {}).get('height',0) or 0)))
    return {'x':x,'y':y,'width':w,'height':h}

def _expand_detection_bbox(box,padding_ratio=0.10):
    b=_normalise_bbox(box); px=b['width']*padding_ratio; py=b['height']*padding_ratio
    x=max(0,b['x']-px); y=max(0,b['y']-py); right=min(1,b['x']+b['width']+px); bottom=min(1,b['y']+b['height']+py)
    return {'x':x,'y':y,'width':right-x,'height':bottom-y}

def _read_valid_manifest(pack_dir):
    path=os.path.join(pack_dir,'manifest.json')
    try:data=json.load(open(path,encoding='utf-8'))
    except (OSError,json.JSONDecodeError):return None
    if data.get('packId')!=PACK_ID or str(data.get('version'))!=PACK_VERSION:return None
    required=[(MODEL_FILENAME,MODEL_SHA256),(REID_MODEL_FILENAME,REID_MODEL_SHA256)]
    for filename,digest in required:
        fp=os.path.join(pack_dir,'models',filename)
        if not os.path.isfile(fp) or _sha256(fp)!=digest:return None
    return data

def _orientation_model_metadata(path):
    installed=bool(path and os.path.isfile(path))
    return {'id':ORIENTATION_MODEL_ID,'filename':ORIENTATION_MODEL_FILENAME,'path':path or '', 'installed':installed,'sha256':_sha256(path) if installed else '', 'expectedSha256':ORIENTATION_MODEL_SHA256,'labels':list(ORIENTATION_LABELS),'license':'Apache-2.0','bundled':True}

class PersonReplacementModelPackRouteService:
    def __init__(self,assets_dir_getter,orientation_model_path=None):
        self._get_assets_dir=assets_dir_getter; self._orientation_model_path=orientation_model_path or '' ; self._install_progress=_new_progress()
    @staticmethod
    def _json_ok(data):return {'kind':'json_ok','data':data}
    @staticmethod
    def _json_err(code,message):return {'kind':'json_err','code':int(code),'message':str(message)}
    def _pack_dir(self):return os.path.join(self._get_assets_dir(),PACK_ID)
    def _manifest_path(self):return os.path.join(self._pack_dir(),'manifest.json')
    def _model_path(self):return os.path.join(self._pack_dir(),'models',MODEL_FILENAME)
    def _reid_model_path(self):return os.path.join(self._pack_dir(),'models',REID_MODEL_FILENAME)
    @staticmethod
    def _sha256(path):return _sha256(path)
    @staticmethod
    def _source_label(source):return _source_label(source)
    def _progress_snapshot(self):return dict(self._install_progress)
    def _set_progress(self,**updates):self._install_progress.update(updates);return self._progress_snapshot()
    def _read_valid_manifest(self):return _read_valid_manifest(self._pack_dir())
    def _orientation_model_metadata(self):return _orientation_model_metadata(self._orientation_model_path)
    def _status_payload(self):
        manifest=self._read_valid_manifest(); installed=manifest is not None
        model={'id':MODEL_ID,'filename':MODEL_FILENAME,'path':self._model_path(),'installed':os.path.isfile(self._model_path()),'expectedSha256':MODEL_SHA256}
        reid={'id':REID_MODEL_ID,'filename':REID_MODEL_FILENAME,'path':self._reid_model_path(),'installed':os.path.isfile(self._reid_model_path()),'expectedSha256':REID_MODEL_SHA256}
        return {'success':True,'installed':installed,'packId':PACK_ID,'version':str((manifest or {}).get('version') or ''),'requiredVersion':PACK_VERSION,'model':model,'reidModel':reid,'orientationModel':self._orientation_model_metadata(),'models':[model,reid,self._orientation_model_metadata()],'installProgress':self._progress_snapshot()}
    @staticmethod
    def _normalise_bbox(box):return _normalise_bbox(box)
    @staticmethod
    def _expand_detection_bbox(box,padding_ratio=0.10):return _expand_detection_bbox(box,padding_ratio)
    def handle_get(self,path):
        return self._json_ok(self._status_payload()) if path=='/api/v2/person-replacement/model-pack/status' else None
    def handle_post(self,path,body):
        if path=='/api/v2/person-replacement/model-pack/install':return {'kind':'forensic_native_required','operation':'install'}
        if path=='/api/v2/person-replacement/detect':return {'kind':'forensic_native_required','operation':'detect','body':body}
        if path=='/api/v2/person-replacement/identify':return {'kind':'forensic_native_required','operation':'identify','body':body}
        return None
