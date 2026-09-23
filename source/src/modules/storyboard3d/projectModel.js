import { createStoryboard3DShotAnimation, normalizeStoryboard3DShotAnimation, upsertStoryboard3DCameraKeyframe } from "./shotAnimation.js";
import { DIRECTOR_CHARACTER_COLORS, normalizeDirectorPoseLibrary } from "./directorCharacterAuthoring.js";
import { normalizeDirectorSceneSettings } from "./directorSceneSettings.js";
import { normalizeDirectorRecycleBin } from "./directorRecovery.js";
import { normalizeDirectorGeneratedLayers, normalizeDirectorGenerationJobs } from "./directorGeneratedLayers.js";
export const STORYBOARD_3D_PROJECT_VERSION = 2;
export const STORYBOARD_3D_SHOT_SIZES = Object.freeze(["EST", "ELS", "LS", "MLS", "MED", "MCU", "CU", "ECU"]);
export const STORYBOARD_3D_SHOT_ANGLES = Object.freeze(["eye", "high", "low", "top", "overShoulder", "profile", "rear"]);
const SCENE_ENVIRONMENT_TYPES = new Set(["empty", "outdoor", "indoor", "studio"]);
const SCENE_OBJECT_TYPES = new Set(["prop", "character", "light", "camera", "group"]);
const LIGHT_TYPES = new Set(["ambient", "directional", "point", "spot"]);
const SHOT_SIZE_SET = new Set(STORYBOARD_3D_SHOT_SIZES);
const SHOT_ANGLE_SET = new Set(STORYBOARD_3D_SHOT_ANGLES);
function toFiniteNumber(_0x41ff3e, _0x193db4) {
  const _0x178f52 = Number(_0x41ff3e);
  if (Number.isFinite(_0x178f52)) {
    return _0x178f52;
  } else {
    return _0x193db4;
  }
}
function toPositiveNumber(_0x370bd3, _0x156e1f, _0x3e5ab9 = 0.0001) {
  return Math.max(_0x3e5ab9, toFiniteNumber(_0x370bd3, _0x156e1f));
}
function normalizeString(_0xa4afe7, _0x3feb1d = "") {
  const _0xfa7c9 = String(_0xa4afe7 ?? "").trim();
  return _0xfa7c9 || _0x3feb1d;
}
function normalizeOptionalString(_0x34e6e7) {
  const _0x5b5d0a = String(_0x34e6e7 ?? "").trim();
  return _0x5b5d0a || undefined;
}
function normalizeVector3(_0xf763a4, _0xc64388) {
  const _0x586532 = Array.isArray(_0xf763a4) ? _0xf763a4 : [];
  return [toFiniteNumber(_0x586532[0], _0xc64388[0]), toFiniteNumber(_0x586532[1], _0xc64388[1]), toFiniteNumber(_0x586532[2], _0xc64388[2])];
}
function normalizeVector2(_0xc98b, _0x476a6c) {
  const _0x28362d = Array.isArray(_0xc98b) ? _0xc98b : [];
  return [toFiniteNumber(_0x28362d[0], _0x476a6c[0]), toFiniteNumber(_0x28362d[1], _0x476a6c[1])];
}
function normalizeVector2List(_0x4881ba) {
  return (Array.isArray(_0x4881ba) ? _0x4881ba : []).slice(0, 24).filter(_0x482c8e => Array.isArray(_0x482c8e)).map(_0xa8b493 => normalizeVector2(_0xa8b493, [0, 0]));
}
function createDefaultId(_0x59e092 = "item") {
  const _0x3a11f2 = globalThis.crypto?.randomUUID?.();
  if (_0x3a11f2) {
    return _0x59e092 + "_" + _0x3a11f2;
  }
  return _0x59e092 + "_" + Date.now() + "_" + Math.random().toString(36).slice(2, 10);
}
function resolveIdFactory(_0x14e3da) {
  if (typeof _0x14e3da === "function") {
    return _0x14e3da;
  } else {
    return createDefaultId;
  }
}
function normalizeTimestamp(_0x3082c4, _0x26c32b) {
  return Math.max(0, toFiniteNumber(_0x3082c4, _0x26c32b));
}
export function cloneStoryboard3DProject(_0x17b205) {
  if (typeof structuredClone === "function") {
    return structuredClone(_0x17b205);
  }
  return JSON.parse(JSON.stringify(_0x17b205));
}
export function createDefaultStoryboard3DTransform() {
  return {
    position: [0, 0, 0],
    rotation: [0, 0, 0],
    scale: [1, 1, 1]
  };
}
export function createDefaultStoryboard3DCameraState() {
  return {
    position: [5, 4, 7],
    target: [0, 1.2, 0],
    focalLength: 35,
    near: 0.1,
    far: 1000,
    aspectRatio: "16:9"
  };
}
function cameraRotationFromState(_0x338e74) {
  const vector3 = normalizeVector3(_0x338e74?.position, [5, 4, 7]);
  const vector32 = normalizeVector3(_0x338e74?.target, [0, 1.2, 0]);
  const _0x5664a3 = vector32.map((_0x22e7d2, _0x454d2a) => _0x22e7d2 - vector3[_0x454d2a]);
  const _0x38cc29 = Math.max(0.0001, Math.hypot(..._0x5664a3));
  return [Math.asin(Math.max(-1, Math.min(1, _0x5664a3[1] / _0x38cc29))), Math.atan2(-_0x5664a3[0], -_0x5664a3[2]), toFiniteNumber(_0x338e74?.roll, 0)];
}
function cameraTargetFromRotation(_0x102c6f, _0x36c3b7, _0x456a02) {
  const vector3 = normalizeVector3(_0x102c6f, [5, 4, 7]);
  const vector32 = normalizeVector3(_0x36c3b7, [0, 0, 0]);
  const _0x4dee5f = Math.max(0.25, toFiniteNumber(_0x456a02, 5));
  const _0xee94bb = Math.cos(vector32[0]);
  return [vector3[0] - Math.sin(vector32[1]) * _0xee94bb * _0x4dee5f, vector3[1] + Math.sin(vector32[0]) * _0x4dee5f, vector3[2] - Math.cos(vector32[1]) * _0xee94bb * _0x4dee5f];
}
function boundCameraName(_0x40695c) {
  return normalizeString(_0x40695c?.name, "Shot") + " 摄像机";
}
export function createStoryboard3DCameraObject({
  id: _0x31ec74,
  name: _0x1ff691,
  camera: _0x15ad0e,
  visible = true,
  locked = false,
  idFactory: _0x4871f7
} = {}) {
  const idFactory = resolveIdFactory(_0x4871f7);
  const cameraState = normalizeCameraState(_0x15ad0e);
  return {
    id: normalizeString(_0x31ec74, idFactory("camera")),
    type: "camera",
    name: normalizeString(_0x1ff691, "摄像机"),
    visible: visible !== false,
    locked: locked === true,
    transform: {
      position: [...cameraState.position],
      rotation: cameraRotationFromState(cameraState),
      scale: [1, 1, 1]
    },
    target: [...cameraState.target],
    focalLength: cameraState.focalLength,
    near: cameraState.near,
    far: cameraState.far,
    aspectRatio: cameraState.aspectRatio,
    ...(cameraState.fov != null ? {
      fov: cameraState.fov
    } : {})
  };
}
export function getStoryboard3DCameraStateFromObject(_0x29d942, _0x1ce606) {
  const cameraState = normalizeCameraState(_0x1ce606);
  const cameraState2 = normalizeCameraState({
    ...cameraState,
    position: _0x29d942?.transform?.position ?? cameraState.position,
    target: _0x29d942?.target ?? cameraState.target,
    focalLength: _0x29d942?.focalLength ?? cameraState.focalLength,
    near: _0x29d942?.near ?? cameraState.near,
    far: _0x29d942?.far ?? cameraState.far,
    aspectRatio: _0x29d942?.aspectRatio ?? cameraState.aspectRatio,
    fov: _0x29d942?.fov ?? cameraState.fov,
    roll: _0x29d942?.transform?.rotation?.[2] ?? cameraState.roll
  });
  if (_0x1ce606?.roll == null && Math.abs(cameraState2.roll || 0) < 0.000001) {
    delete cameraState2.roll;
  }
  return cameraState2;
}
export function syncStoryboard3DCameraObjectFromShot(_0x540504, _0x4a0c2b) {
  const _0x514a04 = _0x540504?.objects?.findIndex?.(_0x16a2ce => _0x16a2ce.id === _0x4a0c2b?.cameraId && _0x16a2ce.type === "camera") ?? -1;
  if (_0x514a04 < 0 || !_0x4a0c2b?.camera) {
    return null;
  }
  const _0x23c99a = _0x540504.objects[_0x514a04];
  const cameraState = normalizeCameraState(_0x4a0c2b.camera);
  const _0x441c5d = {
    ..._0x23c99a,
    name: boundCameraName(_0x4a0c2b),
    transform: {
      position: [...cameraState.position],
      rotation: cameraRotationFromState(cameraState),
      scale: [...(_0x23c99a.transform?.scale || [1, 1, 1])]
    },
    target: [...cameraState.target],
    focalLength: cameraState.focalLength,
    near: cameraState.near,
    far: cameraState.far,
    aspectRatio: cameraState.aspectRatio
  };
  if (cameraState.fov != null) {
    _0x441c5d.fov = cameraState.fov;
  } else {
    delete _0x441c5d.fov;
  }
  _0x540504.objects[_0x514a04] = _0x441c5d;
  return _0x441c5d;
}
export function syncStoryboard3DShotFromCameraObject(_0x142a5e, _0x5e0d8e, {
  previousTransform: _0x17b591
} = {}) {
  const _0x3f4857 = _0x142a5e?.objects?.find?.(_0x533d4d => _0x533d4d.id === _0x5e0d8e && _0x533d4d.type === "camera");
  const _0x299f09 = _0x142a5e?.shots?.find?.(_0x377460 => _0x377460.cameraId === _0x5e0d8e);
  if (!_0x3f4857 || !_0x299f09) {
    return null;
  }
  if (_0x17b591) {
    const vector3 = normalizeVector3(_0x17b591.position, _0x3f4857.transform.position);
    const vector32 = normalizeVector3(_0x3f4857.transform.position, vector3);
    const vector33 = normalizeVector3(_0x17b591.rotation, _0x3f4857.transform.rotation);
    const vector34 = normalizeVector3(_0x3f4857.transform.rotation, vector33);
    const _0x4b9e3d = vector34.some((_0x167142, _0x26f1a0) => Math.abs(_0x167142 - vector33[_0x26f1a0]) > 0.000001);
    const _0x13aca8 = Math.max(0.25, Math.hypot(...normalizeVector3(_0x3f4857.target, _0x299f09.camera.target).map((_0x1cd9c1, _0x217970) => _0x1cd9c1 - vector3[_0x217970])));
    _0x3f4857.target = _0x4b9e3d ? cameraTargetFromRotation(vector32, vector34, _0x13aca8) : normalizeVector3(_0x3f4857.target, _0x299f09.camera.target).map((_0x507d53, _0x542c2d) => _0x507d53 + vector32[_0x542c2d] - vector3[_0x542c2d]);
  }
  const storyboard3DCameraStateFromObject = getStoryboard3DCameraStateFromObject(_0x3f4857, _0x299f09.camera);
  _0x299f09.camera = storyboard3DCameraStateFromObject;
  _0x299f09.animation = upsertStoryboard3DCameraKeyframe(_0x299f09.animation, {
    time: 0,
    camera: storyboard3DCameraStateFromObject
  });
  return _0x299f09;
}
export function createDefaultStoryboard3DEnvironment(_0x5c8f2a = "empty") {
  return {
    type: SCENE_ENVIRONMENT_TYPES.has(_0x5c8f2a) ? _0x5c8f2a : "empty",
    showGrid: true,
    showOutline: true,
    enableShadows: true,
    groundSize: 100
  };
}
export function createStoryboard3DShot({
  id: _0x28d9c0,
  sceneId: _0x39ba6a,
  name = "Shot 1",
  description = "",
  camera: _0x52164e,
  cameraId: _0x5e8573,
  order = 0,
  now = Date.now(),
  idFactory: _0x29fd28
} = {}) {
  const idFactory = resolveIdFactory(_0x29fd28);
  const cameraState = normalizeCameraState(_0x52164e);
  const _0x26d019 = {
    id: normalizeString(_0x28d9c0, idFactory("shot")),
    sceneId: normalizeString(_0x39ba6a, "scene"),
    name: normalizeString(name, "Shot 1"),
    description: String(description || ""),
    camera: cameraState,
    animation: createStoryboard3DShotAnimation({
      camera: cameraState,
      idFactory: idFactory
    }),
    shotSize: "MED",
    shotAngle: "eye",
    order: Math.max(0, Math.round(toFiniteNumber(order, 0))),
    createdAt: now,
    updatedAt: now
  };
  const optionalString = normalizeOptionalString(_0x5e8573);
  if (optionalString) {
    _0x26d019.cameraId = optionalString;
  }
  return _0x26d019;
}
export function createStoryboard3DScene({
  id: _0xe8c880,
  name = "Scene 1",
  environmentType = "empty",
  shotName = "Shot 1",
  now = Date.now(),
  idFactory: _0x579ead
} = {}) {
  const idFactory = resolveIdFactory(_0x579ead);
  const string = normalizeString(_0xe8c880, idFactory("scene"));
  const defaultStoryboard3DCameraState = createDefaultStoryboard3DCameraState();
  const storyboard3DCameraObject = createStoryboard3DCameraObject({
    name: shotName + " 摄像机",
    camera: defaultStoryboard3DCameraState,
    idFactory: idFactory
  });
  const storyboard3DShot = createStoryboard3DShot({
    sceneId: string,
    name: shotName,
    camera: defaultStoryboard3DCameraState,
    cameraId: storyboard3DCameraObject.id,
    now: now,
    idFactory: idFactory
  });
  return {
    id: string,
    name: normalizeString(name, "Scene 1"),
    environment: createDefaultStoryboard3DEnvironment(environmentType),
    objects: [storyboard3DCameraObject],
    shots: [storyboard3DShot],
    activeShotId: storyboard3DShot.id
  };
}
export function createStoryboard3DProject({
  id: _0x37e7ee,
  name = "3D Storyboard",
  sceneName = "Scene 1",
  shotName = "Shot 1",
  environmentType = "empty",
  now = Date.now(),
  idFactory: _0x5a4a99
} = {}) {
  const idFactory = resolveIdFactory(_0x5a4a99);
  const storyboard3DScene = createStoryboard3DScene({
    name: sceneName,
    shotName: shotName,
    environmentType: environmentType,
    now: now,
    idFactory: idFactory
  });
  return {
    id: normalizeString(_0x37e7ee, idFactory("project")),
    name: normalizeString(name, "3D Storyboard"),
    version: STORYBOARD_3D_PROJECT_VERSION,
    scenes: [storyboard3DScene],
    activeSceneId: storyboard3DScene.id,
    createdAt: now,
    updatedAt: now
  };
}
function normalizeTransform(_0x4c6b36) {
  return {
    position: normalizeVector3(_0x4c6b36?.position, [0, 0, 0]),
    rotation: normalizeVector3(_0x4c6b36?.rotation, [0, 0, 0]),
    scale: normalizeVector3(_0x4c6b36?.scale, [1, 1, 1]).map(_0x39fd12 => Math.max(0.001, _0x39fd12))
  };
}
function normalizeSceneObject(_0x22712d, {
  idFactory: _0x155547
} = {}) {
  if (!_0x22712d || !SCENE_OBJECT_TYPES.has(_0x22712d.type)) {
    return null;
  }
  const idFactory = resolveIdFactory(_0x155547);
  const _0x3d6f99 = {
    id: normalizeString(_0x22712d.id, idFactory(_0x22712d.type)),
    name: normalizeString(_0x22712d.name, _0x22712d.type),
    visible: _0x22712d.visible !== false,
    locked: _0x22712d.locked === true,
    transform: normalizeTransform(_0x22712d.transform)
  };
  const optionalString = normalizeOptionalString(_0x22712d.parentId);
  if (optionalString) {
    _0x3d6f99.parentId = optionalString;
  }
  if (_0x22712d.type === "prop") {
    return {
      ..._0x3d6f99,
      type: "prop",
      assetId: normalizeString(_0x22712d.assetId, "missing-asset"),
      ...(normalizeOptionalString(_0x22712d.tint) ? {
        tint: normalizeOptionalString(_0x22712d.tint)
      } : {}),
      castShadow: _0x22712d.castShadow !== false,
      receiveShadow: _0x22712d.receiveShadow !== false
    };
  }
  if (_0x22712d.type === "character") {
    const _0x4a8c5b = Array.isArray(_0x22712d.attachmentIds) ? _0x22712d.attachmentIds.map(_0x493205 => normalizeString(_0x493205)).filter(Boolean) : [];
    return {
      ..._0x3d6f99,
      type: "character",
      colorKey: DIRECTOR_CHARACTER_COLORS.includes(_0x22712d.colorKey) ? _0x22712d.colorKey : "blue",
      ...(Number.isFinite(_0x22712d.heightCm) ? {
        heightCm: Math.max(55, Math.min(230, _0x22712d.heightCm))
      } : {}),
      bodyPresetId: normalizeString(_0x22712d.bodyPresetId, "default"),
      characterStyle: _0x22712d.characterStyle === "anatomical" ? "anatomical" : "articulated",
      ...(normalizeOptionalString(_0x22712d.actionId) ? {
        actionId: normalizeOptionalString(_0x22712d.actionId)
      } : {}),
      ...(Number.isFinite(Number(_0x22712d.actionTime)) ? {
        actionTime: Math.max(0, Number(_0x22712d.actionTime))
      } : {}),
      actionPlaying: _0x22712d.actionPlaying === true,
      ...(normalizeOptionalString(_0x22712d.leftHandPoseId) ? {
        leftHandPoseId: normalizeOptionalString(_0x22712d.leftHandPoseId)
      } : {}),
      ...(normalizeOptionalString(_0x22712d.rightHandPoseId) ? {
        rightHandPoseId: normalizeOptionalString(_0x22712d.rightHandPoseId)
      } : {}),
      ...(normalizeOptionalString(_0x22712d.hairId) ? {
        hairId: normalizeOptionalString(_0x22712d.hairId)
      } : {}),
      ...(_0x4a8c5b.length > 0 ? {
        attachmentIds: _0x4a8c5b
      } : {}),
      ...(_0x22712d.boneOverrides && typeof _0x22712d.boneOverrides === "object" ? {
        boneOverrides: cloneStoryboard3DProject(_0x22712d.boneOverrides)
      } : {})
    };
  }
  if (_0x22712d.type === "light") {
    return {
      ..._0x3d6f99,
      type: "light",
      lightType: LIGHT_TYPES.has(_0x22712d.lightType) ? _0x22712d.lightType : "directional",
      color: normalizeString(_0x22712d.color, "#ffffff"),
      intensity: Math.max(0, toFiniteNumber(_0x22712d.intensity, 1)),
      ...(Number.isFinite(Number(_0x22712d.distance)) ? {
        distance: Math.max(0, Number(_0x22712d.distance))
      } : {}),
      ...(Number.isFinite(Number(_0x22712d.decay)) ? {
        decay: Math.max(0, Number(_0x22712d.decay))
      } : {}),
      ...(Number.isFinite(Number(_0x22712d.angle)) ? {
        angle: Math.max(0, Number(_0x22712d.angle))
      } : {}),
      castShadow: _0x22712d.castShadow === true
    };
  }
  if (_0x22712d.type === "camera") {
    return {
      ..._0x3d6f99,
      type: "camera",
      focalLength: toPositiveNumber(_0x22712d.focalLength, 35, 1),
      near: toPositiveNumber(_0x22712d.near, 0.1, 0.001),
      far: toPositiveNumber(_0x22712d.far, 1000, 1),
      target: normalizeVector3(_0x22712d.target, [0, 1.2, 0]),
      aspectRatio: normalizeString(_0x22712d.aspectRatio, "16:9"),
      ...(_0x22712d.fov != null && Number.isFinite(Number(_0x22712d.fov)) ? {
        fov: Math.max(1, Math.min(179, Number(_0x22712d.fov)))
      } : {})
    };
  }
  return {
    ..._0x3d6f99,
    type: "group"
  };
}
function normalizeCameraState(_0x1ca8f3) {
  const _0x1897a4 = {
    position: normalizeVector3(_0x1ca8f3?.position, [5, 4, 7]),
    target: normalizeVector3(_0x1ca8f3?.target, [0, 1.2, 0]),
    focalLength: toPositiveNumber(_0x1ca8f3?.focalLength, 35, 1),
    near: toPositiveNumber(_0x1ca8f3?.near, 0.1, 0.001),
    far: toPositiveNumber(_0x1ca8f3?.far, 1000, 1),
    aspectRatio: normalizeString(_0x1ca8f3?.aspectRatio, "16:9")
  };
  if (_0x1ca8f3?.fov != null && Number.isFinite(Number(_0x1ca8f3.fov))) {
    _0x1897a4.fov = Math.max(1, Math.min(179, Number(_0x1ca8f3.fov)));
  }
  if (_0x1ca8f3?.roll != null && Number.isFinite(Number(_0x1ca8f3.roll))) {
    _0x1897a4.roll = Math.max(-Math.PI, Math.min(Math.PI, Number(_0x1ca8f3.roll)));
  }
  return _0x1897a4;
}
function normalizeShot(_0x96d5f7, _0x19812c, _0x305711, {
  now: _0x25c03b,
  idFactory: _0x5e11a0,
  objectIds: _0x2ca1da,
  objectTransforms: _0x5c5829
} = {}) {
  const idFactory = resolveIdFactory(_0x5e11a0);
  const timestamp = normalizeTimestamp(_0x96d5f7?.createdAt, _0x25c03b);
  const cameraState = normalizeCameraState(_0x96d5f7?.camera);
  const storyboard3DShotAnimation = normalizeStoryboard3DShotAnimation(_0x96d5f7?.animation, {
    camera: cameraState,
    objectIds: _0x2ca1da,
    objectTransforms: _0x5c5829,
    idFactory: idFactory
  });
  const cameraState2 = normalizeCameraState(storyboard3DShotAnimation.cameraKeyframes[0]?.camera || cameraState);
  const _0x2e63d8 = {
    id: normalizeString(_0x96d5f7?.id, idFactory("shot")),
    sceneId: _0x19812c,
    name: normalizeString(_0x96d5f7?.name, "Shot " + (_0x305711 + 1)),
    description: String(_0x96d5f7?.description || ""),
    camera: cameraState2,
    animation: storyboard3DShotAnimation,
    shotSize: SHOT_SIZE_SET.has(_0x96d5f7?.shotSize) ? _0x96d5f7.shotSize : "MED",
    shotAngle: SHOT_ANGLE_SET.has(_0x96d5f7?.shotAngle) ? _0x96d5f7.shotAngle : "eye",
    order: Math.max(0, Math.round(toFiniteNumber(_0x96d5f7?.order, _0x305711))),
    createdAt: timestamp,
    updatedAt: normalizeTimestamp(_0x96d5f7?.updatedAt, timestamp)
  };
  const optionalString = normalizeOptionalString(_0x96d5f7?.cameraId);
  if (optionalString) {
    _0x2e63d8.cameraId = optionalString;
  }
  const optionalString2 = normalizeOptionalString(_0x96d5f7?.thumbnailUrl);
  if (optionalString2) {
    _0x2e63d8.thumbnailUrl = optionalString2;
  }
  return _0x2e63d8;
}
function normalizeBackground(_0x23337a) {
  const optionalString = normalizeOptionalString(_0x23337a?.imageUrl);
  if (!optionalString) {
    return undefined;
  }
  const optionalString2 = normalizeOptionalString(_0x23337a?.binaryAssetId);
  const _0x4387d4 = {
    imageUrl: optionalString,
    ...(optionalString2 ? {
      binaryAssetId: optionalString2
    } : {}),
    horizontalFov: toPositiveNumber(_0x23337a?.horizontalFov, 50, 1),
    ...(_0x23337a?.verticalFov != null && Number.isFinite(Number(_0x23337a.verticalFov)) ? {
      verticalFov: toPositiveNumber(_0x23337a.verticalFov, 35, 1)
    } : {}),
    ...(Number.isFinite(Number(_0x23337a?.horizonY)) ? {
      horizonY: Number(_0x23337a.horizonY)
    } : {}),
    ...(Number.isFinite(Number(_0x23337a?.horizonSlope)) ? {
      horizonSlope: Math.max(-1, Math.min(1, Number(_0x23337a.horizonSlope)))
    } : {}),
    ...(Array.isArray(_0x23337a?.vanishingPoint) ? {
      vanishingPoint: normalizeVector2(_0x23337a.vanishingPoint, [0.5, 0.5])
    } : {}),
    cameraHeight: toPositiveNumber(_0x23337a?.cameraHeight, 1.6, 0.2),
    imageScale: toPositiveNumber(_0x23337a?.imageScale, 1, 0.01),
    imageOffset: normalizeVector2(_0x23337a?.imageOffset, [0, 0]),
    lockedCamera: _0x23337a?.lockedCamera === true,
    ...(_0x23337a?.lockedCameraSnapshot ? {
      lockedCameraSnapshot: normalizeCameraState(_0x23337a.lockedCameraSnapshot)
    } : {})
  };
  const _0x4fa1cc = Math.max(0, Math.round(toFiniteNumber(_0x23337a?.imageWidth, 0)));
  const _0x3a7450 = Math.max(0, Math.round(toFiniteNumber(_0x23337a?.imageHeight, 0)));
  if (_0x4fa1cc > 0) {
    _0x4387d4.imageWidth = _0x4fa1cc;
  }
  if (_0x3a7450 > 0) {
    _0x4387d4.imageHeight = _0x3a7450;
  }
  const vector2List = normalizeVector2List(_0x23337a?.groundRegion);
  if (vector2List.length >= 3) {
    _0x4387d4.groundRegion = vector2List;
  }
  const optionalString3 = normalizeOptionalString(_0x23337a?.calibrationMethod);
  if (optionalString3) {
    _0x4387d4.calibrationMethod = optionalString3;
  }
  if (_0x23337a?.calibrationConfidence != null && Number.isFinite(Number(_0x23337a.calibrationConfidence))) {
    _0x4387d4.calibrationConfidence = Math.max(0, Math.min(1, Number(_0x23337a.calibrationConfidence)));
  }
  return _0x4387d4;
}
function normalizeScene(_0x214b8f, _0xdd06cf, {
  now: _0x57f897,
  idFactory: _0x230a53
} = {}) {
  const idFactory = resolveIdFactory(_0x230a53);
  const string = normalizeString(_0x214b8f?.id, idFactory("scene"));
  const _0x2d486a = (Array.isArray(_0x214b8f?.objects) ? _0x214b8f.objects : []).map(_0x2d68e3 => normalizeSceneObject(_0x2d68e3, {
    idFactory: idFactory
  })).filter(Boolean);
  const _0x23b734 = _0x2d486a;
  const set = new Set(_0x23b734.filter(_0x3601c8 => _0x3601c8.type !== "camera").map(_0x303a98 => _0x303a98.id));
  const _0x7b9f0d = Object.fromEntries(_0x23b734.filter(_0x4f77d5 => _0x4f77d5.type !== "camera").map(_0x330971 => [_0x330971.id, _0x330971.transform]));
  const _0x244c5c = Array.isArray(_0x214b8f?.shots) ? _0x214b8f.shots : [];
  const _0x5bfe46 = _0x244c5c.map((_0xab6122, _0x202277) => normalizeShot(_0xab6122, string, _0x202277, {
    now: _0x57f897,
    idFactory: idFactory,
    objectIds: set,
    objectTransforms: _0x7b9f0d
  }));
  const set2 = new Set();
  _0x5bfe46.forEach(_0x322f12 => {
    let _0x20d5f = _0x23b734.find(_0x23d3b3 => _0x23d3b3.id === _0x322f12.cameraId && _0x23d3b3.type === "camera");
    if (!_0x20d5f || set2.has(_0x20d5f.id)) {
      _0x20d5f = createStoryboard3DCameraObject({
        name: boundCameraName(_0x322f12),
        camera: _0x322f12.camera,
        idFactory: idFactory
      });
      _0x23b734.push(_0x20d5f);
      _0x322f12.cameraId = _0x20d5f.id;
    }
    set2.add(_0x20d5f.id);
    syncStoryboard3DCameraObjectFromShot({
      objects: _0x23b734
    }, _0x322f12);
  });
  _0x23b734.filter(_0x266339 => _0x266339.type === "camera" && !set2.has(_0x266339.id)).forEach(_0x2d9e80 => {
    const storyboard3DShot = createStoryboard3DShot({
      sceneId: string,
      name: _0x2d9e80.name,
      camera: getStoryboard3DCameraStateFromObject(_0x2d9e80),
      cameraId: _0x2d9e80.id,
      order: _0x5bfe46.length,
      now: _0x57f897,
      idFactory: idFactory
    });
    _0x5bfe46.push(storyboard3DShot);
    set2.add(_0x2d9e80.id);
    syncStoryboard3DCameraObjectFromShot({
      objects: _0x23b734
    }, storyboard3DShot);
  });
  const set3 = new Set(_0x5bfe46.map(_0x19066a => _0x19066a.id));
  const _0xeb51d3 = SCENE_ENVIRONMENT_TYPES.has(_0x214b8f?.environment?.type) ? _0x214b8f.environment.type : "empty";
  const _0xdce5c8 = {
    ...createDefaultStoryboard3DEnvironment(_0xeb51d3),
    showGrid: _0x214b8f?.environment?.showGrid !== false,
    showOutline: _0x214b8f?.environment?.showOutline !== false,
    enableShadows: _0x214b8f?.environment?.enableShadows !== false,
    groundSize: toPositiveNumber(_0x214b8f?.environment?.groundSize, 100, 1)
  };
  const optionalString = normalizeOptionalString(_0x214b8f?.environment?.backgroundColor);
  if (optionalString) {
    _0xdce5c8.backgroundColor = optionalString;
  }
  const background = normalizeBackground(_0x214b8f?.background);
  return {
    id: string,
    name: normalizeString(_0x214b8f?.name, "Scene " + (_0xdd06cf + 1)),
    directorSettings: normalizeDirectorSceneSettings(_0x214b8f?.directorSettings),
    generatedLayers: normalizeDirectorGeneratedLayers(_0x214b8f?.generatedLayers, _0x34f68f => normalizeSceneObject(_0x34f68f, {
      idFactory: idFactory
    })),
    environment: _0xdce5c8,
    ...(background ? {
      background: background
    } : {}),
    objects: _0x23b734,
    shots: _0x5bfe46,
    activeShotId: set3.has(_0x214b8f?.activeShotId) ? _0x214b8f.activeShotId : _0x5bfe46[0]?.id || ""
  };
}
export function migrateStoryboard3DProject(_0x58267a, {
  now = Date.now(),
  idFactory: _0x58b549,
  fallbackProject: _0x2984c8
} = {}) {
  const idFactory = resolveIdFactory(_0x58b549);
  if (!_0x58267a || typeof _0x58267a !== "object" || Array.isArray(_0x58267a)) {
    if (_0x2984c8) {
      return cloneStoryboard3DProject(_0x2984c8);
    } else {
      return createStoryboard3DProject({
        now: now,
        idFactory: idFactory
      });
    }
  }
  const _0x422400 = Math.max(1, Math.round(toFiniteNumber(_0x58267a.version, 1)));
  if (_0x422400 > STORYBOARD_3D_PROJECT_VERSION) {
    throw new Error("Unsupported 3D storyboard project version: " + _0x422400);
  }
  const _0x17a2df = Array.isArray(_0x58267a.scenes) ? _0x58267a.scenes : [];
  const _0x4b797e = _0x17a2df.map((_0x37e099, _0x5b8ff4) => normalizeScene(_0x37e099, _0x5b8ff4, {
    now: now,
    idFactory: idFactory
  }));
  if (_0x4b797e.length === 0) {
    _0x4b797e.push(createStoryboard3DScene({
      now: now,
      idFactory: idFactory
    }));
  }
  const set = new Set(_0x4b797e.map(_0x2ef40e => _0x2ef40e.id));
  const timestamp = normalizeTimestamp(_0x58267a.createdAt, now);
  return {
    id: normalizeString(_0x58267a.id, idFactory("project")),
    name: normalizeString(_0x58267a.name, "3D Storyboard"),
    version: STORYBOARD_3D_PROJECT_VERSION,
    scenes: _0x4b797e,
    poseLibrary: normalizeDirectorPoseLibrary(_0x58267a.poseLibrary),
    recycleBin: normalizeDirectorRecycleBin(_0x58267a.recycleBin, (_0x1dffad, _0x3f74ca) => normalizeScene(_0x1dffad, _0x3f74ca, {
      now: now,
      idFactory: idFactory
    })),
    generationJobs: normalizeDirectorGenerationJobs(_0x58267a.generationJobs),
    activeSceneId: set.has(_0x58267a.activeSceneId) ? _0x58267a.activeSceneId : _0x4b797e[0].id,
    createdAt: timestamp,
    updatedAt: normalizeTimestamp(_0x58267a.updatedAt, timestamp)
  };
}
export function summarizeStoryboard3DProject(_0x442f8a) {
  const _0x39e409 = Array.isArray(_0x442f8a?.scenes) ? _0x442f8a.scenes : [];
  return {
    sceneCount: _0x39e409.length,
    shotCount: _0x39e409.reduce((_0x759142, _0x27eadf) => _0x759142 + (Array.isArray(_0x27eadf?.shots) ? _0x27eadf.shots.length : 0), 0),
    objectCount: _0x39e409.reduce((_0x3ab4fe, _0x31af89) => _0x3ab4fe + (Array.isArray(_0x31af89?.objects) ? _0x31af89.objects.length : 0), 0)
  };
}
export function getActiveStoryboard3DScene(_0x13eeb0) {
  const _0x27e81b = Array.isArray(_0x13eeb0?.scenes) ? _0x13eeb0.scenes : [];
  return _0x27e81b.find(_0xaa674a => _0xaa674a.id === _0x13eeb0?.activeSceneId) || _0x27e81b[0] || null;
}
export function getActiveStoryboard3DShot(_0x207958) {
  const activeStoryboard3DScene = getActiveStoryboard3DScene(_0x207958);
  if (!activeStoryboard3DScene) {
    return null;
  }
  return activeStoryboard3DScene.shots?.find(_0x131c66 => _0x131c66.id === activeStoryboard3DScene.activeShotId) || activeStoryboard3DScene.shots?.[0] || null;
}
