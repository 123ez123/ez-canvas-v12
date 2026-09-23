import { normalizeDirectorMotion, applyDirectorCameraConstraint, sampleDirectorActions, directorConstraintAt } from "./directorMotion.js";
import { normalizeDirectorCameraPath } from "./directorCameraPath.js";
import { normalizeCurveVector, normalizeEasingCurve, sampleBezierEase, sampleSpatialCurve } from "./directorCurves.js";
import { normalizeDirectorClips, resolveDirectorClipSample } from "./directorClips.js";
const DEFAULT_DURATION_SECONDS = 6;
const DEFAULT_FPS = 24;
const MIN_DURATION_SECONDS = 0.1;
const MAX_DURATION_SECONDS = 3600;
const MIN_FPS = 1;
const MAX_FPS = 120;
const EASING_VALUES = new Set(["linear", "ease-in", "ease-out", "ease-in-out"]);
export const STORYBOARD_3D_OBJECT_ANIMATION_PROPERTIES = Object.freeze(["position", "rotation", "scale"]);
function finiteNumber(_0x50e250, _0x12036 = 0) {
  const _0x421b09 = Number(_0x50e250);
  if (Number.isFinite(_0x421b09)) {
    return _0x421b09;
  } else {
    return _0x12036;
  }
}
function clamp(_0x56df69, _0x2da851, _0x4f4148) {
  return Math.min(_0x4f4148, Math.max(_0x2da851, _0x56df69));
}
function normalizeVector3(_0x5d7b0f, _0x38ef1e) {
  const _0x150aa3 = Array.isArray(_0x5d7b0f) ? _0x5d7b0f : [];
  return [0, 1, 2].map(_0x2d86c7 => finiteNumber(_0x150aa3[_0x2d86c7], _0x38ef1e[_0x2d86c7]));
}
function normalizeScale(_0x1b0296) {
  return normalizeVector3(_0x1b0296, [1, 1, 1]).map(_0x12702c => Math.max(0.001, _0x12702c));
}
function normalizeTransform(_0x4f0825 = {}) {
  return {
    position: normalizeVector3(_0x4f0825.position, [0, 0, 0]),
    rotation: normalizeVector3(_0x4f0825.rotation, [0, 0, 0]),
    scale: normalizeScale(_0x4f0825.scale)
  };
}
function normalizeCamera(_0x38f960 = {}) {
  const _0x294945 = Math.max(0.001, finiteNumber(_0x38f960.near, 0.1));
  const _0x229a79 = {
    position: normalizeVector3(_0x38f960.position, [5, 4, 7]),
    target: normalizeVector3(_0x38f960.target, [0, 1.2, 0]),
    focalLength: clamp(finiteNumber(_0x38f960.focalLength, 35), 1, 500),
    near: _0x294945,
    far: Math.max(_0x294945 + 0.001, finiteNumber(_0x38f960.far, 1000)),
    aspectRatio: String(_0x38f960.aspectRatio || "16:9")
  };
  if (_0x38f960.fov != null && Number.isFinite(Number(_0x38f960.fov))) {
    _0x229a79.fov = clamp(Number(_0x38f960.fov), 1, 179);
  }
  if (_0x38f960.roll != null && Number.isFinite(Number(_0x38f960.roll))) {
    _0x229a79.roll = clamp(Number(_0x38f960.roll), -Math.PI, Math.PI);
  }
  return _0x229a79;
}
function normalizeEasing(_0x5653ab) {
  const _0x215436 = String(_0x5653ab || "ease-in-out").trim().toLowerCase();
  if (EASING_VALUES.has(_0x215436)) {
    return _0x215436;
  } else {
    return "ease-in-out";
  }
}
function createKeyframeId(_0x17380a = "keyframe", _0x21a5b6) {
  if (typeof _0x21a5b6 === "function") {
    return String(_0x21a5b6(_0x17380a));
  }
  const crypto = globalThis.crypto;
  if (typeof crypto?.randomUUID === "function") {
    return _0x17380a + "-" + crypto.randomUUID();
  }
  return _0x17380a + "-" + Date.now() + "-" + Math.random().toString(36).slice(2, 9);
}
function normalizeCameraKeyframe(_0x9ead8d, _0x52a9cb, _0x59eed2) {
  return {
    ...(normalizeCurveVector(_0x9ead8d?.inTangent) ? {
      inTangent: normalizeCurveVector(_0x9ead8d.inTangent)
    } : {}),
    ...(normalizeCurveVector(_0x9ead8d?.outTangent) ? {
      outTangent: normalizeCurveVector(_0x9ead8d.outTangent)
    } : {}),
    ...(normalizeEasingCurve(_0x9ead8d?.easingCurve) ? {
      easingCurve: normalizeEasingCurve(_0x9ead8d.easingCurve)
    } : {}),
    id: String(_0x9ead8d?.id || "camera-keyframe-" + (_0x52a9cb + 1)),
    time: Math.max(0, finiteNumber(_0x9ead8d?.time, _0x52a9cb)),
    camera: normalizeCamera(_0x9ead8d?.camera || _0x59eed2),
    easing: normalizeEasing(_0x9ead8d?.easing)
  };
}
function normalizePropertyKeyframe(_0x256a85, _0x170097, _0xbb9087, _0x1de4fe) {
  const _0x5c4306 = normalizeTransform(_0x1de4fe)[_0xbb9087];
  const _0x63fa7a = _0xbb9087 === "scale" ? normalizeScale(_0x256a85?.value) : normalizeVector3(_0x256a85?.value, _0x5c4306);
  return {
    ...(_0xbb9087 === "position" && normalizeCurveVector(_0x256a85?.inTangent) ? {
      inTangent: normalizeCurveVector(_0x256a85.inTangent)
    } : {}),
    ...(_0xbb9087 === "position" && normalizeCurveVector(_0x256a85?.outTangent) ? {
      outTangent: normalizeCurveVector(_0x256a85.outTangent)
    } : {}),
    ...(normalizeEasingCurve(_0x256a85?.easingCurve) ? {
      easingCurve: normalizeEasingCurve(_0x256a85.easingCurve)
    } : {}),
    id: String(_0x256a85?.id || _0xbb9087 + "-keyframe-" + (_0x170097 + 1)),
    time: Math.max(0, finiteNumber(_0x256a85?.time, _0x170097)),
    value: _0x63fa7a,
    easing: normalizeEasing(_0x256a85?.easing)
  };
}
function uniqueSortedKeyframes(_0x383c40, _0x2845f8) {
  const map = new Map();
  (Array.isArray(_0x383c40) ? _0x383c40 : []).forEach((_0x310455, _0x5ba120) => {
    const _0x43ac53 = _0x2845f8(_0x310455, _0x5ba120);
    if (_0x43ac53.id) {
      map.set(_0x43ac53.id, _0x43ac53);
    }
  });
  return [...map.values()].sort((_0x47e7a1, _0x4c0c33) => _0x47e7a1.time - _0x4c0c33.time || _0x47e7a1.id.localeCompare(_0x4c0c33.id));
}
function normalizeObjectTrack(_0x198d65, _0x4b3d29, _0x4d546c) {
  const _0x3ffed2 = {
    objectId: _0x4b3d29
  };
  STORYBOARD_3D_OBJECT_ANIMATION_PROPERTIES.forEach(_0xeb4703 => {
    const _0x35a181 = _0xeb4703 + "Keyframes";
    _0x3ffed2[_0x35a181] = uniqueSortedKeyframes(_0x198d65?.[_0x35a181], (_0x2ae63d, _0xc1f7f2) => normalizePropertyKeyframe(_0x2ae63d, _0xc1f7f2, _0xeb4703, _0x4d546c));
  });
  return _0x3ffed2;
}
export function createStoryboard3DShotAnimation({
  camera: _0x1a6bae,
  duration = DEFAULT_DURATION_SECONDS,
  fps = DEFAULT_FPS,
  idFactory: _0x393d3c
} = {}) {
  return {
    duration: clamp(finiteNumber(duration, DEFAULT_DURATION_SECONDS), MIN_DURATION_SECONDS, MAX_DURATION_SECONDS),
    fps: clamp(Math.round(finiteNumber(fps, DEFAULT_FPS)), MIN_FPS, MAX_FPS),
    loop: false,
    cameraKeyframes: [{
      id: createKeyframeId("camera-keyframe", _0x393d3c),
      time: 0,
      camera: normalizeCamera(_0x1a6bae),
      easing: "ease-in-out"
    }],
    objectTracks: [],
    ...normalizeDirectorMotion()
  };
}
export function normalizeStoryboard3DShotAnimation(_0x1a9860 = {}, {
  camera: _0x57c004,
  objectIds: _0x8dd6df,
  objectTransforms = {},
  idFactory: _0x540123
} = {}) {
  const _0x48143b = _0x8dd6df instanceof Set ? _0x8dd6df : Array.isArray(_0x8dd6df) ? new Set(_0x8dd6df) : null;
  const _0x3a2923 = uniqueSortedKeyframes(_0x1a9860?.cameraKeyframes, (_0x4d4abf, _0x473ce3) => normalizeCameraKeyframe(_0x4d4abf, _0x473ce3, _0x57c004));
  if (_0x3a2923.length === 0) {
    _0x3a2923.push({
      id: createKeyframeId("camera-keyframe", _0x540123),
      time: 0,
      camera: normalizeCamera(_0x57c004),
      easing: "ease-in-out"
    });
  }
  const _0x416403 = (Array.isArray(_0x1a9860?.objectTracks) ? _0x1a9860.objectTracks : []).map(_0x3cddbd => {
    const _0x1dd8ab = String(_0x3cddbd?.objectId || "").trim();
    if (!_0x1dd8ab || _0x48143b && !_0x48143b.has(_0x1dd8ab)) {
      return null;
    }
    return normalizeObjectTrack(_0x3cddbd, _0x1dd8ab, objectTransforms[_0x1dd8ab]);
  }).filter(Boolean);
  const directorMotion = normalizeDirectorMotion(_0x1a9860, _0x48143b);
  const directorClips = normalizeDirectorClips(_0x1a9860?.motionClips, {
    cameraKeyframes: _0x3a2923,
    objectTracks: _0x416403
  });
  const _0x2a372a = Math.max(0, ...directorMotion.actionClips.map(_0x966595 => _0x966595.end), ...directorMotion.cameraConstraintClips.map(_0x580935 => _0x580935.end), ...directorClips.map(_0x40ecd4 => _0x40ecd4.end), ..._0x3a2923.map(_0x40a3aa => _0x40a3aa.time), ..._0x416403.flatMap(_0x171ded => STORYBOARD_3D_OBJECT_ANIMATION_PROPERTIES.flatMap(_0x1fa988 => _0x171ded[_0x1fa988 + "Keyframes"].map(_0x56ec29 => _0x56ec29.time))));
  return {
    duration: clamp(Math.max(MIN_DURATION_SECONDS, finiteNumber(_0x1a9860?.duration, DEFAULT_DURATION_SECONDS), _0x2a372a), MIN_DURATION_SECONDS, MAX_DURATION_SECONDS),
    fps: clamp(Math.round(finiteNumber(_0x1a9860?.fps, DEFAULT_FPS)), MIN_FPS, MAX_FPS),
    loop: _0x1a9860?.loop === true,
    cameraKeyframes: _0x3a2923,
    cameraPath: normalizeDirectorCameraPath(_0x1a9860?.cameraPath, _0x3a2923),
    objectPaths: Object.fromEntries(_0x416403.filter(_0x3e8637 => _0x1a9860?.objectPaths?.[_0x3e8637.objectId]).map(_0x2bd130 => [_0x2bd130.objectId, normalizeDirectorCameraPath(_0x1a9860.objectPaths[_0x2bd130.objectId], _0x2bd130.positionKeyframes)])),
    objectTracks: _0x416403,
    motionClips: directorClips,
    ...directorMotion
  };
}
function upsertAtTime(_0x360c2c, _0x5ec12e, _0x4711aa) {
  const _0x30a81a = 0.5 / Math.max(MIN_FPS, _0x4711aa);
  const _0x374453 = _0x360c2c.find(_0xfe57ee => Math.abs(_0xfe57ee.time - _0x5ec12e.time) <= _0x30a81a);
  const _0x55f0ca = _0x360c2c.filter(_0x5dbd9d => _0x5dbd9d.id !== _0x374453?.id && _0x5dbd9d.id !== _0x5ec12e.id);
  _0x55f0ca.push({
    ..._0x5ec12e,
    id: _0x374453?.id || _0x5ec12e.id
  });
  return _0x55f0ca.sort((_0x2948ed, _0x535d15) => _0x2948ed.time - _0x535d15.time || _0x2948ed.id.localeCompare(_0x535d15.id));
}
export function upsertStoryboard3DCameraKeyframe(_0x5383a4, {
  time = 0,
  camera: _0x11d5ed,
  easing = "ease-in-out"
} = {}, {
  idFactory: _0x304b79
} = {}) {
  const storyboard3DShotAnimation = normalizeStoryboard3DShotAnimation(_0x5383a4, {
    camera: _0x11d5ed,
    idFactory: _0x304b79
  });
  const cameraKeyframe = normalizeCameraKeyframe({
    id: createKeyframeId("camera-keyframe", _0x304b79),
    time: time,
    camera: _0x11d5ed,
    easing: easing
  }, storyboard3DShotAnimation.cameraKeyframes.length, _0x11d5ed);
  storyboard3DShotAnimation.cameraKeyframes = upsertAtTime(storyboard3DShotAnimation.cameraKeyframes, cameraKeyframe, storyboard3DShotAnimation.fps);
  storyboard3DShotAnimation.duration = Math.max(storyboard3DShotAnimation.duration, cameraKeyframe.time);
  return storyboard3DShotAnimation;
}
export function upsertStoryboard3DObjectKeyframe(_0x235018, {
  objectId: _0x545261,
  property: _0x568f16,
  time = 0,
  transform: _0x32e1e1,
  value: _0xb1098d,
  easing = "ease-in-out"
} = {}, {
  idFactory: _0x1e83bf
} = {}) {
  const _0x536f98 = String(_0x545261 || "").trim();
  if (!_0x536f98) {
    throw new Error("An object id is required for an object keyframe");
  }
  if (!STORYBOARD_3D_OBJECT_ANIMATION_PROPERTIES.includes(_0x568f16)) {
    throw new Error("Unsupported object animation property: " + _0x568f16);
  }
  const storyboard3DShotAnimation = normalizeStoryboard3DShotAnimation(_0x235018, {
    idFactory: _0x1e83bf
  });
  let _0x8dd158 = storyboard3DShotAnimation.objectTracks.find(_0x3a4e53 => _0x3a4e53.objectId === _0x536f98);
  if (!_0x8dd158) {
    _0x8dd158 = normalizeObjectTrack({}, _0x536f98, _0x32e1e1);
    storyboard3DShotAnimation.objectTracks.push(_0x8dd158);
  }
  const _0x28be5f = _0x568f16 + "Keyframes";
  const propertyKeyframe = normalizePropertyKeyframe({
    id: createKeyframeId(_0x568f16 + "-keyframe", _0x1e83bf),
    time: time,
    value: _0xb1098d || _0x32e1e1?.[_0x568f16],
    easing: easing
  }, _0x8dd158[_0x28be5f].length, _0x568f16, _0x32e1e1);
  _0x8dd158[_0x28be5f] = upsertAtTime(_0x8dd158[_0x28be5f], propertyKeyframe, storyboard3DShotAnimation.fps);
  storyboard3DShotAnimation.duration = Math.max(storyboard3DShotAnimation.duration, propertyKeyframe.time);
  return storyboard3DShotAnimation;
}
export function removeStoryboard3DAnimationKeyframe(_0x19072d, {
  type: _0x3bad6e,
  objectId: _0x45e364,
  property: _0x1a012c,
  keyframeId: _0x52fb6c
} = {}) {
  const storyboard3DShotAnimation = normalizeStoryboard3DShotAnimation(_0x19072d);
  const _0x3ffc8f = String(_0x52fb6c || "").trim();
  if (!_0x3ffc8f) {
    return storyboard3DShotAnimation;
  }
  if (_0x3bad6e === "camera") {
    if (storyboard3DShotAnimation.cameraKeyframes.length <= 1) {
      return storyboard3DShotAnimation;
    }
    storyboard3DShotAnimation.cameraKeyframes = storyboard3DShotAnimation.cameraKeyframes.filter(_0x43647e => _0x43647e.id !== _0x3ffc8f);
    return storyboard3DShotAnimation;
  }
  const _0x5d0de1 = storyboard3DShotAnimation.objectTracks.find(_0x202449 => _0x202449.objectId === String(_0x45e364 || ""));
  if (!_0x5d0de1 || !STORYBOARD_3D_OBJECT_ANIMATION_PROPERTIES.includes(_0x1a012c)) {
    return storyboard3DShotAnimation;
  }
  const _0x141680 = _0x1a012c + "Keyframes";
  _0x5d0de1[_0x141680] = _0x5d0de1[_0x141680].filter(_0xe3027e => _0xe3027e.id !== _0x3ffc8f);
  return storyboard3DShotAnimation;
}
export function updateStoryboard3DShotAnimationSettings(_0x4fcca5, _0x514b4d = {}) {
  return normalizeStoryboard3DShotAnimation({
    ..._0x4fcca5,
    ..._0x514b4d,
    cameraKeyframes: _0x4fcca5?.cameraKeyframes,
    objectTracks: _0x4fcca5?.objectTracks
  });
}
export function applyStoryboard3DAnimationEasing(_0x2b8263, _0x1520bd = "linear") {
  const _0x35250a = clamp(finiteNumber(_0x2b8263), 0, 1);
  switch (normalizeEasing(_0x1520bd)) {
    case "ease-in":
      return _0x35250a * _0x35250a;
    case "ease-out":
      return 1 - (1 - _0x35250a) * (1 - _0x35250a);
    case "ease-in-out":
      if (_0x35250a < 0.5) {
        return _0x35250a * 2 * _0x35250a;
      } else {
        return 1 - Math.pow(_0x35250a * -2 + 2, 2) / 2;
      }
    default:
      return _0x35250a;
  }
}
function interpolateNumber(_0x2dc3e8, _0x23aabe, _0x21ca39) {
  return _0x2dc3e8 + (_0x23aabe - _0x2dc3e8) * _0x21ca39;
}
function interpolateAngle(_0x57c0f8, _0x17a6fe, _0x354cbd) {
  const _0x3f8fd7 = ((_0x17a6fe - _0x57c0f8 + Math.PI) % (Math.PI * 2) + Math.PI * 2) % (Math.PI * 2) - Math.PI;
  return _0x57c0f8 + _0x3f8fd7 * _0x354cbd;
}
function interpolateVector(_0x47c195, _0x22d9d0, _0x18d7f2, {
  angles = false
} = {}) {
  return _0x47c195.map((_0x2da206, _0x3522a2) => angles ? interpolateAngle(_0x2da206, _0x22d9d0[_0x3522a2], _0x18d7f2) : interpolateNumber(_0x2da206, _0x22d9d0[_0x3522a2], _0x18d7f2));
}
function sampleKeyframes(_0x475784, _0x5a0255, _0x52015f) {
  if (!Array.isArray(_0x475784) || _0x475784.length === 0) {
    return null;
  }
  if (_0x475784.length === 1 || _0x5a0255 <= _0x475784[0].time) {
    return {
      ..._0x475784[0],
      progress: 0
    };
  }
  const _0x435d8c = _0x475784.at(-1);
  if (_0x5a0255 >= _0x435d8c.time) {
    return {
      ..._0x435d8c,
      progress: 0
    };
  }
  let _0x47a841 = _0x475784[0];
  let _0x4eea9f = _0x475784[1];
  for (let _0x593fba = 1; _0x593fba < _0x475784.length; _0x593fba += 1) {
    _0x4eea9f = _0x475784[_0x593fba];
    if (_0x5a0255 <= _0x4eea9f.time) {
      break;
    }
    _0x47a841 = _0x4eea9f;
  }
  const _0x20c091 = Math.max(1e-8, _0x4eea9f.time - _0x47a841.time);
  const _0xaaa8d1 = (_0x5a0255 - _0x47a841.time) / _0x20c091;
  const _0x370cd8 = _0x47a841.easingCurve ? sampleBezierEase(_0xaaa8d1, _0x47a841.easingCurve) : applyStoryboard3DAnimationEasing(_0xaaa8d1, _0x47a841.easing);
  return {
    ..._0x47a841,
    value: _0x52015f(_0x47a841, _0x4eea9f, _0x370cd8),
    fromKeyframeId: _0x47a841.id,
    toKeyframeId: _0x4eea9f.id,
    progress: _0x370cd8
  };
}
function sampleCameraKeyframes(_0x5c5990, _0x169c91) {
  const _0x296bd0 = sampleKeyframes(_0x5c5990, _0x169c91, (_0x458b11, _0x482e62, _0x4be00c) => ({
    position: sampleSpatialCurve(_0x458b11, _0x482e62, _0x4be00c, "camera"),
    target: interpolateVector(_0x458b11.camera.target, _0x482e62.camera.target, _0x4be00c),
    focalLength: interpolateNumber(_0x458b11.camera.focalLength, _0x482e62.camera.focalLength, _0x4be00c),
    roll: interpolateAngle(_0x458b11.camera.roll || 0, _0x482e62.camera.roll || 0, _0x4be00c),
    near: interpolateNumber(_0x458b11.camera.near, _0x482e62.camera.near, _0x4be00c),
    far: interpolateNumber(_0x458b11.camera.far, _0x482e62.camera.far, _0x4be00c),
    aspectRatio: _0x4be00c < 0.5 ? _0x458b11.camera.aspectRatio : _0x482e62.camera.aspectRatio
  }));
  if (!_0x296bd0) {
    return null;
  }
  return _0x296bd0.value || _0x296bd0.camera;
}
export function sampleStoryboard3DShotAnimation(_0x25b6fa, _0x2df080, {
  camera: _0x7d6c47,
  objectTransforms = {},
  objects = []
} = {}) {
  const storyboard3DShotAnimation = normalizeStoryboard3DShotAnimation(_0x25b6fa, {
    camera: _0x7d6c47,
    objectTransforms: objectTransforms
  });
  let _0x3ed174 = finiteNumber(_0x2df080);
  if (storyboard3DShotAnimation.loop && storyboard3DShotAnimation.duration > 0) {
    _0x3ed174 = (_0x3ed174 % storyboard3DShotAnimation.duration + storyboard3DShotAnimation.duration) % storyboard3DShotAnimation.duration;
  } else {
    _0x3ed174 = clamp(_0x3ed174, 0, storyboard3DShotAnimation.duration);
  }
  const _0x3cbb3e = {};
  storyboard3DShotAnimation.objectTracks.forEach(_0x35d2df => {
    const transform = normalizeTransform(objectTransforms[_0x35d2df.objectId]);
    const _0x8a5e85 = {
      ...transform
    };
    let _0x46d70a = false;
    STORYBOARD_3D_OBJECT_ANIMATION_PROPERTIES.forEach(_0x9e3341 => {
      const directorClipSample = resolveDirectorClipSample(storyboard3DShotAnimation.motionClips, _0x35d2df[_0x9e3341 + "Keyframes"], _0x3ed174);
      const _0x4dd818 = sampleKeyframes(directorClipSample.keys, directorClipSample.time, (_0x40e897, _0x336fcc, _0x10bde1) => _0x9e3341 === "position" ? sampleSpatialCurve(_0x40e897, _0x336fcc, _0x10bde1) : interpolateVector(_0x40e897.value, _0x336fcc.value, _0x10bde1, {
        angles: _0x9e3341 === "rotation"
      }));
      if (_0x4dd818) {
        _0x8a5e85[_0x9e3341] = _0x4dd818.value;
        _0x46d70a = true;
      }
    });
    if (_0x46d70a) {
      _0x3cbb3e[_0x35d2df.objectId] = _0x8a5e85;
    }
  });
  const directorClipSample = resolveDirectorClipSample(storyboard3DShotAnimation.motionClips, storyboard3DShotAnimation.cameraKeyframes, _0x3ed174);
  return {
    time: _0x3ed174,
    camera: applyDirectorCameraConstraint(sampleCameraKeyframes(directorClipSample.keys, directorClipSample.time) || normalizeCamera(_0x7d6c47), directorConstraintAt(storyboard3DShotAnimation, _0x3ed174), _0x3cbb3e, objectTransforms),
    objectTransforms: _0x3cbb3e,
    characterActions: sampleDirectorActions(storyboard3DShotAnimation.actionClips, _0x3ed174, objects)
  };
}
export function getStoryboard3DObjectAnimationTrack(_0x5d40ea, _0xa549ff) {
  return normalizeStoryboard3DShotAnimation(_0x5d40ea).objectTracks.find(_0x5e02c6 => _0x5e02c6.objectId === String(_0xa549ff || "")) || null;
}
export function remapStoryboard3DAnimationObjectIds(_0x1e74be, _0x2f6217) {
  const storyboard3DShotAnimation = normalizeStoryboard3DShotAnimation(_0x1e74be);
  const _0x2c5bbc = _0x469b83 => _0x2f6217.get(_0x469b83) || "";
  return normalizeStoryboard3DShotAnimation({
    ...storyboard3DShotAnimation,
    objectTracks: storyboard3DShotAnimation.objectTracks.map(_0x4c2317 => ({
      ..._0x4c2317,
      objectId: _0x2c5bbc(_0x4c2317.objectId)
    })),
    actionClips: storyboard3DShotAnimation.actionClips.map(_0x1065d7 => ({
      ..._0x1065d7,
      objectId: _0x2c5bbc(_0x1065d7.objectId)
    })),
    objectPaths: Object.fromEntries(Object.entries(storyboard3DShotAnimation.objectPaths || {}).map(([_0x5a6433, _0x5cbcc7]) => [_0x2c5bbc(_0x5a6433), _0x5cbcc7])),
    cameraConstraintClips: storyboard3DShotAnimation.cameraConstraintClips.map(_0x43d3e2 => ({
      ..._0x43d3e2,
      followObjectId: _0x2c5bbc(_0x43d3e2.followObjectId),
      lookAtObjectId: _0x2c5bbc(_0x43d3e2.lookAtObjectId)
    })),
    cameraConstraint: {
      ...storyboard3DShotAnimation.cameraConstraint,
      followObjectId: _0x2c5bbc(storyboard3DShotAnimation.cameraConstraint.followObjectId),
      lookAtObjectId: _0x2c5bbc(storyboard3DShotAnimation.cameraConstraint.lookAtObjectId)
    }
  });
}
