import { PanoramaScene3DBridge } from "../panoramaSceneNode/scene3dBridge.js";
import { DirectorSceneRuntime } from "./directorSceneRuntime.js";
import { DirectorViewportRuntime } from "./directorViewportRuntime.js";
import { normalizePanoramaSceneState } from "../panoramaSceneNode/sceneNode.js";
import * as ThreeRuntime from "../panoramaSceneNode/threeRuntime.js";
import { clampSceneFocalLength, focalLengthToFov } from "../../core/panoramaSceneMath.js";
import { quaternionToStoryboard3DEuler, resolveStoryboard3DCharacterPose } from "./characterRig.js";
import { STORYBOARD_3D_INSTANCE_BATCH_MIN_COUNT, createStoryboard3DInstanceBatch, disposeStoryboard3DInstanceBatch, findStoryboard3DInstancingTemplate, refreshStoryboard3DInstanceBatchBounds, updateStoryboard3DInstanceTransform } from "./instanceBatching.js";
import { applyStoryboard3DTexturePolicy } from "./texturePolicy.js";
import { readStoryboard3DModelNormalization } from "./modelImport.js";
import { computeStoryboard3DVerticalFov, normalizeStoryboard3DBackgroundCalibration } from "./backgroundCalibration.js";
import { canStoryboard3DObjectUseTransformTool, getStoryboard3DObjectTransformCapabilities } from "./objectTransformCapabilities.js";
const TRANSFORM_TOOLS = new Set(["move", "rotate", "scale"]);
function finiteNumber(_0x49e115, _0x26ecb7 = 0) {
  const _0x424bc9 = Number(_0x49e115);
  if (Number.isFinite(_0x424bc9)) {
    return _0x424bc9;
  } else {
    return _0x26ecb7;
  }
}
function vectorFromArray(_0x127631, _0x2fdf67) {
  const _0x683ead = Array.isArray(_0x127631) ? _0x127631 : [];
  return {
    x: finiteNumber(_0x683ead[0], _0x2fdf67.x),
    y: finiteNumber(_0x683ead[1], _0x2fdf67.y),
    z: finiteNumber(_0x683ead[2], _0x2fdf67.z)
  };
}
function scaleFromArray(_0x5b87f2) {
  const _0x5d8df4 = vectorFromArray(_0x5b87f2, {
    x: 1,
    y: 1,
    z: 1
  });
  return {
    x: Math.max(0.001, _0x5d8df4.x),
    y: Math.max(0.001, _0x5d8df4.y),
    z: Math.max(0.001, _0x5d8df4.z)
  };
}
function transformToBridgePose(_0xd8e99b) {
  return {
    position: vectorFromArray(_0xd8e99b?.position, {
      x: 0,
      y: 0,
      z: 0
    }),
    rotation: vectorFromArray(_0xd8e99b?.rotation, {
      x: 0,
      y: 0,
      z: 0
    }),
    scale: scaleFromArray(_0xd8e99b?.scale)
  };
}
function convexHullXZ(_0x4a39ec) {
  const map = new Map();
  for (const _0x24b8bc of _0x4a39ec || []) {
    const _0x403148 = finiteNumber(_0x24b8bc?.x);
    const _0x287a3e = finiteNumber(_0x24b8bc?.z);
    map.set(_0x403148.toFixed(6) + ":" + _0x287a3e.toFixed(6), {
      x: _0x403148,
      z: _0x287a3e
    });
  }
  const _0x3d1e54 = [...map.values()].sort((_0x390957, _0x1c6e70) => _0x390957.x - _0x1c6e70.x || _0x390957.z - _0x1c6e70.z);
  if (_0x3d1e54.length <= 2) {
    return _0x3d1e54;
  }
  const _0x4ed5f9 = (_0xd1c210, _0x3a0931, _0x453515) => (_0x3a0931.x - _0xd1c210.x) * (_0x453515.z - _0xd1c210.z) - (_0x3a0931.z - _0xd1c210.z) * (_0x453515.x - _0xd1c210.x);
  const _0x204743 = [];
  for (const _0x51ee9f of _0x3d1e54) {
    while (_0x204743.length >= 2 && _0x4ed5f9(_0x204743.at(-2), _0x204743.at(-1), _0x51ee9f) <= 0) {
      _0x204743.pop();
    }
    _0x204743.push(_0x51ee9f);
  }
  const _0x2c990b = [];
  for (let _0x4703f5 = _0x3d1e54.length - 1; _0x4703f5 >= 0; _0x4703f5 -= 1) {
    const _0xa1410c = _0x3d1e54[_0x4703f5];
    while (_0x2c990b.length >= 2 && _0x4ed5f9(_0x2c990b.at(-2), _0x2c990b.at(-1), _0xa1410c) <= 0) {
      _0x2c990b.pop();
    }
    _0x2c990b.push(_0xa1410c);
  }
  _0x204743.pop();
  _0x2c990b.pop();
  return [..._0x204743, ..._0x2c990b];
}
function collectGeometryTopViewPoints(_0x19b506, _0xaae94b) {
  if (!_0x19b506 || !_0xaae94b) {
    return [];
  }
  const position = _0x19b506.attributes?.position;
  if (position?.count > 0) {
    const _0x4f27e3 = [];
    const _0x434530 = Math.max(1, Math.floor(position.count / 384));
    for (let _0x124d25 = 0; _0x124d25 < position.count; _0x124d25 += _0x434530) {
      const matrix4 = new ThreeRuntime.Vector3().fromBufferAttribute(position, _0x124d25).applyMatrix4(_0xaae94b);
      _0x4f27e3.push({
        x: matrix4.x,
        z: matrix4.z
      });
    }
    const _0x3f8586 = position.count - 1;
    if (_0x3f8586 % _0x434530 !== 0) {
      const matrix4 = new ThreeRuntime.Vector3().fromBufferAttribute(position, _0x3f8586).applyMatrix4(_0xaae94b);
      _0x4f27e3.push({
        x: matrix4.x,
        z: matrix4.z
      });
    }
    return _0x4f27e3;
  }
  _0x19b506.computeBoundingBox?.();
  const boundingBox = _0x19b506.boundingBox;
  if (!boundingBox || boundingBox.isEmpty?.()) {
    return [];
  }
  const _0x41cc24 = [];
  for (const _0x5a4bc8 of [boundingBox.min.x, boundingBox.max.x]) {
    for (const _0x34a741 of [boundingBox.min.y, boundingBox.max.y]) {
      for (const _0x458a24 of [boundingBox.min.z, boundingBox.max.z]) {
        const matrix4 = new ThreeRuntime.Vector3(_0x5a4bc8, _0x34a741, _0x458a24).applyMatrix4(_0xaae94b);
        _0x41cc24.push({
          x: matrix4.x,
          z: matrix4.z
        });
      }
    }
  }
  return _0x41cc24;
}
function collectObjectTopViewFootprint(_0x3c15f0) {
  if (!_0x3c15f0 || _0x3c15f0.visible === false || typeof _0x3c15f0.traverse !== "function") {
    return [];
  }
  _0x3c15f0.updateMatrixWorld?.(true);
  const _0x102960 = [];
  _0x3c15f0.traverse(_0x4ea01e => {
    if (!_0x4ea01e?.isMesh || _0x4ea01e.visible === false || !_0x4ea01e.geometry) {
      return;
    }
    _0x4ea01e.updateWorldMatrix?.(true, false);
    _0x102960.push(...collectGeometryTopViewPoints(_0x4ea01e.geometry, _0x4ea01e.matrixWorld));
  });
  return convexHullXZ(_0x102960);
}
function collectInstanceTopViewFootprint(_0x47ab4a, _0x260ed3) {
  const _0x2897e9 = _0x47ab4a?.objectIds?.indexOf?.(_0x260ed3) ?? -1;
  const mesh = _0x47ab4a?.mesh;
  if (_0x2897e9 < 0 || !mesh?.geometry || typeof mesh.getMatrixAt !== "function") {
    return [];
  }
  mesh.updateMatrixWorld?.(true);
  const matrix4 = new ThreeRuntime.Matrix4();
  mesh.getMatrixAt(_0x2897e9, matrix4);
  const _0x1ffdac = mesh.matrixWorld.clone().multiply(matrix4);
  return convexHullXZ(collectGeometryTopViewPoints(mesh.geometry, _0x1ffdac));
}
function createFallbackTopViewFootprint(_0x2da825) {
  const transform = _0x2da825?.transform || {};
  const _0x53eb9c = vectorFromArray(transform.position, {
    x: 0,
    y: 0,
    z: 0
  });
  const _0x4b6c0f = vectorFromArray(transform.rotation, {
    x: 0,
    y: 0,
    z: 0
  });
  const _0x3bcce4 = scaleFromArray(transform.scale);
  const _0x4373e8 = _0x2da825?.type === "character" ? 0.65 : _0x2da825?.type === "light" ? 0.4 : 1;
  const _0x375799 = _0x2da825?.type === "character" ? 0.45 : _0x2da825?.type === "light" ? 0.4 : 1;
  const _0x3a007b = Math.max(0.08, _0x4373e8 * _0x3bcce4.x / 2);
  const _0x201f91 = Math.max(0.08, _0x375799 * _0x3bcce4.z / 2);
  const _0x48dddd = Math.cos(_0x4b6c0f.y);
  const _0x5ca906 = Math.sin(_0x4b6c0f.y);
  return [[-_0x3a007b, -_0x201f91], [_0x3a007b, -_0x201f91], [_0x3a007b, _0x201f91], [-_0x3a007b, _0x201f91]].map(([_0x353105, _0x4fc84f]) => ({
    x: _0x53eb9c.x + _0x353105 * _0x48dddd + _0x4fc84f * _0x5ca906,
    z: _0x53eb9c.z - _0x353105 * _0x5ca906 + _0x4fc84f * _0x48dddd
  }));
}
function cameraToSceneView(_0x5830cb) {
  const _0x50b599 = vectorFromArray(_0x5830cb?.position, {
    x: 5,
    y: 4,
    z: 7
  });
  const _0x3ae2cf = vectorFromArray(_0x5830cb?.target, {
    x: 0,
    y: 1.2,
    z: 0
  });
  const _0x111868 = {
    x: _0x50b599.x - _0x3ae2cf.x,
    y: _0x50b599.y - _0x3ae2cf.y,
    z: _0x50b599.z - _0x3ae2cf.z
  };
  const _0x1cfa70 = Math.max(0.25, Math.hypot(_0x111868.x, _0x111868.y, _0x111868.z));
  return {
    target: _0x3ae2cf,
    orbitYaw: Math.atan2(_0x111868.x, _0x111868.z),
    orbitPitch: Math.asin(Math.max(-1, Math.min(1, _0x111868.y / _0x1cfa70))),
    orbitDistance: _0x1cfa70
  };
}
function resolveScene(_0x49d7e7, _0x5943b0) {
  const _0x311bc5 = Array.isArray(_0x49d7e7?.scenes) ? _0x49d7e7.scenes : [];
  return _0x311bc5.find(_0x5d4def => _0x5d4def.id === _0x5943b0) || _0x311bc5.find(_0x1b81be => _0x1b81be.id === _0x49d7e7?.activeSceneId) || _0x311bc5[0] || null;
}
function resolveActiveShot(_0x189773) {
  const _0xca0b59 = Array.isArray(_0x189773?.shots) ? _0x189773.shots : [];
  return _0xca0b59.find(_0x177baf => _0x177baf.id === _0x189773?.activeShotId) || _0xca0b59[0] || null;
}
function bridgeObjectType(_0x1d9f50) {
  const _0x103757 = _0x1d9f50 && typeof _0x1d9f50 === "object" ? _0x1d9f50 : null;
  const type = _0x103757?.type || _0x1d9f50;
  if (type === "prop") {
    return "cube";
  }
  if (type === "character") {
    return "mannequin";
  }
  if (type === "camera") {
    return "camera";
  }
  if (type === "light" && _0x103757?.lightType !== "ambient") {
    return "cube";
  }
  return null;
}
function disposeOwnedObject3D(_0x20aa12) {
  _0x20aa12?.traverse?.(_0x20028a => {
    _0x20028a.geometry?.dispose?.();
    const _0x86a629 = Array.isArray(_0x20028a.material) ? _0x20028a.material : [_0x20028a.material];
    _0x86a629.filter(Boolean).forEach(_0x3f520b => _0x3f520b.dispose?.());
  });
}
function createImportedModelNormalizationRoot(_0x3b37b9) {
  const storyboard3DModelNormalization = readStoryboard3DModelNormalization(_0x3b37b9);
  const group = new ThreeRuntime.Group();
  group.name = "storyboard3d-model-normalization";
  if (storyboard3DModelNormalization) {
    group.position.set(storyboard3DModelNormalization.translation.x, storyboard3DModelNormalization.translation.y, storyboard3DModelNormalization.translation.z);
    group.scale.setScalar(storyboard3DModelNormalization.uniformScale);
  }
  group.add(_0x3b37b9.clone(true));
  return group;
}
function applyImportedNormalizationToTemplate(_0xa90421, _0x2b6829) {
  const storyboard3DModelNormalization = readStoryboard3DModelNormalization(_0x2b6829);
  if (!_0xa90421 || !storyboard3DModelNormalization) {
    return _0xa90421;
  }
  const _0x13d731 = new ThreeRuntime.Matrix4().compose(new ThreeRuntime.Vector3(storyboard3DModelNormalization.translation.x, storyboard3DModelNormalization.translation.y, storyboard3DModelNormalization.translation.z), new ThreeRuntime.Quaternion(), new ThreeRuntime.Vector3(storyboard3DModelNormalization.uniformScale, storyboard3DModelNormalization.uniformScale, storyboard3DModelNormalization.uniformScale));
  _0xa90421.sourceMatrix.premultiply(_0x13d731);
  return _0xa90421;
}
function createSelection(_0x2b247e, _0x20ec28, _0x5d0eec) {
  const _0x43222a = (Array.isArray(_0x20ec28) ? _0x20ec28 : []).map(_0x1cddae => String(_0x1cddae || "").trim()).filter(Boolean);
  const map = new Map((_0x2b247e?.objects || []).map(_0x404894 => [_0x404894.id, _0x404894]));
  const _0x1b0015 = _0x43222a.map(_0x373b7c => map.get(_0x373b7c)).filter(Boolean).filter(_0xbc6574 => _0xbc6574.visible !== false && _0xbc6574.locked !== true).filter(_0x3a982e => canStoryboard3DObjectUseTransformTool(_0x3a982e, _0x5d0eec)).map(_0xcca52a => ({
    objectType: bridgeObjectType(_0xcca52a),
    objectId: _0xcca52a.id
  })).filter(_0x2532ae => _0x2532ae.objectType);
  const _0x404e34 = _0x1b0015[_0x1b0015.length - 1] || null;
  return {
    selectedObjectType: _0x404e34?.objectType || null,
    selectedObjectId: _0x404e34?.objectId || null,
    selectedObjectIds: _0x404e34 ? _0x1b0015.filter(_0x1c66e5 => _0x1c66e5.objectType === _0x404e34.objectType).map(_0x43aadd => _0x43aadd.objectId) : [],
    selectedObjects: _0x1b0015,
    selectedGroupId: null
  };
}
function mapSceneObjects(_0x54ac6b) {
  const _0x3cbfc6 = (Array.isArray(_0x54ac6b?.objects) ? _0x54ac6b.objects : []).filter(_0x4d7246 => _0x4d7246?.visible !== false);
  const _0x143182 = [];
  const _0x20f33c = [];
  const _0x1ab2d7 = [];
  _0x3cbfc6.forEach((_0x20e055, _0x4f76d9) => {
    const _0x110ce3 = transformToBridgePose(_0x20e055.transform);
    if (_0x20e055.type === "prop") {
      _0x20f33c.push({
        id: _0x20e055.id,
        assetId: _0x20e055.assetId,
        colorKey: _0x20e055.tint || undefined,
        ..._0x110ce3
      });
      return;
    }
    if (_0x20e055.type === "light" && _0x20e055.lightType !== "ambient") {
      _0x20f33c.push({
        id: _0x20e055.id,
        colorKey: _0x20e055.color || undefined,
        ..._0x110ce3
      });
      return;
    }
    if (_0x20e055.type === "character") {
      const _0x128349 = _0x20e055.bodyPresetId === "female" ? "adult-female" : _0x20e055.bodyPresetId === "male" ? "adult-male" : _0x20e055.bodyPresetId;
      const storyboard3DCharacterPose = resolveStoryboard3DCharacterPose({
        ..._0x20e055,
        bodyPresetId: _0x128349
      });
      const _0x558bfb = Object.fromEntries(Object.entries(storyboard3DCharacterPose.boneOverrides || {}).map(([_0x2c050a, _0x24aa98]) => [_0x2c050a, quaternionToStoryboard3DEuler(_0x24aa98)]));
      _0x143182.push({
        id: _0x20e055.id,
        bodyPresetId: storyboard3DCharacterPose.state.bodyPresetId,
        colorKey: _0x20e055.colorKey || "blue",
        characterStyle: _0x20e055.characterStyle === "anatomical" ? "anatomical" : "articulated",
        bodyProfile: storyboard3DCharacterPose.body,
        gender: storyboard3DCharacterPose.body?.gender === "female" ? "female" : "male",
        poseId: storyboard3DCharacterPose.action?.poseId || undefined,
        bonePose: {
          ...(storyboard3DCharacterPose.baseBones || {}),
          ...(storyboard3DCharacterPose.handRotations || {}),
          ..._0x558bfb
        },
        ..._0x110ce3
      });
      return;
    }
    if (_0x20e055.type === "camera") {
      _0x1ab2d7.push({
        id: _0x20e055.id,
        slot: _0x4f76d9 + 1,
        name: _0x20e055.name,
        position: _0x110ce3.position,
        rotation: _0x110ce3.rotation,
        focalLength: _0x20e055.focalLength
      });
    }
  });
  return {
    mannequins: _0x143182,
    cubes: _0x20f33c,
    cameras: _0x1ab2d7
  };
}
export function adaptStoryboard3DSceneToDirectorState({
  project: _0x130f75,
  sceneId: _0x46a8e3,
  selectedObjectIds = [],
  activeTool = "select"
} = {}) {
  const scene = resolveScene(_0x130f75, _0x46a8e3);
  if (!scene) {
    return null;
  }
  const activeShot = resolveActiveShot(scene);
  const _0x45f369 = TRANSFORM_TOOLS.has(activeTool) ? activeTool : "move";
  const _0x22ed9b = mapSceneObjects(scene);
  const _0x382cf9 = {
    version: 2,
    mode: "scene",
    environmentMode: scene.environment?.type === "outdoor" ? "day" : "night",
    viewport: {
      activeView: "default",
      activeCameraId: null,
      sceneView: cameraToSceneView(activeShot?.camera)
    },
    panorama: {
      imageUrl: null,
      isLoaded: false
    },
    ..._0x22ed9b,
    selection: createSelection(scene, selectedObjectIds, activeTool),
    groups: [],
    ui: {
      mouseTool: "navigate",
      transformTool: _0x45f369,
      activeTool: _0x45f369,
      transformSpace: "world",
      snapEnabled: false,
      groundLock: false,
      uniformScale: false,
      isEditing: true,
      showOutline: scene.environment?.showOutline !== false
    }
  };
  const panoramaSceneState = normalizePanoramaSceneState(_0x382cf9);
  return {
    scene: scene,
    activeShot: activeShot,
    state: panoramaSceneState,
    focalLength: finiteNumber(activeShot?.camera?.focalLength, 35),
    unsupportedObjectIds: (scene.objects || []).filter(_0x5a7f22 => !bridgeObjectType(_0x5a7f22) && !["camera", "light"].includes(_0x5a7f22.type)).map(_0x528d51 => _0x528d51.id)
  };
}
export class Storyboard3DSceneRuntime {
  constructor({
    container: _0x279895,
    bridgeFactory: _0x36332a,
    importedModelResolver: _0x14d8a9,
    onVisualChange: _0x53e38e
  } = {}) {
    if (!_0x279895) {
      throw new TypeError("Storyboard3DSceneRuntime requires a container");
    }
    const _0x453da4 = typeof _0x36332a === "function" ? _0x36332a : _0x545f06 => new PanoramaScene3DBridge(_0x545f06);
    this.bridge = _0x453da4({
      container: _0x279895
    });
    this.directorScene = new DirectorSceneRuntime(this);
    if (!this.bridge || typeof this.bridge.sync !== "function") {
      throw new TypeError("Storyboard3DSceneRuntime requires a compatible scene bridge");
    }
    this.project = null;
    this.container = _0x279895;
    this.importedModelResolver = typeof _0x14d8a9 === "function" ? _0x14d8a9 : null;
    this.onVisualChange = typeof _0x53e38e === "function" ? _0x53e38e : null;
    this.importedModelRoots = new Map();
    this.importedModelVisuals = new Map();
    this.importedInstanceBatches = new Map();
    this.importedInstanceByObjectId = new Map();
    this.lightRoots = new Map();
    this.viewOverrides = new Map();
    this.viewportFocalLengthOverride = null;
    this.viewProjection = {
      type: "perspective",
      options: null
    };
    this.viewportUIPatch = {};
    this.backgroundTexture = null;
    this.backgroundTextureUrl = "";
    this.backgroundTextureToken = 0;
    this.backgroundCameraLockApplied = false;
    this.characterAnimationFrame = null;
    this.timelinePreviewObjectIds = new Set();
    this.sceneId = null;
    this.selectedObjectIds = [];
    this.activeTool = "select";
    this.adapted = null;
    this.disposed = false;
  }
  sync({
    project: _0x1e8603,
    sceneId: _0x58d5ca,
    selectedObjectIds: _0x2960e9,
    activeTool: _0x31799a
  } = {}) {
    if (this.disposed) {
      throw new Error("Storyboard3DSceneRuntime has been disposed");
    }
    if (_0x1e8603 !== undefined) {
      this.project = _0x1e8603;
    }
    if (_0x58d5ca !== undefined) {
      this.sceneId = _0x58d5ca;
    }
    if (_0x2960e9 !== undefined) {
      this.selectedObjectIds = [..._0x2960e9];
    }
    if (_0x31799a !== undefined) {
      this.activeTool = _0x31799a;
    }
    const id = this.adapted?.scene?.id || null;
    const id2 = this.adapted?.activeShot?.id || null;
    this.adapted = adaptStoryboard3DSceneToDirectorState({
      project: this.project,
      sceneId: this.sceneId,
      selectedObjectIds: this.selectedObjectIds,
      activeTool: this.activeTool
    });
    if (!this.adapted) {
      return null;
    }
    if (id && id !== this.adapted.scene.id || id2 && id2 !== this.adapted.activeShot?.id) {
      this.viewportFocalLengthOverride = null;
    }
    if (id === this.adapted.scene.id && id2 && id2 !== this.adapted.activeShot?.id) {
      this.viewOverrides.delete(this.adapted.scene.id);
    }
    const _0x3f7400 = this.viewOverrides.get(this.adapted.scene.id);
    if (_0x3f7400) {
      this.adapted.state.viewport.sceneView = structuredClone(_0x3f7400);
    }
    this.adapted.state.ui = {
      ...this.adapted.state.ui,
      ...this.viewportUIPatch
    };
    this.bridge.setDefaultSceneFocalLength?.(this.viewportFocalLengthOverride ?? this.adapted.focalLength);
    this.bridge.setGridVisible?.(this.adapted.scene.environment?.showGrid !== false);
    this.directorScene.prepareMaterials();
    this.bridge.sync(this.adapted.state);
    this._syncBackgroundCameraLock();
    if (this.bridge.renderer?.shadowMap) {
      this.bridge.renderer.shadowMap.enabled = this.adapted.scene.environment?.enableShadows !== false;
    }
    this._syncImportedModels();
    this._syncSceneLights();
    this._syncFlatBackground();
    this._syncCharacterAnimation();
    this.directorScene.sync();
    this._notifyVisualChange("sync");
    return this.getSnapshot();
  }
  _notifyVisualChange(_0x326ff7) {
    if (["set-selection", "set-active-tool"].includes(_0x326ff7)) {
      this.directorScene?.sync();
    }
    this.onVisualChange?.({
      reason: String(_0x326ff7 || "visual-change")
    });
  }
  _applyImportedModelTransform(_0x490853, _0xdc191a) {
    const _0x15a012 = transformToBridgePose(_0xdc191a);
    _0x490853?.position?.set?.(_0x15a012.position.x, _0x15a012.position.y, _0x15a012.position.z);
    _0x490853?.rotation?.set?.(_0x15a012.rotation.x, _0x15a012.rotation.y, _0x15a012.rotation.z);
    _0x490853?.scale?.set?.(_0x15a012.scale.x, _0x15a012.scale.y, _0x15a012.scale.z);
    _0x490853?.updateMatrixWorld?.(true);
  }
  _clearImportedModels() {
    const set = new Set([...this.importedModelRoots.keys(), ...this.importedInstanceByObjectId.keys(), ...this.importedModelVisuals.keys()]);
    set.forEach(_0x4b7d93 => {
      this.bridge.clearObjectVisualOverride?.("cube", _0x4b7d93);
    });
    for (const _0x4d04f2 of this.importedModelRoots.values()) {
      this.bridge.scene?.remove?.(_0x4d04f2);
      (_0x4d04f2.userData?.storyboardOwnedMaterials || []).forEach(_0x5293da => _0x5293da?.dispose?.());
    }
    this.importedModelRoots.clear();
    this.importedModelVisuals.clear();
    for (const _0x1ee340 of this.importedInstanceBatches.values()) {
      this.bridge.scene?.remove?.(_0x1ee340.mesh);
      disposeStoryboard3DInstanceBatch(_0x1ee340);
    }
    this.importedInstanceBatches.clear();
    this.importedInstanceByObjectId.clear();
  }
  _clearSceneLights() {
    for (const [_0x338dd5, _0x26795f] of this.lightRoots) {
      this.bridge.clearObjectVisualOverride?.("cube", _0x338dd5);
      this.bridge.scene?.remove?.(_0x26795f);
      disposeOwnedObject3D(_0x26795f);
    }
    this.lightRoots.clear();
  }
  _syncSceneLights() {
    this._clearSceneLights();
    if (!this.bridge.scene) {
      return;
    }
    for (const _0x34edfd of this.adapted?.scene?.objects || []) {
      if (_0x34edfd.type !== "light" || _0x34edfd.visible === false) {
        continue;
      }
      const color = _0x34edfd.color || 16777215;
      const _0x34049e = Math.max(0, Number(_0x34edfd.intensity) || 0);
      let _0x4efd19;
      if (_0x34edfd.lightType === "ambient") {
        _0x4efd19 = new ThreeRuntime.AmbientLight(color, _0x34049e);
      } else if (_0x34edfd.lightType === "point") {
        _0x4efd19 = new ThreeRuntime.PointLight(color, _0x34049e, Number(_0x34edfd.distance) || 0, Number(_0x34edfd.decay) || 2);
      } else if (_0x34edfd.lightType === "spot") {
        _0x4efd19 = new ThreeRuntime.SpotLight(color, _0x34049e, Number(_0x34edfd.distance) || 0, Number(_0x34edfd.angle) || Math.PI / 6);
      } else {
        _0x4efd19 = new ThreeRuntime.DirectionalLight(color, _0x34049e);
      }
      _0x4efd19.castShadow = _0x34edfd.castShadow === true;
      const group = new ThreeRuntime.Group();
      group.name = "storyboard3d-light-" + _0x34edfd.id;
      group.userData.storyboardObjectId = _0x34edfd.id;
      group.add(_0x4efd19);
      if (_0x34edfd.lightType === "directional" || _0x34edfd.lightType === "spot" || !_0x34edfd.lightType) {
        const object3D = new ThreeRuntime.Object3D();
        object3D.position.set(0, 0, -1);
        group.add(object3D);
        _0x4efd19.target = object3D;
      }
      if (_0x34edfd.lightType !== "ambient") {
        const mesh = new ThreeRuntime.Mesh(new ThreeRuntime.SphereGeometry(0.12, 12, 8), new ThreeRuntime.MeshBasicMaterial({
          color: color
        }));
        mesh.userData.storyboardObjectId = _0x34edfd.id;
        group.add(mesh);
      }
      this._applyImportedModelTransform(group, _0x34edfd.transform);
      this.bridge.scene.add(group);
      this.lightRoots.set(_0x34edfd.id, group);
      if (_0x34edfd.lightType !== "ambient") {
        this.bridge.setObjectVisualOverride?.("cube", _0x34edfd.id, {
          group: group
        });
        const _0x5be39e = this.bridge._cubeMap?.get?.(_0x34edfd.id);
        if (_0x5be39e?.group) {
          _0x5be39e.group.visible = false;
        }
      }
    }
    this.bridge.requestRender?.();
  }
  _syncBackgroundCameraLock() {
    const storyboard3DBackgroundCalibration = normalizeStoryboard3DBackgroundCalibration(this.adapted?.scene?.background);
    if (storyboard3DBackgroundCalibration.lockedCamera && storyboard3DBackgroundCalibration.lockedCameraSnapshot) {
      const _0x2dadd3 = this.bridge.renderer?.getSize?.(new ThreeRuntime.Vector2());
      const _0x31e565 = Math.max(0.1, Number(_0x2dadd3?.x) / Math.max(1, Number(_0x2dadd3?.y)) || storyboard3DBackgroundCalibration.imageWidth / Math.max(1, storyboard3DBackgroundCalibration.imageHeight) || 16 / 9);
      this.previewCamera({
        ...storyboard3DBackgroundCalibration.lockedCameraSnapshot,
        fov: computeStoryboard3DVerticalFov(storyboard3DBackgroundCalibration.horizontalFov, _0x31e565)
      });
      this.backgroundCameraLockApplied = true;
      return true;
    }
    if (this.backgroundCameraLockApplied) {
      this.bridge.clearDraftView?.();
      this.backgroundCameraLockApplied = false;
    }
    return false;
  }
  _syncFlatBackground() {
    const background = this.adapted?.scene?.background;
    const _0x2c1a28 = String(background?.imageUrl || "").trim();
    this.bridge.setGroundFillVisible?.(!_0x2c1a28);
    if (!_0x2c1a28) {
      this.backgroundTextureToken += 1;
      if (this.bridge.scene?.background === this.backgroundTexture) {
        this.bridge.scene.background = null;
      }
      this.backgroundTexture?.dispose?.();
      this.backgroundTexture = null;
      this.backgroundTextureUrl = "";
      return;
    }
    const _0x58f852 = _0x349db1 => {
      const _0x1c6102 = Math.max(0.1, Math.min(10, Number(background.imageScale) || 1));
      const _0x15a1e6 = Math.max(1, Number(this.adapted?.focalLength) || 35);
      const _0xda44cb = Math.atan(36 / (_0x15a1e6 * 2)) * 2 * 180 / Math.PI;
      const _0x564af2 = this.bridge.renderer?.getSize?.(new ThreeRuntime.Vector2());
      const _0x5bd723 = Math.max(0.1, Number(_0x564af2?.x) / Math.max(1, Number(_0x564af2?.y)) || 16 / 9);
      const _0x201861 = Math.atan(Math.tan(_0xda44cb * Math.PI / 360) / _0x5bd723) * 2 * 180 / Math.PI;
      const lockedCameraSnapshot = background.lockedCamera === true && background.lockedCameraSnapshot;
      const _0x43e032 = Math.max(0.01, Math.min(10, lockedCameraSnapshot ? 1 / _0x1c6102 : _0xda44cb / Math.max(1, Number(background.horizontalFov) || 60) / _0x1c6102));
      const _0x82cdd8 = Math.max(0.01, Math.min(10, lockedCameraSnapshot ? 1 / _0x1c6102 : _0x201861 / Math.max(1, Number(background.verticalFov) || _0x201861) / _0x1c6102));
      const _0x1f67b2 = Array.isArray(background.vanishingPoint) ? background.vanishingPoint : [0.5, 0.5];
      const _0x3c293d = Array.isArray(background.imageOffset) ? background.imageOffset : [0, 0];
      _0x349db1.repeat?.set?.(_0x43e032, _0x82cdd8);
      _0x349db1.offset?.set?.(0.5 - _0x43e032 / 2 + (Number(_0x3c293d[0]) || 0) + (lockedCameraSnapshot ? 0 : 0.5 - (Number(_0x1f67b2[0]) || 0.5)), 0.5 - _0x82cdd8 / 2 + (Number(_0x3c293d[1]) || 0) + (lockedCameraSnapshot ? 0 : 0.5 - (Number(background.horizonY) || 0.5)));
      _0x349db1.needsUpdate = true;
      this.bridge.scene.background = _0x349db1;
      this.bridge.requestRender?.();
    };
    if (_0x2c1a28 === this.backgroundTextureUrl && this.backgroundTexture) {
      _0x58f852(this.backgroundTexture);
      return;
    }
    const _0x563659 = ++this.backgroundTextureToken;
    const textureLoader = new ThreeRuntime.TextureLoader();
    textureLoader.setCrossOrigin?.("anonymous");
    textureLoader.load(_0x2c1a28, _0x3d204e => {
      applyStoryboard3DTexturePolicy({
        background: _0x3d204e
      }, {
        renderer: this.bridge.renderer
      }).catch(() => null).then(() => {
        if (_0x563659 !== this.backgroundTextureToken || this.disposed) {
          _0x3d204e.dispose?.();
          return;
        }
        this.backgroundTexture?.dispose?.();
        this.backgroundTexture = _0x3d204e;
        this.backgroundTextureUrl = _0x2c1a28;
        _0x58f852(_0x3d204e);
      });
    }, undefined, () => {
      if (_0x563659 === this.backgroundTextureToken) {
        this.backgroundTextureUrl = "";
        this.bridge.setGroundFillVisible?.(true);
      }
    });
  }
  _stopCharacterAnimation() {
    if (this.characterAnimationFrame != null) {
      globalThis.cancelAnimationFrame?.(this.characterAnimationFrame);
      this.characterAnimationFrame = null;
    }
    for (const _0x32f547 of this.adapted?.scene?.objects || []) {
      if (_0x32f547.type === "character") {
        this.bridge.clearDraftMannequinBonePose?.(_0x32f547.id);
      }
    }
  }
  _syncCharacterAnimation() {
    this._stopCharacterAnimation();
    if (this.timelinePreviewActive) {
      return;
    }
    const _0x4e4580 = (this.adapted?.scene?.objects || []).filter(_0x41d2dc => _0x41d2dc.type === "character" && _0x41d2dc.actionPlaying === true);
    if (_0x4e4580.length === 0 || typeof globalThis.requestAnimationFrame !== "function") {
      return;
    }
    const _0x10a688 = globalThis.performance?.now?.() || Date.now();
    const _0xdd1a99 = _0x18633d => {
      if (this.disposed) {
        return;
      }
      const _0x4f2b48 = Math.max(0, ((Number(_0x18633d) || Date.now()) - _0x10a688) / 1000);
      for (const _0x15adef of _0x4e4580) {
        const storyboard3DCharacterPose = resolveStoryboard3DCharacterPose({
          ..._0x15adef,
          actionTime: (Number(_0x15adef.actionTime) || 0) + _0x4f2b48
        });
        const _0x347f7c = Object.fromEntries(Object.entries(storyboard3DCharacterPose.boneOverrides || {}).map(([_0x24a97e, _0x27f115]) => [_0x24a97e, quaternionToStoryboard3DEuler(_0x27f115)]));
        this.bridge.setDraftMannequinBonePose?.(_0x15adef.id, {
          ...(storyboard3DCharacterPose.baseBones || {}),
          ...(storyboard3DCharacterPose.handRotations || {}),
          ..._0x347f7c
        });
      }
      this.bridge.requestRender?.();
      this.characterAnimationFrame = globalThis.requestAnimationFrame(_0xdd1a99);
    };
    this.characterAnimationFrame = globalThis.requestAnimationFrame(_0xdd1a99);
  }
  _syncImportedModels() {
    this._clearImportedModels();
    if (!this.importedModelResolver || !this.bridge.scene) {
      return;
    }
    const _0x35c5a9 = (this.adapted?.scene?.objects || []).filter(_0x5b1b0b => _0x5b1b0b.type === "prop" && _0x5b1b0b.visible !== false);
    const map = new Map();
    _0x35c5a9.forEach(_0x39b7d2 => {
      const _0x5938e7 = [_0x39b7d2.assetId, _0x39b7d2.tint || "", _0x39b7d2.castShadow !== false ? "cast" : "no-cast", _0x39b7d2.receiveShadow !== false ? "receive" : "no-receive"].join("|");
      if (!map.has(_0x5938e7)) {
        map.set(_0x5938e7, []);
      }
      map.get(_0x5938e7).push(_0x39b7d2);
    });
    const set = new Set();
    for (const [_0x120a86, _0x48bcab] of map) {
      if (_0x48bcab.length < STORYBOARD_3D_INSTANCE_BATCH_MIN_COUNT) {
        continue;
      }
      const _0x2529ed = this.importedModelResolver(_0x48bcab[0].assetId);
      const importedNormalizationToTemplate = applyImportedNormalizationToTemplate(findStoryboard3DInstancingTemplate(_0x2529ed), _0x2529ed);
      if (!importedNormalizationToTemplate) {
        continue;
      }
      const storyboard3DInstanceBatch = createStoryboard3DInstanceBatch({
        template: importedNormalizationToTemplate,
        objects: _0x48bcab,
        tint: _0x48bcab[0].tint || "",
        castShadow: _0x48bcab[0].castShadow !== false,
        receiveShadow: _0x48bcab[0].receiveShadow !== false
      });
      storyboard3DInstanceBatch.mesh.name = "storyboard3d-instances-" + _0x48bcab[0].assetId;
      this.bridge.scene.add(storyboard3DInstanceBatch.mesh);
      this.importedInstanceBatches.set(_0x120a86, storyboard3DInstanceBatch);
      _0x48bcab.forEach(_0x348b95 => {
        set.add(_0x348b95.id);
        this.importedInstanceByObjectId.set(_0x348b95.id, storyboard3DInstanceBatch);
        this._syncImportedInstanceVisual(_0x348b95, storyboard3DInstanceBatch, _0x348b95.transform);
        const _0x3da4fb = this.bridge._cubeMap?.get?.(_0x348b95.id);
        if (_0x3da4fb?.group) {
          _0x3da4fb.group.visible = false;
        }
      });
    }
    for (const _0x4b1e9e of _0x35c5a9) {
      if (set.has(_0x4b1e9e.id)) {
        continue;
      }
      const _0x5a3692 = this.importedModelResolver(_0x4b1e9e.assetId);
      if (!_0x5a3692?.clone) {
        continue;
      }
      const group = new ThreeRuntime.Group();
      group.name = "storyboard3d-imported-" + _0x4b1e9e.id;
      group.userData = {
        ...(group.userData || {}),
        storyboardObjectId: _0x4b1e9e.id
      };
      group.add(createImportedModelNormalizationRoot(_0x5a3692));
      const _0x2b145d = [];
      group.traverse?.(_0x39872e => {
        if (!_0x39872e?.isMesh) {
          return;
        }
        _0x39872e.castShadow = _0x4b1e9e.castShadow !== false;
        _0x39872e.receiveShadow = _0x4b1e9e.receiveShadow !== false;
        if (!_0x4b1e9e.tint || !_0x39872e.material) {
          return;
        }
        const _0x8a2cbf = Array.isArray(_0x39872e.material) ? _0x39872e.material : [_0x39872e.material];
        const _0x12e795 = _0x8a2cbf.map(_0x365c23 => {
          const _0x1ffa32 = _0x365c23?.clone?.() || _0x365c23;
          if (_0x1ffa32 !== _0x365c23) {
            _0x2b145d.push(_0x1ffa32);
          }
          _0x1ffa32?.color?.set?.(_0x4b1e9e.tint);
          return _0x1ffa32;
        });
        _0x39872e.material = Array.isArray(_0x39872e.material) ? _0x12e795 : _0x12e795[0];
      });
      group.userData.storyboardOwnedMaterials = _0x2b145d;
      this._applyImportedModelTransform(group, _0x4b1e9e.transform);
      this.bridge.scene.add(group);
      this.importedModelRoots.set(_0x4b1e9e.id, group);
      this.bridge.setObjectVisualOverride?.("cube", _0x4b1e9e.id, {
        group: group
      });
      const _0xf00471 = this.bridge._cubeMap?.get?.(_0x4b1e9e.id);
      if (_0xf00471?.group) {
        _0xf00471.group.visible = false;
      }
    }
    this.bridge.requestRender?.();
  }
  _syncImportedInstanceVisual(_0x531415, _0x444cc0, _0x4609fd) {
    const geometry = _0x444cc0?.mesh?.geometry;
    if (!_0x531415?.id || !geometry || !_0x444cc0?.mesh?.getMatrixAt) {
      return;
    }
    geometry.computeBoundingBox?.();
    if (!geometry.boundingBox || geometry.boundingBox.isEmpty()) {
      return;
    }
    let _0x239ec7 = this.importedModelVisuals.get(_0x531415.id);
    if (!_0x239ec7) {
      _0x239ec7 = {
        group: new ThreeRuntime.Group(),
        boundsBox: new ThreeRuntime.Box3()
      };
      this.importedModelVisuals.set(_0x531415.id, _0x239ec7);
    }
    this._applyImportedModelTransform(_0x239ec7.group, _0x4609fd);
    const _0x168cae = _0x444cc0.objectIds.indexOf(_0x531415.id);
    if (_0x168cae < 0) {
      return;
    }
    const matrix4 = new ThreeRuntime.Matrix4();
    _0x444cc0.mesh.getMatrixAt(_0x168cae, matrix4);
    _0x444cc0.mesh.updateMatrixWorld?.(true);
    const _0x400a58 = _0x444cc0.mesh.matrixWorld.clone().multiply(matrix4);
    _0x239ec7.boundsBox.copy(geometry.boundingBox).applyMatrix4(_0x400a58);
    this.bridge.setObjectVisualOverride?.("cube", _0x531415.id, _0x239ec7);
  }
  _pickImportedModel(_0x216111, _0x479242) {
    if (this.importedModelRoots.size === 0 && this.importedInstanceBatches.size === 0 && this.lightRoots.size === 0) {
      return null;
    }
    if (!this.bridge.camera) {
      return null;
    }
    const _0x2d0f7d = this.bridge.renderer?.domElement?.getBoundingClientRect?.() || this.container?.getBoundingClientRect?.();
    if (!_0x2d0f7d?.width || !_0x2d0f7d?.height) {
      return null;
    }
    const raycaster = new ThreeRuntime.Raycaster();
    raycaster.setFromCamera({
      x: (_0x216111 - _0x2d0f7d.left) / _0x2d0f7d.width * 2 - 1,
      y: -((_0x479242 - _0x2d0f7d.top) / _0x2d0f7d.height) * 2 + 1
    }, this.bridge.camera);
    let _0x135443 = null;
    for (const [_0x1186a9, _0x36c1ef] of [...this.importedModelRoots, ...this.lightRoots]) {
      const _0x34ac9d = raycaster.intersectObject(_0x36c1ef, true)[0];
      if (_0x34ac9d && (!_0x135443 || _0x34ac9d.distance < _0x135443.distance)) {
        _0x135443 = {
          ..._0x34ac9d,
          objectId: _0x1186a9
        };
      }
    }
    for (const _0x300e07 of this.importedInstanceBatches.values()) {
      const _0x4ea42e = raycaster.intersectObject(_0x300e07.mesh, false)[0];
      const _0x5ed369 = Number.isInteger(_0x4ea42e?.instanceId) ? _0x300e07.objectIds[_0x4ea42e.instanceId] : null;
      if (_0x5ed369 && (!_0x135443 || _0x4ea42e.distance < _0x135443.distance)) {
        _0x135443 = {
          ..._0x4ea42e,
          objectId: _0x5ed369
        };
      }
    }
    if (_0x135443) {
      return {
        objectType: "cube",
        objectId: _0x135443.objectId,
        point: _0x135443.point,
        distance: _0x135443.distance
      };
    } else {
      return null;
    }
  }
  _syncInteractionState(_0xec4f58) {
    if (!this.adapted) {
      return this.sync();
    }
    const _0x22715e = TRANSFORM_TOOLS.has(this.activeTool) ? this.activeTool : "move";
    this.adapted = {
      ...this.adapted,
      state: {
        ...this.adapted.state,
        selection: createSelection(this.adapted.scene, this.selectedObjectIds, this.activeTool),
        ui: {
          ...this.adapted.state.ui,
          transformTool: _0x22715e,
          activeTool: _0x22715e
        }
      }
    };
    this.directorScene.prepareMaterials();
    this.bridge.sync(this.adapted.state);
    this._notifyVisualChange(_0xec4f58);
    return this.getSnapshot();
  }
  setSelection(_0x48f595) {
    this.selectedObjectIds = Array.isArray(_0x48f595) ? [..._0x48f595] : [];
    return this._syncInteractionState("set-selection");
  }
  setActiveTool(_0x52428d) {
    this.activeTool = _0x52428d;
    return this._syncInteractionState("set-active-tool");
  }
  pick(_0x2aabf7, _0x527fec) {
    const _0x497747 = this._pickImportedModel(_0x2aabf7, _0x527fec);
    const _0x5f5215 = this.bridge.pick?.(_0x2aabf7, _0x527fec) || null;
    const _0x1b7a7d = _0x5f5215?.point && this.bridge.camera?.position ? this.bridge.camera.position.distanceTo?.(_0x5f5215.point) : Number.POSITIVE_INFINITY;
    const _0x36935a = _0x497747 && _0x497747.distance <= _0x1b7a7d ? _0x497747 : _0x5f5215 || _0x497747;
    if (!_0x36935a) {
      return null;
    }
    const _0x1c5bef = this.adapted?.scene?.objects?.find(_0xeccbfd => _0xeccbfd.id === _0x36935a.objectId);
    if (!_0x1c5bef || _0x1c5bef.visible === false || _0x1c5bef.locked === true) {
      return null;
    }
    return {
      ..._0x36935a,
      storyboardObjectId: _0x1c5bef.id,
      storyboardObjectType: _0x1c5bef.type
    };
  }
  pickObjectsInRect(_0x437d51) {
    const _0x4ef1f5 = this.bridge.pickObjectsInRect?.(_0x437d51) || [];
    const set = new Set((this.adapted?.scene?.objects || []).filter(_0x25f300 => _0x25f300.visible !== false && _0x25f300.locked !== true).map(_0x3d992e => _0x3d992e.id));
    return _0x4ef1f5.filter(_0x31e734 => set.has(_0x31e734.objectId));
  }
  resolveDollyAnchor(_0x4fbabe, _0x1006b3) {
    return this.bridge.resolveDollyAnchor?.(_0x4fbabe, _0x1006b3) || null;
  }
  resolveGroundPosition(_0x57095a, _0x4b76f3, _0x3ca1e7 = 0) {
    const camera = this.bridge.camera;
    const _0x421768 = this.bridge.renderer?.domElement?.getBoundingClientRect?.() || this.container?.getBoundingClientRect?.();
    if (!camera || !_0x421768?.width || !_0x421768?.height) {
      return null;
    }
    camera.updateMatrixWorld?.();
    const raycaster = new ThreeRuntime.Raycaster();
    raycaster.setFromCamera({
      x: (finiteNumber(_0x57095a) - _0x421768.left) / _0x421768.width * 2 - 1,
      y: -((finiteNumber(_0x4b76f3) - _0x421768.top) / _0x421768.height) * 2 + 1
    }, camera);
    const vector3 = new ThreeRuntime.Vector3();
    const plane = new ThreeRuntime.Plane(new ThreeRuntime.Vector3(0, 1, 0), -finiteNumber(_0x3ca1e7));
    if (!raycaster.ray.intersectPlane(plane, vector3)) {
      return null;
    }
    if (vector3.distanceTo(camera.position) > 10000) {
      return null;
    }
    return [vector3.x, finiteNumber(_0x3ca1e7), vector3.z];
  }
  resolveViewportGroundPosition(_0xa3ccc2 = 0) {
    const _0x52de45 = this.bridge.renderer?.domElement?.getBoundingClientRect?.() || this.container?.getBoundingClientRect?.();
    if (!_0x52de45?.width || !_0x52de45?.height) {
      return null;
    }
    return this.resolveGroundPosition(_0x52de45.left + _0x52de45.width / 2, _0x52de45.top + _0x52de45.height / 2, _0xa3ccc2);
  }
  resolveObjectGroundPosition(_0x1011df) {
    const _0x3053db = this.adapted?.scene?.objects?.find(_0x1e4b3c => _0x1e4b3c.id === _0x1011df);
    if (!_0x3053db || !getStoryboard3DObjectTransformCapabilities(_0x3053db).groundSnap) {
      return null;
    }
    const _0x38911d = this.importedModelVisuals.get(_0x3053db.id);
    const _0xab705b = this.importedModelRoots.get(_0x3053db.id);
    const _0x5c3700 = _0x3053db.type === "character" ? this.bridge._mannequinMap?.get?.(_0x3053db.id) : this.bridge._cubeMap?.get?.(_0x3053db.id);
    let _0x9b2431 = _0x38911d?.boundsBox?.isBox3 && !_0x38911d.boundsBox.isEmpty() ? _0x38911d.boundsBox.clone() : null;
    const proxyRoot = _0xab705b || _0x5c3700?.proxyRoot || _0x5c3700?.group;
    if (!_0x9b2431 && proxyRoot) {
      proxyRoot.updateMatrixWorld?.(true);
      const _0x3483ec = new ThreeRuntime.Box3().setFromObject(proxyRoot);
      if (!_0x3483ec.isEmpty()) {
        _0x9b2431 = _0x3483ec;
      }
    }
    if (!_0x9b2431 || !Number.isFinite(_0x9b2431.min.y)) {
      return null;
    }
    const _0x5ae13a = finiteNumber(_0x3053db.transform?.position?.[1]);
    return _0x5ae13a - _0x9b2431.min.y;
  }
  resolveObjectGroundPositions(_0x39169f) {
    return Object.fromEntries((Array.isArray(_0x39169f) ? _0x39169f : []).map(_0x4ce15c => [_0x4ce15c, this.resolveObjectGroundPosition(_0x4ce15c)]).filter(([, _0x2d7450]) => Number.isFinite(_0x2d7450)));
  }
  previewObjectTransform(_0x43a074, _0x2f17e3) {
    return this.previewObjectTransforms({
      [_0x43a074]: _0x2f17e3
    });
  }
  previewTimelineSample(_0x566a11) {
    if (!_0x566a11) {
      return false;
    }
    if (!this.timelinePreviewActive) {
      this._stopCharacterAnimation();
    }
    this.timelinePreviewActive = true;
    if (_0x566a11.camera) {
      this.previewCamera(_0x566a11.camera);
    }
    const set = new Set(Object.keys(_0x566a11.objectTransforms || {}));
    for (const _0x941f0f of this.timelinePreviewObjectIds) {
      if (!set.has(_0x941f0f)) {
        this.clearObjectTransformPreview(_0x941f0f);
      }
    }
    this.timelinePreviewObjectIds = set;
    this.previewObjectTransforms(_0x566a11.objectTransforms || {}, {
      includeLocked: true
    });
    for (const _0x4989d6 of this.adapted?.scene?.objects || []) {
      if (_0x4989d6.type !== "character") {
        continue;
      }
      const storyboard3DCharacterPose = resolveStoryboard3DCharacterPose({
        ..._0x4989d6,
        ..._0x566a11.characterActions?.[_0x4989d6.id]
      });
      this.bridge.setDraftMannequinBonePose?.(_0x4989d6.id, {
        ...storyboard3DCharacterPose.baseBones,
        ...storyboard3DCharacterPose.handRotations,
        ...Object.fromEntries(Object.entries(storyboard3DCharacterPose.boneOverrides || {}).map(([_0x1db37, _0x4d1b39]) => [_0x1db37, quaternionToStoryboard3DEuler(_0x4d1b39)]))
      });
    }
    this.bridge.requestRender?.();
    return true;
  }
  previewObjectTransforms(_0x2af581 = {}, {
    includeLocked = false
  } = {}) {
    const set = new Set();
    let _0x4eac62 = false;
    Object.entries(_0x2af581).forEach(([_0x4943a7, _0x46008b]) => {
      const _0x3fca35 = this.adapted?.scene?.objects?.find(_0x40d09b => _0x40d09b.id === _0x4943a7);
      const _0x135433 = bridgeObjectType(_0x3fca35);
      const _0x4d790b = this.importedModelRoots.get(_0x3fca35?.id) || this.lightRoots.get(_0x3fca35?.id);
      const _0x312c01 = this.importedInstanceByObjectId.get(_0x3fca35?.id);
      if (!_0x135433 && !_0x4d790b && !_0x312c01 || !includeLocked && _0x3fca35?.locked === true) {
        return;
      }
      if (_0x135433) {
        this.bridge.setDraftObjectTransform?.(_0x135433, _0x3fca35.id, transformToBridgePose(_0x46008b));
      }
      if (_0x4d790b) {
        this._applyImportedModelTransform(_0x4d790b, _0x46008b);
      }
      if (_0x312c01) {
        updateStoryboard3DInstanceTransform(_0x312c01, _0x3fca35.id, _0x46008b, {
          recomputeBounds: false
        });
        set.add(_0x312c01);
        this._syncImportedInstanceVisual(_0x3fca35, _0x312c01, _0x46008b);
      }
      _0x4eac62 = true;
    });
    set.forEach(_0x3d7c8b => refreshStoryboard3DInstanceBatchBounds(_0x3d7c8b));
    if (_0x4eac62) {
      this._notifyVisualChange("preview-object-transform");
    }
    return _0x4eac62;
  }
  clearObjectTransformPreview(_0x380153) {
    const _0x5f480e = this.adapted?.scene?.objects?.find(_0x20d4b3 => _0x20d4b3.id === _0x380153);
    const _0x38217d = bridgeObjectType(_0x5f480e);
    const _0x316f0e = this.importedModelRoots.get(_0x5f480e?.id) || this.lightRoots.get(_0x5f480e?.id);
    const _0x2c2487 = this.importedInstanceByObjectId.get(_0x5f480e?.id);
    if (!_0x38217d && !_0x316f0e && !_0x2c2487) {
      return false;
    }
    if (_0x38217d) {
      this.bridge.clearDraftObjectTransform?.(_0x38217d, _0x5f480e.id);
    }
    if (_0x316f0e) {
      this._applyImportedModelTransform(_0x316f0e, _0x5f480e.transform);
    }
    if (_0x2c2487) {
      updateStoryboard3DInstanceTransform(_0x2c2487, _0x5f480e.id, _0x5f480e.transform);
      this._syncImportedInstanceVisual(_0x5f480e, _0x2c2487, _0x5f480e.transform);
    }
    this._notifyVisualChange("clear-object-transform-preview");
    return true;
  }
  clearPreviews() {
    this.timelinePreviewActive = false;
    this.timelinePreviewObjectIds.clear();
    this.bridge.clearAllDrafts?.();
    this._syncCharacterAnimation();
    if (this.backgroundCameraLockApplied) {
      this._syncBackgroundCameraLock();
    }
    const set = new Set();
    for (const _0x22888a of this.adapted?.scene?.objects || []) {
      const _0xe0826c = this.importedModelRoots.get(_0x22888a.id);
      if (_0xe0826c) {
        this._applyImportedModelTransform(_0xe0826c, _0x22888a.transform);
      }
      const _0x5a82c2 = this.lightRoots.get(_0x22888a.id);
      if (_0x5a82c2) {
        this._applyImportedModelTransform(_0x5a82c2, _0x22888a.transform);
      }
      const _0x29b1f4 = this.importedInstanceByObjectId.get(_0x22888a.id);
      if (_0x29b1f4) {
        updateStoryboard3DInstanceTransform(_0x29b1f4, _0x22888a.id, _0x22888a.transform, {
          recomputeBounds: false
        });
        set.add(_0x29b1f4);
        this._syncImportedInstanceVisual(_0x22888a, _0x29b1f4, _0x22888a.transform);
      }
    }
    set.forEach(_0x441779 => refreshStoryboard3DInstanceBatchBounds(_0x441779));
    this._notifyVisualChange("clear-previews");
  }
  getMiniMapFootprints() {
    const _0x3eaf6d = (this.adapted?.scene?.objects || []).filter(_0x4dd0be => _0x4dd0be?.visible !== false && ["prop", "character", "light"].includes(_0x4dd0be?.type));
    return _0x3eaf6d.map(_0x269b71 => {
      const _0x2bc509 = this.importedInstanceByObjectId.get(_0x269b71.id);
      const _0x2a8317 = this.importedModelRoots.get(_0x269b71.id) || this.lightRoots.get(_0x269b71.id);
      const _0x566756 = _0x269b71.type === "character" ? this.bridge._mannequinMap?.get?.(_0x269b71.id) : this.bridge._cubeMap?.get?.(_0x269b71.id);
      let _0x2a4c2d = _0x2bc509 ? collectInstanceTopViewFootprint(_0x2bc509, _0x269b71.id) : collectObjectTopViewFootprint(_0x2a8317 || _0x566756?.group);
      if (_0x2a4c2d.length < 3) {
        _0x2a4c2d = createFallbackTopViewFootprint(_0x269b71);
      }
      return {
        objectId: _0x269b71.id,
        objectType: _0x269b71.type,
        points: _0x2a4c2d
      };
    });
  }
  pickGizmoHandle(_0x310a0f, _0xd83d3d) {
    return this.bridge.pickGizmoHandle?.(_0x310a0f, _0xd83d3d) || null;
  }
  beginGizmoDrag({
    handleKey: _0x4f71cc,
    clientX: _0x5d16e1,
    clientY: _0x582e53
  } = {}) {
    if (this.activeTool === "rotate") {
      return this.bridge.beginRotateGizmoDrag?.({
        handleKey: _0x4f71cc,
        clientX: _0x5d16e1,
        clientY: _0x582e53
      }) || null;
    }
    if (this.activeTool === "scale") {
      return this.bridge.beginScaleGizmoDrag?.({
        handleKey: _0x4f71cc,
        clientX: _0x5d16e1,
        clientY: _0x582e53
      }) || null;
    }
    return this.bridge.beginMoveGizmoDrag?.({
      handleKey: _0x4f71cc,
      clientX: _0x5d16e1,
      clientY: _0x582e53
    }) || null;
  }
  sampleGizmoDragPoint(_0x51d27a, _0x3ec5f0, _0x2537f0) {
    return this.bridge.sampleMoveGizmoDragPoint?.(_0x51d27a, _0x3ec5f0, _0x2537f0) || null;
  }
  computeGizmoDragValue(_0x22f1d8, _0x4a830f) {
    if (_0x22f1d8?.mode === "rotate") {
      return this.bridge.computeRotateGizmoAngle?.(_0x22f1d8, _0x4a830f) ?? 0;
    }
    if (String(_0x22f1d8?.mode || "").startsWith("scale")) {
      return this.bridge.computeScaleGizmoFactor?.(_0x22f1d8, _0x4a830f) ?? 1;
    }
    return this.bridge.computeMoveGizmoDelta?.(_0x22f1d8, _0x4a830f) || null;
  }
  clearGizmoState() {
    this.bridge.clearGizmoHandleState?.();
    this.bridge.clearGizmoMoveGuideLine?.();
  }
  setGizmoHoverHandle(_0xf3332f) {
    this.bridge.setGizmoHoverHandle?.(_0xf3332f || null);
  }
  setGizmoActiveHandle(_0x3b3700) {
    this.bridge.setGizmoActiveHandle?.(_0x3b3700 || null);
  }
  setGizmoMoveGuideLine(_0x56ae5c) {
    if (_0x56ae5c) {
      this.bridge.setGizmoMoveGuideLine?.(_0x56ae5c);
    } else {
      this.bridge.clearGizmoMoveGuideLine?.();
    }
  }
  resize(_0x1a1392, _0x3b0faf) {
    this.bridge.resize?.(_0x1a1392, _0x3b0faf);
    if (this.backgroundCameraLockApplied) {
      this._syncBackgroundCameraLock();
    }
  }
  renderNow() {
    this.bridge.renderNow?.();
  }
  setViewProjection(_0x24b3a4 = "perspective", _0x5857e6 = null) {
    const _0x2682d = _0x24b3a4 === "orthographic" ? "orthographic" : "perspective";
    const _0x2d5cb1 = _0x2682d === "orthographic" && _0x5857e6 ? structuredClone(_0x5857e6) : null;
    this.viewProjection = {
      type: _0x2682d,
      options: _0x2d5cb1
    };
    this.bridge.setViewProjection?.({
      type: _0x2682d,
      ...(_0x2d5cb1 || {})
    });
    return this.getViewProjection();
  }
  getViewProjection() {
    return {
      type: this.viewProjection.type,
      options: this.viewProjection.options ? structuredClone(this.viewProjection.options) : null
    };
  }
  getSceneView() {
    if (this.adapted?.state?.viewport?.sceneView) {
      return structuredClone(this.adapted.state.viewport.sceneView);
    } else {
      return null;
    }
  }
  setViewportUIPatch(_0x361398 = {}) {
    this.viewportUIPatch = {
      ...this.viewportUIPatch,
      ..._0x361398
    };
    if (!this.adapted) {
      return false;
    }
    this.adapted.state.ui = {
      ...this.adapted.state.ui,
      ...this.viewportUIPatch
    };
    this.directorScene.prepareMaterials();
    this.bridge.sync(this.adapted.state);
    this._syncBackgroundCameraLock();
    this._syncImportedModels();
    this._syncSceneLights();
    this._syncFlatBackground();
    this.directorScene.sync();
    return true;
  }
  previewSceneView(_0x5c7fe7) {
    if (!_0x5c7fe7) {
      return false;
    }
    this.bridge.setDraftView?.({
      kind: "scene-default",
      sceneView: structuredClone(_0x5c7fe7),
      disableSmoothing: true
    });
    return true;
  }
  setViewportFocalLength(_0x205a79) {
    if (!this.adapted) {
      return false;
    }
    const _0x444f08 = clampSceneFocalLength(_0x205a79);
    this.viewportFocalLengthOverride = _0x444f08;
    this.bridge.setDefaultSceneFocalLength?.(_0x444f08);
    const sceneView = this.getSceneView();
    if (sceneView) {
      this.previewSceneView(sceneView);
    }
    return true;
  }
  getViewportFocalLength() {
    if (!this.adapted) {
      return null;
    }
    return clampSceneFocalLength(this.viewportFocalLengthOverride ?? this.adapted.focalLength);
  }
  getViewportFov() {
    const viewportFocalLength = this.getViewportFocalLength();
    if (viewportFocalLength == null) {
      return null;
    } else {
      return focalLengthToFov(viewportFocalLength);
    }
  }
  previewCamera(_0x5b33eb) {
    if (!_0x5b33eb) {
      return false;
    }
    const _0x57cdae = vectorFromArray(_0x5b33eb.position, {
      x: 5,
      y: 4,
      z: 7
    });
    const _0x2d593f = vectorFromArray(_0x5b33eb.target, {
      x: 0,
      y: 1.2,
      z: 0
    });
    const vector3 = new ThreeRuntime.Vector3(_0x57cdae.x, _0x57cdae.y, _0x57cdae.z);
    const vector32 = new ThreeRuntime.Vector3(_0x2d593f.x, _0x2d593f.y, _0x2d593f.z);
    const _0x22f4e8 = new ThreeRuntime.Matrix4().lookAt(vector3, vector32, new ThreeRuntime.Vector3(0, 1, 0));
    const _0x201261 = new ThreeRuntime.Quaternion().setFromRotationMatrix(_0x22f4e8).normalize();
    const _0x393639 = finiteNumber(_0x5b33eb.roll, 0);
    if (Math.abs(_0x393639) > 1e-8) {
      _0x201261.multiply(new ThreeRuntime.Quaternion().setFromAxisAngle(new ThreeRuntime.Vector3(0, 0, 1), _0x393639)).normalize();
    }
    const _0x121339 = new ThreeRuntime.Euler().setFromQuaternion(_0x201261, "YXZ");
    this.bridge.setDraftView?.({
      kind: "camera",
      position: {
        x: vector3.x,
        y: vector3.y,
        z: vector3.z
      },
      target: {
        x: vector32.x,
        y: vector32.y,
        z: vector32.z
      },
      quaternion: {
        x: _0x201261.x,
        y: _0x201261.y,
        z: _0x201261.z,
        w: _0x201261.w
      },
      rotation: {
        x: _0x121339.x,
        y: _0x121339.y,
        z: _0x121339.z
      },
      fov: Number.isFinite(Number(_0x5b33eb.fov)) ? Number(_0x5b33eb.fov) : focalLengthToFov(_0x5b33eb.focalLength),
      disableSmoothing: true
    });
    return true;
  }
  commitSceneView(_0x56ced4) {
    if (!_0x56ced4 || !this.adapted?.scene?.id) {
      return false;
    }
    const _0x24608b = structuredClone(_0x56ced4);
    this.viewOverrides.set(this.adapted.scene.id, _0x24608b);
    this.adapted.state.viewport.sceneView = structuredClone(_0x24608b);
    this.directorScene.prepareMaterials();
    this.bridge.sync(this.adapted.state);
    this._syncBackgroundCameraLock();
    this._syncImportedModels();
    this._syncSceneLights();
    this._syncFlatBackground();
    this.bridge.clearDraftView?.();
    this.directorScene.sync();
    return true;
  }
  readCurrentCamera() {
    return this.bridge.readCurrentViewPose?.() || null;
  }
  getDirectorViewport() {
    return this.directorViewport ||= new DirectorViewportRuntime(this.bridge);
  }
  captureBlob(_0x22af66) {
    return this.bridge.captureBlob?.(_0x22af66);
  }
  withCleanCaptureCanvas(_0x411dc5) {
    return this.bridge._withCleanCaptureFrame(() => _0x411dc5(this.bridge.renderer.domElement));
  }
  async waitForCaptureReady({
    signal: _0x1f1e92,
    timeout = 30000
  } = {}) {
    const _0x2a401b = Date.now();
    while (true) {
      if (_0x1f1e92?.aborted || this.disposed) {
        throw new DOMException("已取消录制", "AbortError");
      }
      const _0x30eec7 = [...(this.bridge._mannequinMap?.values() || [])];
      const _0x5b1bef = _0x30eec7.find(_0x49284c => _0x49284c.modelLoadError);
      if (_0x5b1bef) {
        throw new Error("人偶加载失败：" + _0x5b1bef.modelLoadError.message);
      }
      const background = this.adapted?.scene?.background;
      const _0x181642 = Boolean(background?.imageUrl && !this.backgroundTexture);
      if (this.directorScene.error) {
        throw this.directorScene.error;
      }
      if (_0x30eec7.every(_0x4c6be2 => _0x4c6be2.modelRoot) && !_0x181642 && !this.directorScene.pending) {
        return;
      }
      if (Date.now() - _0x2a401b > timeout) {
        throw new Error("场景资源加载超时，请检查模型与背景后重试。");
      }
      await new Promise(_0x5270de => globalThis.setTimeout(_0x5270de, 50));
    }
  }
  getSnapshot() {
    if (this.adapted) {
      return {
        sceneId: this.adapted.scene.id,
        activeShotId: this.adapted.activeShot?.id || null,
        selectedObjectIds: this.adapted.state.selection.selectedObjects.map(_0x4c8741 => _0x4c8741.objectId),
        activeTool: this.activeTool,
        projection: this.getViewProjection(),
        unsupportedObjectIds: [...this.adapted.unsupportedObjectIds]
      };
    } else {
      return null;
    }
  }
  dispose() {
    if (this.disposed) {
      return;
    }
    this.disposed = true;
    this.directorScene.dispose();
    this.directorViewport?.disposeMonitor();
    this._clearImportedModels();
    this._clearSceneLights();
    this.backgroundTextureToken += 1;
    this.backgroundTexture?.dispose?.();
    this.backgroundTexture = null;
    this._stopCharacterAnimation();
    this.viewOverrides.clear();
    this.bridge.dispose?.();
    this.adapted = null;
    this.project = null;
  }
}
export function createStoryboard3DSceneRuntime(_0x59ecc9) {
  return new Storyboard3DSceneRuntime(_0x59ecc9);
}
