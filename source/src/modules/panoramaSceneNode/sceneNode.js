import { PANORAMA_SCENE_CAMERA_CONSTRAINTS, SCENE_DEFAULT_FOCAL_LENGTH_MM, SCENE_ORBIT_DISTANCE_MAX, SCENE_ORBIT_DISTANCE_MIN, clampPanoramaPitch, clampSceneFocalLength, clampSceneOrbitPitch } from "../../core/panoramaSceneMath.js";
import { t } from "../../i18n/index.js";
import { createDefaultCameraTimeline, normalizeCameraTimeline } from "./cameraTimeline.js";
import { resolveSceneAsset } from "./sceneAssetCatalog.js";
import { DEFAULT_MANNEQUIN_POSE_ID, normalizeBonePose, normalizeCustomMannequinPose } from "./poseCatalog.js";
function panoramaSceneText(_0x3882c4, _0x359e92 = {}) {
  return t("panoramaSceneNode." + _0x3882c4, _0x359e92);
}
const PANORAMA_SCENE_NODE_TYPE = "panorama-scene";
const PANORAMA_SCENE_NODE_ALIASES = ["panorama_scene"];
const PANORAMA_360_NODE_TYPE = "panorama-360";
const PANORAMA_360_NODE_ALIASES = ["panorama_360", "panorama360"];
const PANORAMA_SCENE_CAMERA_LIMIT = 10;
const PANORAMA_SCENE_DEFAULT_SIZE = Object.freeze({
  width: 1024,
  height: 576
});
const PANORAMA_SCENE_COLLAPSED_MAX_SIZE = 288;
const PANORAMA_SCENE_DEFAULT_NAME = "3D导演台";
const PANORAMA_360_DEFAULT_NAME = "360全景图";
function getPanoramaSceneDefaultName() {
  return panoramaSceneText("defaults.sceneNodeName");
}
function getPanorama360DefaultName() {
  return panoramaSceneText("defaults.panorama360NodeName");
}
const PANORAMA_SCENE_COLOR_TOKENS = Object.freeze({
  red: "--red",
  blue: "--blue",
  green: "--green",
  yellow: "--gold",
  purple: "--purple",
  cyan: "--cyan",
  black: "--black",
  white: "--white"
});
const DEFAULT_SCENE_VIEW = Object.freeze({
  target: Object.freeze({
    x: 0,
    y: 1.2,
    z: 0
  }),
  orbitYaw: Math.PI / 4,
  orbitPitch: Math.PI / 4,
  orbitDistance: 9
});
const DEFAULT_PANORAMA_VIEW = Object.freeze({
  yaw: 0,
  pitch: PANORAMA_SCENE_CAMERA_CONSTRAINTS.panorama.pitch.default,
  fov: PANORAMA_SCENE_CAMERA_CONSTRAINTS.panorama.fov.default
});
const DEFAULT_GRID_PLACEMENT = Object.freeze({
  rows: 2,
  cols: 3,
  spacingX: 1.8,
  spacingZ: 1.8,
  gender: "male",
  colorKey: "blue"
});
function toFiniteNumber(_0x18224c, _0x11587c) {
  const _0x50ae43 = Number(_0x18224c);
  if (Number.isFinite(_0x50ae43)) {
    return _0x50ae43;
  } else {
    return _0x11587c;
  }
}
function normalizeVector3(_0x36db19, _0x368e1b) {
  return {
    x: toFiniteNumber(_0x36db19?.x, _0x368e1b.x),
    y: toFiniteNumber(_0x36db19?.y, _0x368e1b.y),
    z: toFiniteNumber(_0x36db19?.z, _0x368e1b.z)
  };
}
function normalizeEuler(_0x1f7c47, _0x4f3df9) {
  return {
    x: toFiniteNumber(_0x1f7c47?.x, _0x4f3df9.x),
    y: toFiniteNumber(_0x1f7c47?.y, _0x4f3df9.y),
    z: toFiniteNumber(_0x1f7c47?.z, _0x4f3df9.z)
  };
}
function normalizeScaleValue(_0x167ae0, _0x383958 = 1) {
  if (Number.isFinite(_0x167ae0)) {
    return Math.max(0.01, Number(_0x167ae0) || 1);
  }
  if (_0x167ae0 && Number.isFinite(_0x167ae0.x) && Number.isFinite(_0x167ae0.y) && Number.isFinite(_0x167ae0.z)) {
    return {
      x: Math.max(0.01, Number(_0x167ae0.x) || 1),
      y: Math.max(0.01, Number(_0x167ae0.y) || 1),
      z: Math.max(0.01, Number(_0x167ae0.z) || 1)
    };
  }
  if (_0x383958 && Number.isFinite(_0x383958.x) && Number.isFinite(_0x383958.y) && Number.isFinite(_0x383958.z)) {
    return {
      x: Math.max(0.01, Number(_0x383958.x) || 1),
      y: Math.max(0.01, Number(_0x383958.y) || 1),
      z: Math.max(0.01, Number(_0x383958.z) || 1)
    };
  }
  return Math.max(0.01, Number(_0x383958) || 1);
}
function clamp(_0x1032f1, _0x170efe, _0x154387) {
  return Math.min(_0x154387, Math.max(_0x170efe, _0x1032f1));
}
function normalizeQuaternion(_0x4cd609, _0x1c420a = {
  x: 0,
  y: 0,
  z: 0,
  w: 1
}) {
  const _0x4da2b6 = Number(_0x4cd609?.x);
  const _0xb3f0d7 = Number(_0x4cd609?.y);
  const _0x28ac95 = Number(_0x4cd609?.z);
  const _0x17fde8 = Number(_0x4cd609?.w);
  if (!Number.isFinite(_0x4da2b6) || !Number.isFinite(_0xb3f0d7) || !Number.isFinite(_0x28ac95) || !Number.isFinite(_0x17fde8)) {
    return {
      ..._0x1c420a
    };
  }
  const _0x51759b = Math.hypot(_0x4da2b6, _0xb3f0d7, _0x28ac95, _0x17fde8);
  if (_0x51759b < 0.000001) {
    return {
      ..._0x1c420a
    };
  }
  return {
    x: _0x4da2b6 / _0x51759b,
    y: _0xb3f0d7 / _0x51759b,
    z: _0x28ac95 / _0x51759b,
    w: _0x17fde8 / _0x51759b
  };
}
function quaternionFromEulerYXZ(_0x3de662) {
  const _0xf5e6b6 = Number(_0x3de662?.x) || 0;
  const _0xca028b = Number(_0x3de662?.y) || 0;
  const _0x5bc93e = Number(_0x3de662?.z) || 0;
  const _0x11bf3a = Math.cos(_0xf5e6b6 / 2);
  const _0x80193f = Math.cos(_0xca028b / 2);
  const _0x370975 = Math.cos(_0x5bc93e / 2);
  const _0x44945c = Math.sin(_0xf5e6b6 / 2);
  const _0x278e1b = Math.sin(_0xca028b / 2);
  const _0x3e7d6f = Math.sin(_0x5bc93e / 2);
  return normalizeQuaternion({
    x: _0x44945c * _0x80193f * _0x370975 + _0x11bf3a * _0x278e1b * _0x3e7d6f,
    y: _0x11bf3a * _0x278e1b * _0x370975 - _0x44945c * _0x80193f * _0x3e7d6f,
    z: _0x11bf3a * _0x80193f * _0x3e7d6f - _0x44945c * _0x278e1b * _0x370975,
    w: _0x11bf3a * _0x80193f * _0x370975 + _0x44945c * _0x278e1b * _0x3e7d6f
  });
}
function eulerFromQuaternionYXZ(_0x20c98c) {
  const quaternion = normalizeQuaternion(_0x20c98c);
  const _0xc21a59 = quaternion.x * quaternion.x;
  const _0x139bb6 = quaternion.y * quaternion.y;
  const _0x2e2a25 = quaternion.z * quaternion.z;
  const _0x39221f = quaternion.x * quaternion.y;
  const _0x20c2c9 = quaternion.x * quaternion.z;
  const _0x3aaa5c = quaternion.y * quaternion.z;
  const _0x47364c = quaternion.x * quaternion.w;
  const _0x5bf156 = quaternion.y * quaternion.w;
  const _0x2fc4a5 = quaternion.z * quaternion.w;
  const _0x741d3a = 1 - (_0x139bb6 + _0x2e2a25) * 2;
  const _0x40ba1f = (_0x20c2c9 + _0x5bf156) * 2;
  const _0x4d9ef0 = (_0x39221f + _0x2fc4a5) * 2;
  const _0x4e74bd = 1 - (_0xc21a59 + _0x2e2a25) * 2;
  const _0x5c43e9 = (_0x3aaa5c - _0x47364c) * 2;
  const _0x4da36c = (_0x20c2c9 - _0x5bf156) * 2;
  const _0x35c90b = 1 - (_0xc21a59 + _0x139bb6) * 2;
  const _0x395d58 = Math.asin(-clamp(_0x5c43e9, -1, 1));
  if (Math.abs(_0x5c43e9) < 0.9999999) {
    return {
      x: _0x395d58,
      y: Math.atan2(_0x40ba1f, _0x35c90b),
      z: Math.atan2(_0x4d9ef0, _0x4e74bd)
    };
  }
  return {
    x: _0x395d58,
    y: Math.atan2(-_0x4da36c, _0x741d3a),
    z: 0
  };
}
function quaternionFromEulerXYZ(_0xdd9cad) {
  const _0x1819d8 = Number(_0xdd9cad?.x) || 0;
  const _0x4c62bf = Number(_0xdd9cad?.y) || 0;
  const _0x1d9144 = Number(_0xdd9cad?.z) || 0;
  const _0x3f77f3 = Math.cos(_0x1819d8 / 2);
  const _0x12054a = Math.cos(_0x4c62bf / 2);
  const _0x5bad5c = Math.cos(_0x1d9144 / 2);
  const _0x538cd5 = Math.sin(_0x1819d8 / 2);
  const _0x4b10fc = Math.sin(_0x4c62bf / 2);
  const _0x54f69d = Math.sin(_0x1d9144 / 2);
  return normalizeQuaternion({
    x: _0x538cd5 * _0x12054a * _0x5bad5c + _0x3f77f3 * _0x4b10fc * _0x54f69d,
    y: _0x3f77f3 * _0x4b10fc * _0x5bad5c - _0x538cd5 * _0x12054a * _0x54f69d,
    z: _0x3f77f3 * _0x12054a * _0x54f69d + _0x538cd5 * _0x4b10fc * _0x5bad5c,
    w: _0x3f77f3 * _0x12054a * _0x5bad5c - _0x538cd5 * _0x4b10fc * _0x54f69d
  });
}
function eulerFromQuaternionXYZ(_0x2068c6) {
  const quaternion = normalizeQuaternion(_0x2068c6);
  const _0x2bc8e9 = quaternion.x * quaternion.x;
  const _0x1c3a5f = quaternion.y * quaternion.y;
  const _0x3c8fa2 = quaternion.z * quaternion.z;
  const _0x192d62 = quaternion.x * quaternion.y;
  const _0x10d0e1 = quaternion.x * quaternion.z;
  const _0x5cecf2 = quaternion.y * quaternion.z;
  const _0x527853 = quaternion.x * quaternion.w;
  const _0x43fbcd = quaternion.y * quaternion.w;
  const _0x1af39d = quaternion.z * quaternion.w;
  const _0x230ff6 = 1 - (_0x1c3a5f + _0x3c8fa2) * 2;
  const _0x408d1a = (_0x192d62 - _0x1af39d) * 2;
  const _0x5f1e5a = (_0x10d0e1 + _0x43fbcd) * 2;
  const _0x2250ea = (_0x5cecf2 - _0x527853) * 2;
  const _0x442bf1 = 1 - (_0x2bc8e9 + _0x1c3a5f) * 2;
  const _0x311903 = (_0x5cecf2 + _0x527853) * 2;
  const _0x445bf8 = 1 - (_0x2bc8e9 + _0x3c8fa2) * 2;
  const _0x8f07db = Math.asin(clamp(_0x5f1e5a, -1, 1));
  if (Math.abs(_0x5f1e5a) < 0.9999999) {
    return {
      x: Math.atan2(-_0x2250ea, _0x442bf1),
      y: _0x8f07db,
      z: Math.atan2(-_0x408d1a, _0x230ff6)
    };
  }
  return {
    x: Math.atan2(_0x311903, _0x445bf8),
    y: _0x8f07db,
    z: 0
  };
}
function normalizeMode(_0x2c4267) {
  if (_0x2c4267 === "panorama") {
    return "panorama";
  } else {
    return "scene";
  }
}
function normalizeNodeTypeValue(_0x439363) {
  return String(_0x439363 || "").trim();
}
export function isPanoramaSceneNodeType(_0x3fb2d0) {
  const nodeTypeValue = normalizeNodeTypeValue(_0x3fb2d0);
  return nodeTypeValue === PANORAMA_SCENE_NODE_TYPE || PANORAMA_SCENE_NODE_ALIASES.includes(nodeTypeValue);
}
export function isPanorama360NodeType(_0x341e3d) {
  const nodeTypeValue = normalizeNodeTypeValue(_0x341e3d);
  return nodeTypeValue === PANORAMA_360_NODE_TYPE || PANORAMA_360_NODE_ALIASES.includes(nodeTypeValue);
}
export function isPanoramaGraphNodeType(_0x3baa10) {
  return isPanoramaSceneNodeType(_0x3baa10) || isPanorama360NodeType(_0x3baa10);
}
export function getPanoramaStateFieldByNodeType(_0xcca06d) {
  if (isPanorama360NodeType(_0xcca06d)) {
    return "panorama360Node";
  }
  if (isPanoramaSceneNodeType(_0xcca06d)) {
    return "sceneNode";
  }
  return "";
}
function normalizeEnvironmentMode(_0x5cf4e8) {
  if (_0x5cf4e8 === "night") {
    return "night";
  } else {
    return "day";
  }
}
function normalizeActiveView(_0x5c2a6d) {
  if (_0x5c2a6d === "camera") {
    return "camera";
  } else {
    return "default";
  }
}
function normalizeSelectionType(_0x22f708) {
  if (_0x22f708 === "mannequin" || _0x22f708 === "cube" || _0x22f708 === "camera") {
    return _0x22f708;
  } else {
    return null;
  }
}
function normalizeGender(_0x3dfbf8) {
  if (_0x3dfbf8 === "female") {
    return "female";
  } else {
    return "male";
  }
}
function normalizeBodyProfile(_0x1b8f0b) {
  if (!_0x1b8f0b || typeof _0x1b8f0b !== "object") {
    return null;
  }
  return {
    gender: normalizeGender(_0x1b8f0b.gender),
    ageGroup: String(_0x1b8f0b.ageGroup || "adult").trim() || "adult",
    height: clamp(toFiniteNumber(_0x1b8f0b.height, 1.92), 0.55, 2.3),
    shoulderScale: clamp(toFiniteNumber(_0x1b8f0b.shoulderScale, 1), 0.65, 1.35),
    hipScale: clamp(toFiniteNumber(_0x1b8f0b.hipScale, 1), 0.65, 1.35),
    headScale: clamp(toFiniteNumber(_0x1b8f0b.headScale, 1), 0.85, 1.45),
    depthScale: clamp(toFiniteNumber(_0x1b8f0b.depthScale, 1), 0.75, 1.25)
  };
}
function normalizeColorKey(_0x4edacb) {
  if (PANORAMA_SCENE_COLOR_TOKENS[_0x4edacb]) {
    return _0x4edacb;
  } else {
    return "blue";
  }
}
function normalizeLegacyTool(_0x575ba1) {
  if (_0x575ba1 === "move" || _0x575ba1 === "rotate" || _0x575ba1 === "scale" || _0x575ba1 === "box-select") {
    return _0x575ba1;
  } else {
    return "navigate";
  }
}
function normalizeMouseTool(_0x18b25d) {
  if (_0x18b25d === "box-select") {
    return "box-select";
  } else {
    return "navigate";
  }
}
function normalizeTransformTool(_0x4f6e79) {
  if (_0x4f6e79 === "move" || _0x4f6e79 === "rotate" || _0x4f6e79 === "scale") {
    return _0x4f6e79;
  } else {
    return "move";
  }
}
function normalizeTransformSpace(_0x5e029b) {
  if (_0x5e029b === "local") {
    return "local";
  } else {
    return "world";
  }
}
function normalizePivotMode(_0x5dc8f6) {
  if (_0x5dc8f6 === "center") {
    return "center";
  } else {
    return "active";
  }
}
function normalizeNavigationPreset(_0xa3f71f) {
  if (_0xa3f71f === "dcc") {
    return "dcc";
  } else {
    return "dcc";
  }
}
function normalizeNavigationMode(_0x15b490) {
  if (_0x15b490 === "fly") {
    return "fly";
  } else {
    return "orbit";
  }
}
function normalizeCaptureMode(_0x504b0a) {
  const _0x343603 = String(_0x504b0a || "").trim();
  if (_0x343603 === "9:16" || _0x343603 === "2.35:1") {
    return _0x343603;
  }
  return "adaptive";
}
export function createDefaultSceneView() {
  return {
    target: {
      ...DEFAULT_SCENE_VIEW.target
    },
    orbitYaw: DEFAULT_SCENE_VIEW.orbitYaw,
    orbitPitch: DEFAULT_SCENE_VIEW.orbitPitch,
    orbitDistance: DEFAULT_SCENE_VIEW.orbitDistance
  };
}
export function createDefaultPanoramaView() {
  return {
    ...DEFAULT_PANORAMA_VIEW
  };
}
export function createDefaultGridPlacement() {
  return {
    ...DEFAULT_GRID_PLACEMENT
  };
}
export function createDefaultPanoramaSceneState() {
  return {
    version: 2,
    mode: "scene",
    environmentMode: "night",
    viewport: {
      activeView: "default",
      activeCameraId: null,
      sceneView: createDefaultSceneView(),
      panoramaView: createDefaultPanoramaView()
    },
    panorama: {
      localPath: null,
      imageUrl: null,
      previewImageUrl: null,
      fileName: null,
      sourceSignature: null,
      isLoaded: false,
      error: null
    },
    mannequins: [],
    cubes: [],
    cameras: [],
    customPoses: [],
    cameraTimeline: createDefaultCameraTimeline(),
    selection: {
      selectedObjectType: null,
      selectedObjectId: null,
      selectedObjectIds: [],
      selectedObjects: [],
      selectedGroupId: null
    },
    groups: [],
    gridPlacement: createDefaultGridPlacement(),
    capture: {
      pending: false,
      lastCaptureAt: null,
      error: null,
      mode: "adaptive",
      showSafeFrame: false
    },
    ui: {
      mouseTool: "navigate",
      transformTool: "move",
      activeTool: "navigate",
      transformSpace: "world",
      pivotMode: "active",
      navigationPreset: "dcc",
      navigationMode: "orbit",
      flySpeed: 4,
      snapEnabled: false,
      translationSnap: 0.25,
      rotationSnap: Math.PI / 12,
      scaleSnap: 0.1,
      groundLock: true,
      uniformScale: true,
      showCameraList: false,
      showTimeline: false,
      showOutline: true,
      isEditing: false
    }
  };
}
export function createDefaultPanorama360State() {
  const defaultPanoramaSceneState = createDefaultPanoramaSceneState();
  defaultPanoramaSceneState.mode = "panorama";
  defaultPanoramaSceneState.viewport.activeView = "default";
  defaultPanoramaSceneState.viewport.activeCameraId = null;
  defaultPanoramaSceneState.cubes = [];
  defaultPanoramaSceneState.cameras = [];
  defaultPanoramaSceneState.ui.showCameraList = false;
  return defaultPanoramaSceneState;
}
export function normalizePanoramaSceneState(_0x19e466) {
  const defaultPanoramaSceneState = createDefaultPanoramaSceneState();
  const _0xcc9334 = {
    ...defaultPanoramaSceneState.viewport.sceneView,
    ...(_0x19e466?.viewport?.sceneView || {})
  };
  delete _0xcc9334.fov;
  _0xcc9334.target = normalizeVector3(_0x19e466?.viewport?.sceneView?.target, defaultPanoramaSceneState.viewport.sceneView.target);
  _0xcc9334.orbitYaw = toFiniteNumber(_0x19e466?.viewport?.sceneView?.orbitYaw, defaultPanoramaSceneState.viewport.sceneView.orbitYaw);
  _0xcc9334.orbitPitch = clampSceneOrbitPitch(toFiniteNumber(_0x19e466?.viewport?.sceneView?.orbitPitch, defaultPanoramaSceneState.viewport.sceneView.orbitPitch));
  _0xcc9334.orbitDistance = clamp(toFiniteNumber(_0x19e466?.viewport?.sceneView?.orbitDistance, defaultPanoramaSceneState.viewport.sceneView.orbitDistance), SCENE_ORBIT_DISTANCE_MIN, SCENE_ORBIT_DISTANCE_MAX);
  const _0x4756c2 = {
    ...defaultPanoramaSceneState.viewport.panoramaView,
    ...(_0x19e466?.viewport?.panoramaView || {})
  };
  _0x4756c2.yaw = toFiniteNumber(_0x19e466?.viewport?.panoramaView?.yaw, defaultPanoramaSceneState.viewport.panoramaView.yaw);
  _0x4756c2.pitch = clampPanoramaPitch(toFiniteNumber(_0x19e466?.viewport?.panoramaView?.pitch, defaultPanoramaSceneState.viewport.panoramaView.pitch));
  _0x4756c2.fov = Math.max(PANORAMA_SCENE_CAMERA_CONSTRAINTS.panorama.fov.min, Math.min(PANORAMA_SCENE_CAMERA_CONSTRAINTS.panorama.fov.max, toFiniteNumber(_0x19e466?.viewport?.panoramaView?.fov, defaultPanoramaSceneState.viewport.panoramaView.fov)));
  const _0x211092 = Array.isArray(_0x19e466?.mannequins) ? _0x19e466.mannequins.filter(_0x2011df => _0x2011df && _0x2011df.id).map(_0x26474c => {
    const euler = normalizeEuler(_0x26474c.rotation, {
      x: 0,
      y: 0,
      z: 0
    });
    const isFinite = Number.isFinite(Number(_0x26474c?.quaternion?.x)) && Number.isFinite(Number(_0x26474c?.quaternion?.y)) && Number.isFinite(Number(_0x26474c?.quaternion?.z)) && Number.isFinite(Number(_0x26474c?.quaternion?.w));
    const _0x3d5f75 = isFinite ? normalizeQuaternion(_0x26474c.quaternion, quaternionFromEulerXYZ(euler)) : quaternionFromEulerXYZ(euler);
    const _0x536d0c = isFinite ? eulerFromQuaternionXYZ(_0x3d5f75) : euler;
    return {
      id: _0x26474c.id,
      gender: normalizeGender(_0x26474c.gender),
      bodyPresetId: String(_0x26474c.bodyPresetId || "").trim() || null,
      characterStyle: _0x26474c.characterStyle === "articulated" ? "articulated" : "anatomical",
      bodyProfile: normalizeBodyProfile(_0x26474c.bodyProfile),
      colorKey: normalizeColorKey(_0x26474c.colorKey || _0x26474c.color),
      poseId: String(_0x26474c.poseId || DEFAULT_MANNEQUIN_POSE_ID).trim() || DEFAULT_MANNEQUIN_POSE_ID,
      customPoseId: _0x26474c.customPoseId ? String(_0x26474c.customPoseId).trim() : null,
      bonePose: normalizeBonePose(_0x26474c.bonePose),
      position: normalizeVector3(_0x26474c.position, {
        x: 0,
        y: 0,
        z: 0
      }),
      rotation: _0x536d0c,
      quaternion: _0x3d5f75,
      scale: normalizeScaleValue(_0x26474c.scale, 1)
    };
  }) : [];
  const _0x55bcec = Array.isArray(_0x19e466?.cubes) ? _0x19e466.cubes.filter(_0x5a7a9b => _0x5a7a9b && _0x5a7a9b.id).map(_0x413a59 => {
    const euler = normalizeEuler(_0x413a59.rotation, {
      x: 0,
      y: 0,
      z: 0
    });
    const isFinite = Number.isFinite(Number(_0x413a59?.quaternion?.x)) && Number.isFinite(Number(_0x413a59?.quaternion?.y)) && Number.isFinite(Number(_0x413a59?.quaternion?.z)) && Number.isFinite(Number(_0x413a59?.quaternion?.w));
    const _0x50a225 = isFinite ? normalizeQuaternion(_0x413a59.quaternion, quaternionFromEulerXYZ(euler)) : quaternionFromEulerXYZ(euler);
    const _0x44d176 = isFinite ? eulerFromQuaternionXYZ(_0x50a225) : euler;
    return {
      id: _0x413a59.id,
      assetId: resolveSceneAsset(_0x413a59.assetId)?.id || null,
      colorKey: normalizeColorKey(_0x413a59.colorKey || _0x413a59.color),
      position: normalizeVector3(_0x413a59.position, {
        x: 0,
        y: 0,
        z: 0
      }),
      rotation: _0x44d176,
      quaternion: _0x50a225,
      scale: normalizeScaleValue(_0x413a59.scale, 1)
    };
  }) : [];
  const _0x3d7fa2 = Array.isArray(_0x19e466?.cameras) ? _0x19e466.cameras.filter(_0x58629d => _0x58629d && _0x58629d.id).slice(0, PANORAMA_SCENE_CAMERA_LIMIT).map((_0x1c90ab, _0x3c918e) => {
    const euler = normalizeEuler(_0x1c90ab.rotation, {
      x: 0,
      y: 0,
      z: 0
    });
    const isFinite = Number.isFinite(Number(_0x1c90ab?.quaternion?.x)) && Number.isFinite(Number(_0x1c90ab?.quaternion?.y)) && Number.isFinite(Number(_0x1c90ab?.quaternion?.z)) && Number.isFinite(Number(_0x1c90ab?.quaternion?.w));
    const _0xa56c3e = isFinite ? normalizeQuaternion(_0x1c90ab.quaternion, quaternionFromEulerYXZ(euler)) : quaternionFromEulerYXZ(euler);
    const _0x4ecc1d = isFinite ? eulerFromQuaternionYXZ(_0xa56c3e) : euler;
    return {
      id: _0x1c90ab.id,
      slot: Number.isInteger(Number(_0x1c90ab.slot)) ? Math.max(1, Math.min(PANORAMA_SCENE_CAMERA_LIMIT, Number(_0x1c90ab.slot))) : null,
      name: String(_0x1c90ab.name || panoramaSceneText("camera.defaultName", {
        slot: _0x3c918e + 1
      })).trim() || panoramaSceneText("camera.defaultName", {
        slot: _0x3c918e + 1
      }),
      position: normalizeVector3(_0x1c90ab.position, {
        x: 0,
        y: 1.6,
        z: 4
      }),
      quaternion: _0xa56c3e,
      rotation: _0x4ecc1d,
      focalLength: clampSceneFocalLength(Object.prototype.hasOwnProperty.call(_0x1c90ab || {}, "focalLength") ? toFiniteNumber(_0x1c90ab.focalLength, SCENE_DEFAULT_FOCAL_LENGTH_MM) : SCENE_DEFAULT_FOCAL_LENGTH_MM)
    };
  }) : [];
  const map = new Map();
  if (Array.isArray(_0x19e466?.customPoses)) {
    _0x19e466.customPoses.forEach(_0x1030b1 => {
      const customMannequinPose = normalizeCustomMannequinPose(_0x1030b1);
      if (!customMannequinPose.id || customMannequinPose.id === "custom") {
        return;
      }
      map.set(customMannequinPose.id, customMannequinPose);
    });
  }
  const _0x375ec8 = [...map.values()];
  const cameraTimeline = normalizeCameraTimeline(_0x19e466?.cameraTimeline || defaultPanoramaSceneState.cameraTimeline);
  const set = new Set(_0x211092.map(_0x47f0ec => _0x47f0ec.id));
  const set2 = new Set(_0x55bcec.map(_0x5bbb14 => _0x5bbb14.id));
  const _0x52bf42 = Array.isArray(_0x19e466?.groups) ? _0x19e466.groups.filter(_0x170ab0 => _0x170ab0 && _0x170ab0.id).map(_0x20d490 => {
    const _0x417222 = Array.isArray(_0x20d490.memberIds) ? [...new Set(_0x20d490.memberIds.map(_0x5d1f2e => String(_0x5d1f2e || "").trim()).filter(Boolean))] : [];
    const _0x39f43e = _0x417222.filter(_0x36e6ed => set.has(_0x36e6ed));
    return {
      id: String(_0x20d490.id),
      type: _0x20d490.type === "mannequin-grid" ? "mannequin-grid" : "mannequin-grid",
      memberObjectType: _0x20d490.memberObjectType === "mannequin" ? "mannequin" : "mannequin",
      memberIds: _0x39f43e
    };
  }).filter(_0x476f8a => _0x476f8a.memberIds.length > 0) : [];
  const _0x9a2d13 = String(_0x19e466?.viewport?.activeCameraId || "").trim() || null;
  const _0x5c32f2 = _0x9a2d13 ? _0x3d7fa2.some(_0x4da429 => _0x4da429.id === _0x9a2d13) : false;
  const selectionType = normalizeSelectionType(_0x19e466?.selection?.selectedObjectType);
  const _0x396664 = _0x19e466?.selection?.selectedObjectId ? String(_0x19e466.selection.selectedObjectId) : null;
  const _0x6bceb6 = Array.isArray(_0x19e466?.selection?.selectedObjectIds) ? [...new Set(_0x19e466.selection.selectedObjectIds.map(_0x421c76 => String(_0x421c76 || "").trim()).filter(Boolean))] : _0x396664 ? [_0x396664] : [];
  const _0x4dd440 = _0x19e466?.selection?.selectedGroupId ? String(_0x19e466.selection.selectedGroupId).trim() : null;
  const _0x3c7048 = _0x4dd440 ? _0x52bf42.find(_0x5c11bb => _0x5c11bb.id === _0x4dd440) || null : null;
  const set3 = new Set(_0x3d7fa2.map(_0x48c5e9 => _0x48c5e9.id));
  const _0x487990 = Array.isArray(_0x19e466?.selection?.selectedObjects) ? _0x19e466.selection.selectedObjects : [];
  const _0x2bb6ec = [];
  const set4 = new Set();
  _0x487990.forEach(_0x585e39 => {
    const selectionType2 = normalizeSelectionType(_0x585e39?.objectType);
    const _0x53f648 = String(_0x585e39?.objectId || "").trim();
    if (!selectionType2 || !_0x53f648) {
      return;
    }
    const _0x47042f = selectionType2 === "camera" ? set3.has(_0x53f648) : selectionType2 === "cube" ? set2.has(_0x53f648) : set.has(_0x53f648);
    if (!_0x47042f) {
      return;
    }
    const _0x47416d = selectionType2 + ":" + _0x53f648;
    if (set4.has(_0x47416d)) {
      return;
    }
    set4.add(_0x47416d);
    _0x2bb6ec.push({
      objectType: selectionType2,
      objectId: _0x53f648
    });
  });
  const _0x2b9077 = selectionType;
  const _0x159f8b = _0x2b9077 === "camera" ? _0x396664 && set3.has(_0x396664) ? _0x396664 : null : _0x2b9077 === "cube" ? _0x396664 && set2.has(_0x396664) ? _0x396664 : null : _0x396664 && set.has(_0x396664) ? _0x396664 : null;
  let _0x1bda95 = _0x6bceb6.filter(_0x493652 => _0x2b9077 === "camera" ? set3.has(_0x493652) : _0x2b9077 === "cube" ? set2.has(_0x493652) : set.has(_0x493652));
  let _0x54e81f = _0x2b9077;
  let _0x3b408b = _0x159f8b;
  let _0x4c98a5 = _0x3c7048 ? _0x3c7048.id : null;
  if (!_0x54e81f && _0x1bda95.length > 0) {
    const _0x456a39 = _0x1bda95[0];
    if (set2.has(_0x456a39)) {
      _0x54e81f = "cube";
      _0x1bda95 = _0x1bda95.filter(_0x410885 => set2.has(_0x410885));
    } else if (set3.has(_0x456a39)) {
      _0x54e81f = "camera";
      _0x1bda95 = _0x1bda95.filter(_0x36fd99 => set3.has(_0x36fd99));
    } else {
      _0x54e81f = "mannequin";
      _0x1bda95 = _0x1bda95.filter(_0x31e228 => set.has(_0x31e228));
    }
  }
  if (_0x3c7048) {
    _0x54e81f = "mannequin";
    _0x1bda95 = [..._0x3c7048.memberIds];
    _0x3b408b = _0x3c7048.memberIds[0] || null;
  } else if (_0x1bda95.length > 0) {
    _0x3b408b = _0x1bda95.includes(_0x3b408b) && _0x3b408b ? _0x3b408b : _0x1bda95[0];
    if (_0x54e81f !== "mannequin") {
      _0x4c98a5 = null;
    }
  } else if (_0x3b408b) {
    _0x1bda95 = [_0x3b408b];
  } else {
    _0x3b408b = null;
    _0x54e81f = null;
    _0x4c98a5 = null;
  }
  let _0x411c61 = _0x2bb6ec;
  if (_0x411c61.length === 0) {
    if (_0x3c7048) {
      _0x411c61 = _0x3c7048.memberIds.map(_0xe06866 => ({
        objectType: "mannequin",
        objectId: _0xe06866
      }));
    } else if (_0x54e81f === "cube" || _0x54e81f === "mannequin") {
      const _0x4365d9 = _0x1bda95.length > 0 ? _0x1bda95 : _0x3b408b ? [_0x3b408b] : [];
      _0x411c61 = _0x4365d9.map(_0x5c4408 => ({
        objectType: _0x54e81f,
        objectId: _0x5c4408
      }));
    }
  }
  let _0x4ca7e8 = null;
  let _0x4d9f50 = null;
  let _0x49281f = [];
  if (_0x411c61.length > 0) {
    const _0x1d4e67 = _0x54e81f === "cube" || _0x54e81f === "mannequin" ? _0x54e81f : null;
    const _0x29437a = _0x1d4e67 ? _0x411c61.some(_0x541f78 => _0x541f78.objectType === _0x1d4e67) : false;
    _0x4ca7e8 = _0x29437a ? _0x1d4e67 : _0x411c61[0].objectType;
    _0x49281f = _0x411c61.filter(_0x23adbf => _0x23adbf.objectType === _0x4ca7e8).map(_0x440460 => _0x440460.objectId);
    const _0x3de6c4 = _0x3b408b && _0x411c61.some(_0x27bcdf => _0x27bcdf.objectType === _0x4ca7e8 && _0x27bcdf.objectId === _0x3b408b);
    _0x4d9f50 = _0x3de6c4 ? _0x3b408b : _0x49281f[0] || null;
  } else {
    _0x4c98a5 = null;
  }
  if (_0x4c98a5) {
    const _0x46709c = _0x52bf42.find(_0x2fad48 => _0x2fad48.id === _0x4c98a5) || null;
    if (!_0x46709c) {
      _0x4c98a5 = null;
    } else {
      const set5 = new Set(_0x411c61.filter(_0x585288 => _0x585288.objectType === "mannequin").map(_0xe4de90 => _0xe4de90.objectId));
      const _0x2db708 = _0x411c61.every(_0x4465a8 => _0x4465a8.objectType === "mannequin") && _0x46709c.memberIds.length > 0 && _0x46709c.memberIds.every(_0x576ed1 => set5.has(_0x576ed1)) && _0x46709c.memberIds.length === _0x411c61.length;
      if (!_0x2db708) {
        _0x4c98a5 = null;
      } else {
        _0x4ca7e8 = "mannequin";
        _0x49281f = [..._0x46709c.memberIds];
        _0x4d9f50 = _0x46709c.memberIds[0] || null;
        _0x411c61 = _0x46709c.memberIds.map(_0x58ca3c => ({
          objectType: "mannequin",
          objectId: _0x58ca3c
        }));
      }
    }
  }
  const legacyTool = normalizeLegacyTool(_0x19e466?.ui?.activeTool);
  const mouseTool = normalizeMouseTool(_0x19e466?.ui?.mouseTool != null ? _0x19e466.ui.mouseTool : legacyTool === "box-select" ? "box-select" : "navigate");
  const transformTool = normalizeTransformTool(_0x19e466?.ui?.transformTool != null ? _0x19e466.ui.transformTool : legacyTool === "move" || legacyTool === "rotate" || legacyTool === "scale" ? legacyTool : "move");
  return {
    version: 2,
    mode: normalizeMode(_0x19e466?.mode),
    environmentMode: normalizeEnvironmentMode(_0x19e466?.environmentMode),
    viewport: {
      activeView: normalizeActiveView(_0x19e466?.viewport?.activeView) === "camera" && _0x5c32f2 ? "camera" : "default",
      activeCameraId: _0x5c32f2 ? _0x9a2d13 : null,
      sceneView: _0xcc9334,
      panoramaView: _0x4756c2
    },
    panorama: {
      localPath: _0x19e466?.panorama?.localPath ? String(_0x19e466.panorama.localPath).trim() : null,
      imageUrl: _0x19e466?.panorama?.imageUrl ? String(_0x19e466.panorama.imageUrl).trim() : null,
      previewImageUrl: _0x19e466?.panorama?.previewImageUrl ? String(_0x19e466.panorama.previewImageUrl).trim() : null,
      fileName: _0x19e466?.panorama?.fileName ? String(_0x19e466.panorama.fileName).trim() : null,
      sourceSignature: _0x19e466?.panorama?.sourceSignature ? String(_0x19e466.panorama.sourceSignature).trim() : null,
      isLoaded: _0x19e466?.panorama?.isLoaded === true,
      error: _0x19e466?.panorama?.error ? String(_0x19e466.panorama.error) : null
    },
    mannequins: _0x211092,
    cubes: _0x55bcec,
    cameras: _0x3d7fa2,
    customPoses: _0x375ec8,
    cameraTimeline: cameraTimeline,
    selection: {
      selectedObjectType: _0x4ca7e8,
      selectedObjectId: _0x4d9f50,
      selectedObjectIds: _0x49281f,
      selectedObjects: _0x411c61,
      selectedGroupId: _0x4c98a5
    },
    groups: _0x52bf42,
    gridPlacement: {
      rows: Math.max(1, Math.min(12, Math.round(toFiniteNumber(_0x19e466?.gridPlacement?.rows, defaultPanoramaSceneState.gridPlacement.rows)))),
      cols: Math.max(1, Math.min(12, Math.round(toFiniteNumber(_0x19e466?.gridPlacement?.cols, defaultPanoramaSceneState.gridPlacement.cols)))),
      spacingX: Math.max(0.5, Math.min(8, toFiniteNumber(_0x19e466?.gridPlacement?.spacingX, defaultPanoramaSceneState.gridPlacement.spacingX))),
      spacingZ: Math.max(0.5, Math.min(8, toFiniteNumber(_0x19e466?.gridPlacement?.spacingZ, defaultPanoramaSceneState.gridPlacement.spacingZ))),
      gender: normalizeGender(_0x19e466?.gridPlacement?.gender),
      colorKey: normalizeColorKey(_0x19e466?.gridPlacement?.colorKey || _0x19e466?.gridPlacement?.color)
    },
    capture: {
      pending: _0x19e466?.capture?.pending === true,
      lastCaptureAt: _0x19e466?.capture?.lastCaptureAt == null ? null : toFiniteNumber(_0x19e466.capture.lastCaptureAt, null),
      error: _0x19e466?.capture?.error ? String(_0x19e466.capture.error) : null,
      mode: normalizeCaptureMode(_0x19e466?.capture?.mode),
      showSafeFrame: _0x19e466?.capture?.showSafeFrame === true
    },
    ui: {
      mouseTool: mouseTool,
      transformTool: transformTool,
      activeTool: legacyTool,
      transformSpace: normalizeTransformSpace(_0x19e466?.ui?.transformSpace),
      pivotMode: normalizePivotMode(_0x19e466?.ui?.pivotMode),
      navigationPreset: normalizeNavigationPreset(_0x19e466?.ui?.navigationPreset),
      navigationMode: normalizeNavigationMode(_0x19e466?.ui?.navigationMode),
      flySpeed: Math.max(0.25, Math.min(40, toFiniteNumber(_0x19e466?.ui?.flySpeed, defaultPanoramaSceneState.ui.flySpeed))),
      snapEnabled: _0x19e466?.ui?.snapEnabled === true,
      translationSnap: Math.max(0.01, Math.min(10, toFiniteNumber(_0x19e466?.ui?.translationSnap, defaultPanoramaSceneState.ui.translationSnap))),
      rotationSnap: Math.max(0.001, Math.min(Math.PI, toFiniteNumber(_0x19e466?.ui?.rotationSnap, defaultPanoramaSceneState.ui.rotationSnap))),
      scaleSnap: Math.max(0.01, Math.min(10, toFiniteNumber(_0x19e466?.ui?.scaleSnap, defaultPanoramaSceneState.ui.scaleSnap))),
      groundLock: _0x19e466?.ui?.groundLock !== false,
      uniformScale: _0x19e466?.ui?.uniformScale !== false,
      showCameraList: _0x19e466?.ui?.showCameraList === true,
      showTimeline: _0x19e466?.ui?.showTimeline === true,
      showOutline: _0x19e466?.ui?.showOutline !== false,
      isEditing: _0x19e466?.ui?.isEditing === true
    }
  };
}
export function normalizeSceneOnlyPanoramaSceneState(_0x4f2bba) {
  const panoramaSceneState = normalizePanoramaSceneState(_0x4f2bba);
  const _0x4e4c4f = String(panoramaSceneState?.viewport?.activeCameraId || "").trim() || null;
  const _0x4ef474 = _0x4e4c4f ? Array.isArray(panoramaSceneState.cameras) && panoramaSceneState.cameras.some(_0x362b86 => _0x362b86.id === _0x4e4c4f) : false;
  return {
    ...panoramaSceneState,
    mode: "scene",
    viewport: {
      ...panoramaSceneState.viewport,
      activeView: panoramaSceneState.viewport?.activeView === "camera" && _0x4ef474 ? "camera" : "default",
      activeCameraId: _0x4ef474 ? _0x4e4c4f : null
    }
  };
}
export function normalizePanorama360State(_0x36bd06) {
  const panoramaSceneState = normalizePanoramaSceneState(_0x36bd06);
  const set = new Set((Array.isArray(panoramaSceneState.mannequins) ? panoramaSceneState.mannequins : []).map(_0x139e18 => String(_0x139e18?.id || "").trim()).filter(Boolean));
  const _0xb3b09b = Array.isArray(panoramaSceneState.groups) ? panoramaSceneState.groups : [];
  let _0x16364f = (Array.isArray(panoramaSceneState.selection?.selectedObjects) ? panoramaSceneState.selection.selectedObjects : []).map(_0x25fc2c => ({
    objectType: String(_0x25fc2c?.objectType || "").trim(),
    objectId: String(_0x25fc2c?.objectId || "").trim()
  })).filter(_0x38675a => _0x38675a.objectType === "mannequin" && set.has(_0x38675a.objectId));
  const _0x3f78ea = String(panoramaSceneState.selection?.selectedGroupId || "").trim();
  const _0x5e84f9 = _0x3f78ea && _0xb3b09b.length > 0 ? _0xb3b09b.find(_0x527b16 => String(_0x527b16?.id || "").trim() === _0x3f78ea) || null : null;
  let _0x193a21 = null;
  if (_0x5e84f9) {
    _0x193a21 = _0x5e84f9.id;
    _0x16364f = _0x5e84f9.memberIds.map(_0x30a2f7 => String(_0x30a2f7 || "").trim()).filter(_0xb7327e => set.has(_0xb7327e)).map(_0x5911ad => ({
      objectType: "mannequin",
      objectId: _0x5911ad
    }));
  }
  if (_0x16364f.length === 0) {
    const _0x155a5a = String(panoramaSceneState.selection?.selectedObjectId || "").trim();
    if (String(panoramaSceneState.selection?.selectedObjectType || "").trim() === "mannequin" && _0x155a5a && set.has(_0x155a5a)) {
      _0x16364f = [{
        objectType: "mannequin",
        objectId: _0x155a5a
      }];
    }
  }
  const set2 = new Set();
  _0x16364f = _0x16364f.filter(_0x5edf57 => {
    const _0x2df443 = _0x5edf57.objectType + ":" + _0x5edf57.objectId;
    if (set2.has(_0x2df443)) {
      return false;
    }
    set2.add(_0x2df443);
    return true;
  });
  const _0x2f0f5e = _0x16364f.map(_0x3d2f1a => _0x3d2f1a.objectId);
  const _0x5be160 = String(panoramaSceneState.selection?.selectedObjectId || "").trim();
  const _0x53126b = _0x5be160 && _0x2f0f5e.includes(_0x5be160) ? _0x5be160 : _0x2f0f5e[0] || null;
  return {
    ...panoramaSceneState,
    mode: "panorama",
    cubes: [],
    cameras: [],
    viewport: {
      ...panoramaSceneState.viewport,
      activeView: "default",
      activeCameraId: null
    },
    selection: {
      selectedObjectType: _0x53126b ? "mannequin" : null,
      selectedObjectId: _0x53126b,
      selectedObjectIds: _0x2f0f5e,
      selectedObjects: _0x16364f,
      selectedGroupId: _0x193a21 && _0x16364f.length > 0 ? _0x193a21 : null
    },
    ui: {
      ...panoramaSceneState.ui,
      showCameraList: false
    }
  };
}
export function createPanoramaSceneNodeData({
  id: _0x3d1b8b,
  x = 0,
  y = 0,
  width = PANORAMA_SCENE_DEFAULT_SIZE.width,
  height = PANORAMA_SCENE_DEFAULT_SIZE.height,
  name = getPanoramaSceneDefaultName()
} = {}) {
  return {
    id: _0x3d1b8b,
    type: PANORAMA_SCENE_NODE_TYPE,
    x: x,
    y: y,
    width: width,
    height: height,
    name: name,
    sceneNode: createDefaultPanoramaSceneState()
  };
}
export function createPanorama360NodeData({
  id: _0x435d67,
  x = 0,
  y = 0,
  width = PANORAMA_SCENE_DEFAULT_SIZE.width,
  height = PANORAMA_SCENE_DEFAULT_SIZE.height,
  name = getPanorama360DefaultName()
} = {}) {
  return {
    id: _0x435d67,
    type: PANORAMA_360_NODE_TYPE,
    x: x,
    y: y,
    width: width,
    height: height,
    name: name,
    panorama360Node: createDefaultPanorama360State()
  };
}
export { PANORAMA_SCENE_NODE_TYPE, PANORAMA_SCENE_NODE_ALIASES, PANORAMA_360_NODE_TYPE, PANORAMA_360_NODE_ALIASES, PANORAMA_SCENE_CAMERA_LIMIT, PANORAMA_SCENE_DEFAULT_SIZE, PANORAMA_SCENE_COLLAPSED_MAX_SIZE, PANORAMA_SCENE_DEFAULT_NAME, PANORAMA_360_DEFAULT_NAME, getPanoramaSceneDefaultName, getPanorama360DefaultName, PANORAMA_SCENE_COLOR_TOKENS };
