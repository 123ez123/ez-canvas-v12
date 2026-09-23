import * as ThreeRuntime from "./threeRuntime.js";
import { PANORAMA_SCENE_CAMERA_CONSTRAINTS, resolveAdaptiveCameraClipPlanes } from "../../core/panoramaSceneMath.js";
import { estimateSceneAssetBoundingRadius } from "./sceneAssetCatalog.js";
function resolveMaxScale(_0x1a69a7) {
  if (Number.isFinite(Number(_0x1a69a7))) {
    return Math.max(0.01, Number(_0x1a69a7));
  }
  return Math.max(0.01, Number(_0x1a69a7?.x) || 1, Number(_0x1a69a7?.y) || 1, Number(_0x1a69a7?.z) || 1);
}
export function estimateSceneContentBounds(_0x573050) {
  const _0x5b5851 = {
    center: {
      x: 0,
      y: 0,
      z: 0
    },
    radius: 16
  };
  const _0x25b9c6 = (_0x319bdc, _0x5235d7) => {
    const position = _0x319bdc?.position || {};
    const _0xa5cd28 = _0x5235d7 * resolveMaxScale(_0x319bdc?.scale);
    const _0x2e3744 = {
      x: Number(position.x) || 0,
      y: Number(position.y) || 0,
      z: Number(position.z) || 0
    };
    const _0x7adfdd = _0x2e3744.x - _0x5b5851.center.x;
    const _0x43797c = _0x2e3744.y - _0x5b5851.center.y;
    const _0x3d1720 = _0x2e3744.z - _0x5b5851.center.z;
    const _0x582015 = Math.hypot(_0x7adfdd, _0x43797c, _0x3d1720);
    if (_0x582015 + _0xa5cd28 <= _0x5b5851.radius) {
      return;
    }
    if (_0x582015 + _0x5b5851.radius <= _0xa5cd28) {
      _0x5b5851.center = _0x2e3744;
      _0x5b5851.radius = _0xa5cd28;
      return;
    }
    const _0x431937 = (_0x5b5851.radius + _0x582015 + _0xa5cd28) * 0.5;
    const _0x240613 = _0x582015 > 1e-8 ? (_0x431937 - _0x5b5851.radius) / _0x582015 : 0;
    _0x5b5851.center = {
      x: _0x5b5851.center.x + _0x7adfdd * _0x240613,
      y: _0x5b5851.center.y + _0x43797c * _0x240613,
      z: _0x5b5851.center.z + _0x3d1720 * _0x240613
    };
    _0x5b5851.radius = _0x431937;
  };
  (_0x573050?.cubes || []).forEach(_0x349ad0 => {
    _0x25b9c6(_0x349ad0, estimateSceneAssetBoundingRadius(_0x349ad0?.assetId));
  });
  (_0x573050?.mannequins || []).forEach(_0x5d297f => _0x25b9c6(_0x5d297f, 1.25));
  (_0x573050?.cameras || []).forEach(_0x1878bc => _0x25b9c6(_0x1878bc, 0.35));
  return _0x5b5851;
}
export function estimateSceneContentExtent(_0x1b1c14) {
  const _0x29bcf6 = estimateSceneContentBounds(_0x1b1c14);
  return Math.hypot(_0x29bcf6.center.x, _0x29bcf6.center.y, _0x29bcf6.center.z) + _0x29bcf6.radius;
}
export function readSceneObjectFrame({
  objectType: _0x34d3dc,
  objectId: _0x2bb103,
  cubeMap: _0x1d52ff,
  mannequinMap: _0x3821be,
  cameraMap: _0x23dbba,
  camera: _0x24fca2
} = {}) {
  const _0x717137 = _0x34d3dc === "camera" ? _0x23dbba : _0x34d3dc === "mannequin" ? _0x3821be : _0x1d52ff;
  const _0x49fa90 = _0x717137?.get?.(_0x2bb103);
  const _0x5f2c91 = _0x34d3dc === "mannequin" ? _0x49fa90?.modelRoot || _0x49fa90?.proxyRoot || _0x49fa90?.group : _0x34d3dc === "camera" ? _0x49fa90?.marker || _0x49fa90?.group : _0x49fa90?.content || _0x49fa90?.group;
  if (!_0x5f2c91) {
    return null;
  }
  _0x5f2c91.updateWorldMatrix?.(true, true);
  const _0xa62e86 = new ThreeRuntime.Box3().setFromObject(_0x5f2c91, true);
  if (_0xa62e86.isEmpty()) {
    return null;
  }
  const boundingSphere = _0xa62e86.getBoundingSphere(new ThreeRuntime.Sphere());
  return {
    center: {
      x: boundingSphere.center.x,
      y: boundingSphere.center.y,
      z: boundingSphere.center.z
    },
    radius: Math.max(0.05, boundingSphere.radius),
    aspect: Math.max(0.1, Number(_0x24fca2?.aspect) || 1),
    fov: Number(_0x24fca2?.fov) || 58
  };
}
export function readSceneSelectionFrame({
  selectionObjects: _0x34099e,
  cubeMap: _0x532245,
  mannequinMap: _0x3c680c,
  cameraMap: _0x17f62d,
  camera: _0x147588
} = {}) {
  const _0x423c16 = (_0x34099e || []).map(({
    objectType: _0x20b221,
    objectId: _0x1eeca9
  }) => readSceneObjectFrame({
    objectType: _0x20b221,
    objectId: _0x1eeca9,
    cubeMap: _0x532245,
    mannequinMap: _0x3c680c,
    cameraMap: _0x17f62d,
    camera: _0x147588
  })).filter(Boolean);
  if (_0x423c16.length <= 1) {
    return _0x423c16[0] || null;
  }
  const box3 = new ThreeRuntime.Box3();
  _0x423c16.forEach(_0x1b794e => {
    const vector3 = new ThreeRuntime.Vector3(_0x1b794e.center.x, _0x1b794e.center.y, _0x1b794e.center.z);
    const _0x2b702b = Math.max(0.05, Number(_0x1b794e.radius) || 0.5);
    box3.expandByPoint(vector3.clone().addScalar(_0x2b702b));
    box3.expandByPoint(vector3.clone().addScalar(-_0x2b702b));
  });
  const boundingSphere = box3.getBoundingSphere(new ThreeRuntime.Sphere());
  return {
    center: {
      x: boundingSphere.center.x,
      y: boundingSphere.center.y,
      z: boundingSphere.center.z
    },
    radius: Math.max(0.05, Number(boundingSphere.radius) || 0.5),
    aspect: Math.max(0.1, Number(_0x147588?.aspect) || 1),
    fov: Number(_0x147588?.fov) || 58
  };
}
export function resolvePointerDollyAnchor({
  raycaster: _0x48bd84,
  pickRoots: _0x171f61,
  sceneView: _0x57cc4d,
  camera: _0x2223d3
} = {}) {
  if (!_0x48bd84?.ray) {
    return null;
  }
  const _0x917687 = Array.isArray(_0x171f61) ? _0x171f61 : [];
  const _0x492434 = _0x917687.length > 0 ? _0x48bd84.intersectObjects(_0x917687, false)[0] : null;
  if (_0x492434?.point) {
    return {
      x: _0x492434.point.x,
      y: _0x492434.point.y,
      z: _0x492434.point.z
    };
  }
  const min = PANORAMA_SCENE_CAMERA_CONSTRAINTS.scene.orbitDistance.min;
  const max = PANORAMA_SCENE_CAMERA_CONSTRAINTS.scene.orbitDistance.max;
  const _0x3c952d = Math.min(max, Math.max(min, Number(_0x57cc4d?.orbitDistance) || 8));
  const vector3 = new ThreeRuntime.Vector3();
  const plane = new ThreeRuntime.Plane(new ThreeRuntime.Vector3(0, 1, 0), 0);
  const _0x435b23 = _0x48bd84.ray.intersectPlane(plane, vector3);
  if (_0x435b23 && _0x2223d3?.position?.distanceTo?.(vector3) <= Math.max(24, _0x3c952d * 6)) {
    return {
      x: vector3.x,
      y: vector3.y,
      z: vector3.z
    };
  }
  const _0x4a7f50 = _0x48bd84.ray.at(_0x3c952d, new ThreeRuntime.Vector3());
  return {
    x: _0x4a7f50.x,
    y: _0x4a7f50.y,
    z: _0x4a7f50.z
  };
}
export function applyAdaptiveCameraProjection({
  camera: _0x28f3f0,
  pose: _0x3b5966,
  sceneState: _0x1994cd,
  sceneContentExtent: _0x367e58,
  sceneContentBounds: _0x568971,
  fallbackFov = 58
} = {}) {
  if (!_0x28f3f0 || !_0x3b5966) {
    return null;
  }
  _0x28f3f0.fov = Number.isFinite(Number(_0x3b5966.fov)) ? Number(_0x3b5966.fov) : fallbackFov;
  const target = _0x1994cd?.viewport?.sceneView?.target || {
    x: 0,
    y: 0,
    z: 0
  };
  const target2 = _0x3b5966.target || target;
  const _0x4a3a69 = Number.isFinite(Number(_0x3b5966.distance)) ? Number(_0x3b5966.distance) : Math.hypot((Number(_0x3b5966?.position?.x) || 0) - (Number(target2?.x) || 0), (Number(_0x3b5966?.position?.y) || 0) - (Number(target2?.y) || 0), (Number(_0x3b5966?.position?.z) || 0) - (Number(target2?.z) || 0)) || 8;
  const center = _0x568971?.center || {
    x: 0,
    y: 0,
    z: 0
  };
  const _0x4042db = Math.max(0, Number(_0x568971?.radius) || 0);
  const _0xdf1778 = _0x4042db ? Math.hypot((Number(_0x3b5966?.position?.x) || 0) - (Number(center.x) || 0), (Number(_0x3b5966?.position?.y) || 0) - (Number(center.y) || 0), (Number(_0x3b5966?.position?.z) || 0) - (Number(center.z) || 0)) + _0x4042db : 0;
  const adaptiveCameraClipPlanes = resolveAdaptiveCameraClipPlanes({
    focusDistance: _0x4a3a69,
    sceneExtent: _0x367e58,
    sceneDistance: _0xdf1778
  });
  _0x28f3f0.near = adaptiveCameraClipPlanes.near;
  _0x28f3f0.far = adaptiveCameraClipPlanes.far;
  _0x28f3f0.updateProjectionMatrix();
  return adaptiveCameraClipPlanes;
}
