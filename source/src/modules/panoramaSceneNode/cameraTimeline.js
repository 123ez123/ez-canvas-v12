const DEFAULT_DURATION_SECONDS = 6;
const DEFAULT_FPS = 24;
const MIN_DURATION_SECONDS = 0.1;
const MAX_DURATION_SECONDS = 3600;
const MIN_FOV = 10;
const MAX_FOV = 120;
const EASING_VALUES = new Set(["linear", "ease-in", "ease-out", "ease-in-out"]);
function finiteNumber(_0x325b2f, _0x33842d = 0) {
  const _0x26fdea = Number(_0x325b2f);
  if (Number.isFinite(_0x26fdea)) {
    return _0x26fdea;
  } else {
    return _0x33842d;
  }
}
function clamp(_0x38cf5a, _0x681123, _0x55c5e4) {
  return Math.max(_0x681123, Math.min(_0x55c5e4, _0x38cf5a));
}
function normalizeVector3(_0x2e299b, _0x2189a8) {
  return {
    x: finiteNumber(_0x2e299b?.x, _0x2189a8.x),
    y: finiteNumber(_0x2e299b?.y, _0x2189a8.y),
    z: finiteNumber(_0x2e299b?.z, _0x2189a8.z)
  };
}
function normalizeEasing(_0x473cc0) {
  const _0x5b79dd = String(_0x473cc0 || "linear").trim().toLowerCase();
  if (EASING_VALUES.has(_0x5b79dd)) {
    return _0x5b79dd;
  } else {
    return "linear";
  }
}
function normalizeKeyframe(_0x123553, _0x2e9421 = 0) {
  const vector3 = normalizeVector3(_0x123553?.position, {
    x: 0,
    y: 1.6,
    z: 6
  });
  const _0x1dae29 = {
    x: vector3.x,
    y: vector3.y,
    z: vector3.z - 4
  };
  return {
    id: String(_0x123553?.id || "camera-keyframe-" + (_0x2e9421 + 1)).trim() || "camera-keyframe-" + (_0x2e9421 + 1),
    time: Math.max(0, finiteNumber(_0x123553?.time, _0x2e9421)),
    position: vector3,
    target: normalizeVector3(_0x123553?.target, _0x1dae29),
    fov: clamp(finiteNumber(_0x123553?.fov, 55), MIN_FOV, MAX_FOV),
    easing: normalizeEasing(_0x123553?.easing)
  };
}
function uniqueSortedKeyframes(_0x4c01ea = []) {
  const map = new Map();
  _0x4c01ea.forEach((_0x51cc32, _0x3c9576) => {
    const keyframe = normalizeKeyframe(_0x51cc32, _0x3c9576);
    map.set(keyframe.id, keyframe);
  });
  return [...map.values()].sort((_0x2e8ccd, _0x44d1a1) => {
    if (_0x2e8ccd.time !== _0x44d1a1.time) {
      return _0x2e8ccd.time - _0x44d1a1.time;
    }
    return _0x2e8ccd.id.localeCompare(_0x44d1a1.id);
  });
}
export function createDefaultCameraTimeline() {
  return {
    duration: DEFAULT_DURATION_SECONDS,
    fps: DEFAULT_FPS,
    loop: false,
    currentTime: 0,
    isPlaying: false,
    keyframes: []
  };
}
export function normalizeCameraTimeline(_0x3a5dde = {}) {
  const defaultCameraTimeline = createDefaultCameraTimeline();
  const _0xc08b4b = uniqueSortedKeyframes(Array.isArray(_0x3a5dde?.keyframes) ? _0x3a5dde.keyframes : []);
  const time = _0xc08b4b.at(-1)?.time || 0;
  const _0x1055fb = clamp(Math.max(MIN_DURATION_SECONDS, finiteNumber(_0x3a5dde?.duration, defaultCameraTimeline.duration), time), MIN_DURATION_SECONDS, MAX_DURATION_SECONDS);
  return {
    duration: _0x1055fb,
    fps: clamp(Math.round(finiteNumber(_0x3a5dde?.fps, defaultCameraTimeline.fps)), 1, 120),
    loop: _0x3a5dde?.loop === true,
    currentTime: clamp(finiteNumber(_0x3a5dde?.currentTime, 0), 0, _0x1055fb),
    isPlaying: _0x3a5dde?.isPlaying === true,
    keyframes: _0xc08b4b.map(_0x361a2c => ({
      ..._0x361a2c,
      time: clamp(_0x361a2c.time, 0, _0x1055fb)
    }))
  };
}
export function upsertCameraKeyframe(_0x8e00d8, _0x318736) {
  const cameraTimeline = normalizeCameraTimeline(_0x8e00d8);
  const keyframe = normalizeKeyframe(_0x318736, cameraTimeline.keyframes.length);
  const _0x5c380c = cameraTimeline.keyframes.filter(_0x200c32 => _0x200c32.id !== keyframe.id);
  _0x5c380c.push(keyframe);
  return normalizeCameraTimeline({
    ...cameraTimeline,
    duration: Math.max(cameraTimeline.duration, keyframe.time),
    currentTime: keyframe.time,
    keyframes: _0x5c380c
  });
}
export function removeCameraKeyframe(_0x43c91f, _0x5386ae) {
  const cameraTimeline = normalizeCameraTimeline(_0x43c91f);
  const _0x34c1d2 = String(_0x5386ae || "").trim();
  return normalizeCameraTimeline({
    ...cameraTimeline,
    keyframes: cameraTimeline.keyframes.filter(_0x4ff2d7 => _0x4ff2d7.id !== _0x34c1d2)
  });
}
export function updateCameraTimelineSettings(_0x4050c8, _0x5e2d08 = {}) {
  const cameraTimeline = normalizeCameraTimeline(_0x4050c8);
  return normalizeCameraTimeline({
    ...cameraTimeline,
    ..._0x5e2d08,
    keyframes: cameraTimeline.keyframes
  });
}
export function cameraTimelineFrameToTime(_0x565a65, _0x469bbe = DEFAULT_FPS) {
  const _0x315ca2 = clamp(Math.round(finiteNumber(_0x469bbe, DEFAULT_FPS)), 1, 120);
  return Math.max(0, finiteNumber(_0x565a65, 0)) / _0x315ca2;
}
export function cameraTimelineTimeToFrame(_0x466bd8, _0x3fc2b9 = DEFAULT_FPS) {
  const _0x324253 = clamp(Math.round(finiteNumber(_0x3fc2b9, DEFAULT_FPS)), 1, 120);
  return Math.max(0, Math.round(finiteNumber(_0x466bd8, 0) * _0x324253));
}
export function applyCameraTimelineEasing(_0x646e2d, _0x5a0dbc = "linear") {
  const _0x5a4e9f = clamp(finiteNumber(_0x646e2d, 0), 0, 1);
  switch (normalizeEasing(_0x5a0dbc)) {
    case "ease-in":
      return _0x5a4e9f * _0x5a4e9f;
    case "ease-out":
      return 1 - (1 - _0x5a4e9f) * (1 - _0x5a4e9f);
    case "ease-in-out":
      if (_0x5a4e9f < 0.5) {
        return _0x5a4e9f * 2 * _0x5a4e9f;
      } else {
        return 1 - Math.pow(_0x5a4e9f * -2 + 2, 2) / 2;
      }
    default:
      return _0x5a4e9f;
  }
}
function interpolateNumber(_0x33771c, _0x43ae83, _0x2f9a70) {
  return _0x33771c + (_0x43ae83 - _0x33771c) * _0x2f9a70;
}
function interpolateVector3(_0x58e392, _0x35ad44, _0x2de7bf) {
  return {
    x: interpolateNumber(_0x58e392.x, _0x35ad44.x, _0x2de7bf),
    y: interpolateNumber(_0x58e392.y, _0x35ad44.y, _0x2de7bf),
    z: interpolateNumber(_0x58e392.z, _0x35ad44.z, _0x2de7bf)
  };
}
function cloneSample(_0x9a34e8, _0x5ed8bf) {
  return {
    time: _0x5ed8bf,
    position: {
      ..._0x9a34e8.position
    },
    target: {
      ..._0x9a34e8.target
    },
    fov: _0x9a34e8.fov,
    fromKeyframeId: _0x9a34e8.id,
    toKeyframeId: _0x9a34e8.id,
    progress: 0
  };
}
export function sampleCameraTimeline(_0x551f9e, _0x12cab7) {
  const cameraTimeline = normalizeCameraTimeline(_0x551f9e);
  const keyframes = cameraTimeline.keyframes;
  if (keyframes.length === 0) {
    return null;
  }
  let _0x33c7b3 = finiteNumber(_0x12cab7, cameraTimeline.currentTime);
  if (cameraTimeline.loop && cameraTimeline.duration > 0) {
    _0x33c7b3 = (_0x33c7b3 % cameraTimeline.duration + cameraTimeline.duration) % cameraTimeline.duration;
  } else {
    _0x33c7b3 = clamp(_0x33c7b3, 0, cameraTimeline.duration);
  }
  if (keyframes.length === 1 || _0x33c7b3 <= keyframes[0].time) {
    return cloneSample(keyframes[0], _0x33c7b3);
  }
  const _0x3662a7 = keyframes.at(-1);
  if (_0x33c7b3 >= _0x3662a7.time) {
    return cloneSample(_0x3662a7, _0x33c7b3);
  }
  let _0x2dffa7 = keyframes[0];
  let _0xdc1d8e = keyframes[1];
  for (let _0x3f3f8a = 1; _0x3f3f8a < keyframes.length; _0x3f3f8a += 1) {
    _0xdc1d8e = keyframes[_0x3f3f8a];
    if (_0x33c7b3 <= _0xdc1d8e.time) {
      break;
    }
    _0x2dffa7 = _0xdc1d8e;
  }
  const _0x2b2e04 = Math.max(1e-8, _0xdc1d8e.time - _0x2dffa7.time);
  const _0x3f121e = clamp((_0x33c7b3 - _0x2dffa7.time) / _0x2b2e04, 0, 1);
  const cameraTimelineEasing = applyCameraTimelineEasing(_0x3f121e, _0x2dffa7.easing);
  return {
    time: _0x33c7b3,
    position: interpolateVector3(_0x2dffa7.position, _0xdc1d8e.position, cameraTimelineEasing),
    target: interpolateVector3(_0x2dffa7.target, _0xdc1d8e.target, cameraTimelineEasing),
    fov: interpolateNumber(_0x2dffa7.fov, _0xdc1d8e.fov, cameraTimelineEasing),
    fromKeyframeId: _0x2dffa7.id,
    toKeyframeId: _0xdc1d8e.id,
    progress: cameraTimelineEasing
  };
}
export const CAMERA_TIMELINE_EASINGS = Object.freeze([...EASING_VALUES]);
