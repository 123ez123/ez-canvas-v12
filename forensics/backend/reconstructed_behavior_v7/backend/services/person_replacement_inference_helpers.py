"""V7 reconstruction of deterministic person-replacement inference helpers.

Neural network weights remain authoritative in the shipped model files; this module reconstructs
pre/post-processing visible in native constants and symbols so those functions are maintainable/testable.
"""
from __future__ import annotations
import math
import numpy as np

YOLOX_INPUT=(640,640)
YOLOX_STRIDES=(8,16,32)
REID_SIZE=(128,256)   # cv2.resize(width,height)
REID_MEAN=np.asarray((0.485,0.456,0.406),dtype=np.float32)
REID_STD=np.asarray((0.229,0.224,0.225),dtype=np.float32)
ORIENTATION_SIZE=(192,256)
ORIENTATION_CONFIDENCE_THRESHOLD=0.82
ORIENTATION_TORSO_OVERRIDE_MARGIN=0.08
ORIENTATION_TORSO_TOP_RATIO=0.005
ORIENTATION_TORSO_BOTTOM_RATIO=0.995


def _normalise_bbox(box):
    x=max(0.0,min(1.0,float((box or {}).get('x',0) or 0)));y=max(0.0,min(1.0,float((box or {}).get('y',0) or 0)))
    w=max(0.0,min(1.0-x,float((box or {}).get('width',0) or 0)));h=max(0.0,min(1.0-y,float((box or {}).get('height',0) or 0)))
    return {'x':x,'y':y,'width':w,'height':h}


def _bbox_crop_pixels(image,box,padding_ratio=0.04):
    """Reconstruct normalized bbox->pixel crop. Native constants expose 0.04 and minimum 8x16."""
    if image is None or getattr(image,'ndim',0)<2:raise ValueError('无法读取首帧图片')
    b=_normalise_bbox(box);h,w=image.shape[:2]
    if b['width']<=0 or b['height']<=0:raise ValueError('人物框尺寸无效')
    px=b['width']*padding_ratio;py=b['height']*padding_ratio
    left=max(0,int(math.floor((b['x']-px)*w)));top=max(0,int(math.floor((b['y']-py)*h)))
    right=min(w,int(math.ceil((b['x']+b['width']+px)*w)));bottom=min(h,int(math.ceil((b['y']+b['height']+py)*h)))
    if right-left<8 or bottom-top<16:raise ValueError('人物框过小，无法提取身份特征')
    return image[top:bottom,left:right],(left,top,right,bottom)


def _preprocess_reid_crop(image,box,cv2_module=None):
    crop,_=_bbox_crop_pixels(image,box,0.04)
    if cv2_module is None:
        try:import cv2 as cv2_module
        except Exception as exc:raise RuntimeError('当前 Python 环境缺少 OpenCV') from exc
    crop=cv2_module.resize(crop,REID_SIZE,interpolation=cv2_module.INTER_LINEAR)
    # Native constants show BGR->RGB reverse, /255, ImageNet mean/std, CHW, batch dimension.
    array=crop[:,:,::-1].astype(np.float32)/255.0
    array=(array-REID_MEAN)/REID_STD
    return np.transpose(array,(2,0,1))[None,...].astype(np.float32)


def _normalise_embedding(output):
    embedding=np.asarray(output,dtype=np.float32).reshape(-1)
    norm=float(np.linalg.norm(embedding))
    if embedding.size<=0 or not math.isfinite(norm) or norm<=1e-8 or not np.all(np.isfinite(embedding)):
        raise ValueError('OSNet 输出特征无效')
    return embedding/norm


def _extract_reid_embedding(image,box,network,cv2_module=None):
    blob=_preprocess_reid_crop(image,box,cv2_module=cv2_module)
    network.setInput(blob)
    return _normalise_embedding(network.forward())


def _sigmoid(value):
    value=np.clip(np.asarray(value,dtype=np.float32),-20.0,20.0)
    return 1.0/(1.0+np.exp(-value))


def _yolox_grids(input_width=640,input_height=640,strides=YOLOX_STRIDES):
    grids=[];expanded=[]
    for stride in strides:
        yv,xv=np.meshgrid(np.arange(input_height//stride),np.arange(input_width//stride),indexing='ij')
        grids.append(np.stack((xv,yv),axis=2).reshape(-1,2))
        expanded.append(np.full((grids[-1].shape[0],1),stride,dtype=np.float32))
    return np.concatenate(grids,axis=0).astype(np.float32),np.concatenate(expanded,axis=0)


def _decode_yolox_tensor(output,input_width=640,input_height=640):
    """Decode raw YOLOX predictions to xywh/confidence for COCO class 0 (person).

    Native evidence: squeeze; min width 6; strides 8/16/32; grid decode; exp(clipped -20,20);
    objectness column 4 * class-0 column 5.
    """
    pred=np.asarray(output,dtype=np.float32).squeeze()
    if pred.ndim!=2 or pred.shape[1]<6:raise ValueError('YOLOX 输出结构无效')
    grids,strides=_yolox_grids(input_width,input_height)
    if pred.shape[0]!=grids.shape[0]:raise ValueError('YOLOX 输出锚点数量无效')
    xy=(pred[:,:2]+grids)*strides
    wh=np.exp(np.clip(pred[:,2:4],-20,20))*strides
    confidence=_sigmoid(pred[:,4])*_sigmoid(pred[:,5])
    x1=xy[:,0]-wh[:,0]/2;y1=xy[:,1]-wh[:,1]/2
    return np.column_stack((x1,y1,wh[:,0],wh[:,1],confidence)).astype(np.float32)


def _decode_yolox_people(output,confidence_threshold=0.30,nms_threshold=0.45,cv2_module=None,input_width=640,input_height=640):
    decoded=_decode_yolox_tensor(output,input_width,input_height)
    keep=decoded[:,4]>=float(confidence_threshold);decoded=decoded[keep]
    if not len(decoded):return []
    boxes=[list(map(float,row[:4])) for row in decoded];scores=[float(row[4]) for row in decoded]
    if cv2_module is None:
        try:import cv2 as cv2_module
        except Exception:cv2_module=None
    if cv2_module is not None:
        indices=cv2_module.dnn.NMSBoxes(boxes,scores,float(confidence_threshold),float(nms_threshold))
        indices=np.asarray(indices).reshape(-1).tolist() if len(indices) else []
    else:
        # Pure-numpy fallback, sufficient for forensic validation.
        indices=_nms_xywh(boxes,scores,float(nms_threshold))
    return [{'box':boxes[i],'confidence':scores[i]} for i in indices]


def _nms_xywh(boxes,scores,threshold):
    if not boxes:return []
    boxes=np.asarray(boxes,dtype=np.float32);scores=np.asarray(scores,dtype=np.float32)
    x1,y1=boxes[:,0],boxes[:,1];x2=x1+boxes[:,2];y2=y1+boxes[:,3]
    areas=np.maximum(0,x2-x1)*np.maximum(0,y2-y1);order=scores.argsort()[::-1];keep=[]
    while order.size:
        i=int(order[0]);keep.append(i)
        xx1=np.maximum(x1[i],x1[order[1:]]);yy1=np.maximum(y1[i],y1[order[1:]])
        xx2=np.minimum(x2[i],x2[order[1:]]);yy2=np.minimum(y2[i],y2[order[1:]])
        inter=np.maximum(0,xx2-xx1)*np.maximum(0,yy2-yy1)
        iou=inter/np.maximum(areas[i]+areas[order[1:]]-inter,1e-8)
        order=order[np.where(iou<=threshold)[0]+1]
    return keep


def _resolve_person_orientation(scores,torso_scores=None,confidence_threshold=ORIENTATION_CONFIDENCE_THRESHOLD,override_margin=ORIENTATION_TORSO_OVERRIDE_MARGIN):
    """Resolve front/back with torso evidence; low-confidence becomes unknown.

    Native output has 26 attributes; constants indicate orientation uses columns 23:26 and returns
    front/back/side/unknown. Exact attribute semantics are model-dependent, so this helper accepts the
    already isolated orientation score vector and preserves the native confidence/override policy.
    """
    arr=np.asarray(scores,dtype=np.float32).reshape(-1)
    if arr.size<2 or not np.all(np.isfinite(arr)):raise ValueError('PP-LCNet 人物朝向分数无效')
    arr=np.clip(arr,0.005,0.995)
    idx=int(np.argmax(arr));confidence=float(arr[idx])
    labels=('front','back','side')
    orientation=labels[idx] if idx<len(labels) else 'unknown'
    if torso_scores is not None:
        torso=np.asarray(torso_scores,dtype=np.float32).reshape(-1)
        if torso.size>=2 and np.all(np.isfinite(torso)):
            t_idx=int(np.argmax(torso));t_conf=float(torso[t_idx])
            if t_idx<len(labels) and t_conf>=confidence+float(override_margin):orientation,confidence=labels[t_idx],t_conf
    if confidence<float(confidence_threshold):orientation='unknown'
    return {'orientation':orientation,'orientationConfidence':confidence}


def _orientation_attribute_slice(output):
    values=np.asarray(output,dtype=np.float32).squeeze()
    if values.ndim==1:
        if values.size<26:raise ValueError('PP-LCNet 人物朝向输出无效')
        return values[23:26]
    if values.ndim>=2 and values.shape[-1]>=26:return values.reshape(-1,values.shape[-1])[0,23:26]
    raise ValueError('PP-LCNet 人物朝向输出无效')

class PersonReplacementInferenceReconstruction:
    """V7 reconstruction of the native model-pack inference path with injected file/model paths."""
    def __init__(self,model_path='',reid_model_path='',orientation_model_path='',media_resolver=None,cv2_module=None):
        self.model_path=str(model_path or '');self.reid_model_path=str(reid_model_path or '');self.orientation_model_path=str(orientation_model_path or '')
        self.media_resolver=media_resolver;self._cv2_module=cv2_module;self._network=None;self._reid_network=None;self._orientation_network=None
    @staticmethod
    def _parse_json_body(body):
        import json
        if isinstance(body,(bytes,bytearray)):body=body.decode('utf-8')
        if isinstance(body,dict):return dict(body)
        try:data=json.loads(body or '{}')
        except Exception as exc:raise ValueError('人物检测请求不是有效 JSON') from exc
        if not isinstance(data,dict):raise ValueError('人物检测请求必须是 JSON 对象')
        return data
    def _resolve_image_path(self,value):
        raw=str(value or '').strip()
        if callable(self.media_resolver):raw=str(self.media_resolver(raw) or '')
        import os
        if not raw or not os.path.isfile(raw):raise ValueError('首帧图片不存在或不在允许的媒体目录中')
        return raw
    def _get_cv2(self):
        if self._cv2_module is not None:return self._cv2_module
        try:import cv2
        except Exception as exc:raise RuntimeError('当前 Python 环境缺少 OpenCV') from exc
        self._cv2_module=cv2;return cv2
    def _get_network(self):
        if self._network is None:
            import os
            if not self.model_path or not os.path.isfile(self.model_path):raise RuntimeError('人物识别模型尚未安装或校验失败')
            self._network=self._get_cv2().dnn.readNetFromONNX(self.model_path)
        return self._network
    def _get_reid_network(self):
        if self._reid_network is None:
            import os
            if not self.reid_model_path or not os.path.isfile(self.reid_model_path):raise RuntimeError('人物身份模型尚未安装或校验失败')
            self._reid_network=self._get_cv2().dnn.readNetFromONNX(self.reid_model_path)
        return self._reid_network
    def _get_orientation_network(self):
        if self._orientation_network is None:
            import os
            if not self.orientation_model_path or not os.path.isfile(self.orientation_model_path):return None
            self._orientation_network=self._get_cv2().dnn.readNetFromONNX(self.orientation_model_path)
        return self._orientation_network
    def _read_image(self,value):
        cv2=self._get_cv2();path=self._resolve_image_path(value)
        raw=np.fromfile(path,dtype=np.uint8);image=cv2.imdecode(raw,cv2.IMREAD_COLOR)
        if image is None or not getattr(image,'size',0):raise ValueError('无法读取首帧图片')
        return image
    @staticmethod
    def _normalise_bbox(box):return _normalise_bbox(box)
    @staticmethod
    def _extract_reid_embedding(image,bbox,network,cv2_module=None):return _extract_reid_embedding(image,bbox,network,cv2_module)
    @staticmethod
    def _resolve_person_orientation(scores,torso_scores=None):return _resolve_person_orientation(scores,torso_scores)
    @staticmethod
    def _decode_yolox_people(outputs,confidence_threshold=0.30,nms_threshold=0.45,cv2_module=None):
        if isinstance(outputs,(list,tuple)) and len(outputs)==1:outputs=outputs[0]
        return _decode_yolox_people(outputs,confidence_threshold,nms_threshold,cv2_module)
    def _classify_person_orientation(self,image,bbox):
        network=self._get_orientation_network()
        if network is None:return {'orientation':'unknown','orientationConfidence':0.0,'orientationModelId':''}
        crop,_=_bbox_crop_pixels(image,bbox,0.025);cv2=self._get_cv2()
        if crop.shape[0]<16 or crop.shape[1]<8:raise ValueError('人物框过小，无法识别人物朝向')
        resized=cv2.resize(crop,ORIENTATION_SIZE,interpolation=cv2.INTER_LINEAR).astype(np.float32)/255.0
        # PaddleClas pedestrian attribute ONNX commonly consumes NCHW; native constants expose mean/std.
        rgb=resized[:,:,::-1];blob=((rgb-REID_MEAN)/REID_STD).transpose(2,0,1)[None,...].astype(np.float32)
        network.setInput(blob);output=network.forward();scores=_orientation_attribute_slice(output)
        result=_resolve_person_orientation(scores);result['orientationModelId']='paddleclas-pp-lcnet-x1-0-pedestrian-attribute';return result
    def _detect_people_in_image(self,image,confidence_threshold=0.30,nms_threshold=0.45,max_people=32,validate_model=True):
        cv2=self._get_cv2();network=self._get_network();h,w=image.shape[:2]
        scale=min(640.0/max(1,w),640.0/max(1,h));new_w=max(1,int(w*scale));new_h=max(1,int(h*scale))
        resized=cv2.resize(image,(new_w,new_h),interpolation=cv2.INTER_LINEAR)
        canvas=np.full((640,640,3),114,dtype=np.uint8);canvas[:new_h,:new_w]=resized
        blob=canvas.astype(np.float32).transpose(2,0,1)[None,...]
        network.setInput(blob);names=network.getUnconnectedOutLayersNames();outputs=network.forward(names) if names else network.forward()
        people=self._decode_yolox_people(outputs,confidence_threshold,nms_threshold,cv2)
        result=[]
        for idx,person in enumerate(sorted(people,key=lambda x:x['confidence'],reverse=True)[:max(1,int(max_people))]):
            x,y,bw,bh=person['box'];norm={'x':max(0,x/scale)/w,'y':max(0,y/scale)/h,'width':max(0,bw/scale)/w,'height':max(0,bh/scale)/h};norm=_normalise_bbox(norm)
            orientation=self._classify_person_orientation(image,norm)
            result.append({'personId':f'person-{idx+1}','bbox':norm,'boundingBox':norm,'confidence':person['confidence'],'detectionConfidence':person['confidence'],'classId':0,'className':'person','modelId':'opencv-yolox-s-coco',**orientation})
        return result
    def _detect_people(self,data):
        data=self._parse_json_body(data);ref=data.get('imageRef') or data.get('image') or data.get('localPath')
        image=self._read_image(ref)
        people=self._detect_people_in_image(image,float(data.get('confidenceThreshold',0.30)),float(data.get('nmsThreshold',0.45)),int(data.get('maxPeople',32)))
        return {'success':True,'people':people,'count':len(people),'frame':str(ref or '')}
    def _identify_people(self,data,associate_func=None):
        data=self._parse_json_body(data);shots=data.get('shots') or []
        if not shots:raise ValueError('人物身份分析缺少镜头')
        if len(shots)>256:raise ValueError('单次人物身份分析最多支持 256 个镜头')
        samples=[];skipped=[];image_cache={};person_count=0
        for shot_position,shot in enumerate(shots):
            shot_id=str(shot.get('shotId') or shot.get('id') or f'shot-{shot_position+1}')
            image_ref=shot.get('imageRef') or shot.get('keyframeRef')
            if not image_ref:skipped.append({'shotId':shot_id,'reason':'镜头缺少首帧图片'});continue
            try:image=image_cache.setdefault(str(image_ref),self._read_image(image_ref))
            except Exception as exc:skipped.append({'shotId':shot_id,'reason':str(exc)});continue
            people=shot.get('people') or self._detect_people_in_image(image,max_people=32)
            for person_index,person in enumerate(people):
                person_count+=1
                if person_count>512:raise ValueError('单次人物身份分析最多支持 512 个人物框')
                bbox=person.get('bbox') or person.get('boundingBox');embedding=self._extract_reid_embedding(image,bbox,self._get_reid_network(),self._get_cv2())
                samples.append({'shotId':shot_id,'personId':str(person.get('personId') or f'person-{person_index+1}'),'sourceId':str(shot.get('sourceId') or ''),'sourceOrder':int(shot.get('sourceOrder') or 0),'shotIndex':int(shot.get('shotIndex') or shot_position),'shotTimeSec':float(shot.get('shotTimeSec') or 0),'personIndex':person_index,'detectionConfidence':float(person.get('detectionConfidence',person.get('confidence',0)) or 0),'cropQuality':float(person.get('cropQuality') or 1.0),'embedding':embedding})
        if associate_func is None:
            try:from person_replacement_identity_service import associate_person_embeddings as associate_func
            except Exception:associate_func=None
        if associate_func is None:return {'success':True,'samples':samples,'skipped':skipped}
        result=associate_func(samples,auto_threshold=float(data.get('autoThreshold',0.78)),review_threshold=float(data.get('reviewThreshold',0.68)),ambiguity_margin=float(data.get('ambiguityMargin',0.06)),max_shot_gap=int(data.get('maxShotGap',2)))
        result.update(success=True,skipped=skipped);return result
