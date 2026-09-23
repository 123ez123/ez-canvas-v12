import * as ThreeRuntime from "./threeRuntime.js";
import { createCharacterClayMaterial } from "./articulatedCharacterModel.js";
import { PANORAMA_SCENE_CAMERA_CONSTRAINTS, SCENE_DEFAULT_FOCAL_LENGTH_MM, SCENE_FOCAL_LENGTH_MAX_MM, SCENE_FOCAL_LENGTH_MIN_MM, computeAxisScaleFactor, computeAxisScaleFactorFromScreenDelta, focalLengthToFov, fovToFocalLength, computeConstrainedMoveDelta, computeSignedRotationDelta, computeStableGridSnap, dampAngle, dampScalar, forwardVectorFromYawPitch, computeUniformScaleFactor, cameraPoseToSceneViewFromReference, normalizeAngle, resolvePanoramaViewPose, resolveSceneCameraPose } from "../../core/panoramaSceneMath.js";
import { PANORAMA_SCENE_COLOR_TOKENS } from "./sceneNode.js";
import { applyPanoramaCharacterBonePose, capturePanoramaCharacterBoneBase, createPanoramaCharacterModelInstance, resolvePanoramaCharacterGender } from "./characterModelRegistry.js";
import { applyCharacterBodyProfile, captureCharacterModelBodyProfileBase } from "./characterBodyProfile.js";
import { resolveSceneAsset } from "./sceneAssetCatalog.js";
import { estimateSceneContentBounds, estimateSceneContentExtent, readSceneObjectFrame, readSceneSelectionFrame, resolvePointerDollyAnchor } from "./scene3dCameraNavigation.js";
import { applySceneAssetColors, createSceneAssetVisual } from "./scene3dProceduralAssetVisual.js";
import { loadPanoramaTextureSource } from "./scene3dPanoramaTexture.js";
import { abortPanoramaTextureLoad, cancelPanoramaFullLoad, loadPanoramaBridgeTexture, schedulePanoramaFullLoad } from "./scene3dPanoramaBridgeTexture.js";
import { applySelectionEmphasis, clamp01, createSelectionRing, normalizePanoramaTextureUrl, resolveThemeColor, resolveThemeColorValue } from "./scene3dTheme.js";
import { resolveAxisScreenDragMetric } from "./scene3dScreenProjection.js";
import { GIZMO_BASE_AXIS_LENGTH, GIZMO_BASE_PLANE_OFFSET, GIZMO_BASE_PLANE_SIZE, GIZMO_BASE_ROTATE_RADIUS, GIZMO_BASE_SCALE_LENGTH, GIZMO_MOVE_HEAD_LENGTH, GIZMO_MOVE_PICK_LENGTH, GIZMO_MOVE_SHAFT_LENGTH, GIZMO_SCALE_HEAD_SIZE, GIZMO_SCALE_PICK_LENGTH, GIZMO_SCALE_SHAFT_LENGTH, createScene3DGizmoVisual } from "./scene3dGizmoVisual.js";
import * as Scene3dViewProjection from "./scene3dViewProjection.js";
import { t } from "../../i18n/index.js";
function panoramaSceneText(_0x55de5d, _0x5791b0 = {}) {
  return t("panoramaSceneNode." + _0x55de5d, _0x5791b0);
}
const GRID_MINOR_STEP = 1;
const GRID_MAJOR_STEP = 10;
const GRID_BASE_SPAN = 220;
const GRID_SNAP_HYSTERESIS = 0.12;
const VIEW_DAMPING_TIME_CONSTANT_MS = 120;
const VIEW_DAMPING_WINDOW_MS = 220;
const VIEW_DAMPING_MAX_DT_MS = 64;
const POSE_SETTLE_EPSILON = 0.0005;
const GIZMO_MARGIN_WORLD_MIN = 0.12;
const GIZMO_MARGIN_WORLD_RATIO = 0.12;
const DEFAULT_BG_FALLBACK = {
  day: "--white-90",
  night: "--bg"
};
function createLineGeometry(_0x449351, _0x1fde28) {
  return new ThreeRuntime.BufferGeometry().setFromPoints([_0x449351, _0x1fde28]);
}
function setLineGeometryPoints(_0x2856b4, _0x202837, _0x365e5b) {
  if (!_0x2856b4?.geometry) {
    return;
  }
  const _0x2d1aa7 = _0x202837?.isVector3 ? _0x202837 : toVector3Like(_0x202837);
  const _0x5acee3 = _0x365e5b?.isVector3 ? _0x365e5b : toVector3Like(_0x365e5b);
  const attribute = _0x2856b4.geometry.getAttribute("position");
  if (!attribute || attribute.count < 2) {
    _0x2856b4.geometry.dispose?.();
    _0x2856b4.geometry = createLineGeometry(_0x2d1aa7, _0x5acee3);
    return;
  }
  attribute.setXYZ(0, _0x2d1aa7.x, _0x2d1aa7.y, _0x2d1aa7.z);
  attribute.setXYZ(1, _0x5acee3.x, _0x5acee3.y, _0x5acee3.z);
  attribute.needsUpdate = true;
  _0x2856b4.geometry.computeBoundingSphere?.();
  _0x2856b4.geometry.computeBoundingBox?.();
}
function configureGizmoMaterial(_0x130fa7, {
  transparent = false,
  opacity = 1
} = {}) {
  if (!_0x130fa7) {
    return _0x130fa7;
  }
  _0x130fa7.transparent = transparent;
  if ("opacity" in _0x130fa7) {
    _0x130fa7.opacity = opacity;
  }
  _0x130fa7.depthWrite = false;
  _0x130fa7.depthTest = false;
  _0x130fa7.toneMapped = false;
  _0x130fa7.fog = false;
  return _0x130fa7;
}
function configureGizmoObject(_0x1bc156) {
  if (!_0x1bc156) {
    return _0x1bc156;
  }
  _0x1bc156.frustumCulled = false;
  _0x1bc156.renderOrder = 100;
  return _0x1bc156;
}
function orientAxisHead(_0xf2f5ef, _0x378b0a) {
  if (!_0xf2f5ef) {
    return;
  }
  _0xf2f5ef.rotation.set(0, 0, 0);
  if (_0x378b0a === "x") {
    _0xf2f5ef.rotation.z = -Math.PI / 2;
  }
  if (_0x378b0a === "z") {
    _0xf2f5ef.rotation.x = Math.PI / 2;
  }
}
function setAxisLineEnd(_0x34fe76, _0x4b0dae, _0x9d1839) {
  if (!_0x34fe76?.geometry) {
    return;
  }
  const _0x5a520d = vectorFromAxisName(_0x4b0dae);
  const _0x215cde = Math.max(0, Number(_0x9d1839) || 0);
  const attribute = _0x34fe76.geometry.getAttribute("position");
  if (!attribute || attribute.count < 2) {
    return;
  }
  attribute.setXYZ(0, 0, 0, 0);
  attribute.setXYZ(1, _0x5a520d.x * _0x215cde, _0x5a520d.y * _0x215cde, _0x5a520d.z * _0x215cde);
  attribute.needsUpdate = true;
  _0x34fe76.geometry.computeBoundingSphere?.();
  _0x34fe76.geometry.computeBoundingBox?.();
}
function setAxisHandleLayout(_0x408b9e, _0x13a93f, _0x29225f = 0) {
  if (!_0x408b9e) {
    return;
  }
  const axisName = _0x408b9e.userData?.axisName || _0x408b9e.axisName;
  if (!axisName) {
    return;
  }
  const _0x5ac7ba = vectorFromAxisName(axisName);
  const _0x27afd1 = Math.max(0, Number(_0x13a93f) || 0);
  const _0x3dfb60 = Number(_0x29225f) || 0;
  _0x408b9e.position.copy(_0x5ac7ba.multiplyScalar(_0x27afd1 + _0x3dfb60));
}
function createMoveAxis(_0x11617d, _0xf6dc56) {
  const _0x1044e4 = _0x11617d.isColor ? _0x11617d.clone() : new ThreeRuntime.Color(_0x11617d);
  const _0x2dc479 = vectorFromAxisName(_0xf6dc56);
  const group = new ThreeRuntime.Group();
  configureGizmoObject(group);
  const _0x52f903 = configureGizmoMaterial(new ThreeRuntime.LineBasicMaterial({
    color: _0x1044e4.clone(),
    transparent: true,
    opacity: 0.96
  }), {
    transparent: true,
    opacity: 0.96
  });
  const line = new ThreeRuntime.Line(createLineGeometry(new ThreeRuntime.Vector3(0, 0, 0), _0x2dc479.clone().multiplyScalar(GIZMO_MOVE_SHAFT_LENGTH)), _0x52f903);
  configureGizmoObject(line);
  group.add(line);
  const _0x229482 = configureGizmoMaterial(new ThreeRuntime.MeshBasicMaterial({
    color: _0x1044e4.clone(),
    transparent: true,
    opacity: 0.98
  }), {
    transparent: true,
    opacity: 0.98
  });
  const mesh = new ThreeRuntime.Mesh(new ThreeRuntime.ConeGeometry(0.06, GIZMO_MOVE_HEAD_LENGTH, 14), _0x229482);
  mesh.userData.axisName = _0xf6dc56;
  setAxisHandleLayout(mesh, GIZMO_BASE_AXIS_LENGTH - GIZMO_MOVE_HEAD_LENGTH * 0.5, GIZMO_MOVE_HEAD_LENGTH * 0.5);
  orientAxisHead(mesh, _0xf6dc56);
  configureGizmoObject(mesh);
  group.add(mesh);
  const mesh2 = new ThreeRuntime.Mesh(new ThreeRuntime.CylinderGeometry(0.14, 0.14, GIZMO_MOVE_PICK_LENGTH, 10), configureGizmoMaterial(new ThreeRuntime.MeshBasicMaterial({
    color: 16777215,
    transparent: true,
    opacity: 0,
    depthWrite: false
  }), {
    transparent: true,
    opacity: 0
  }));
  mesh2.userData.axisName = _0xf6dc56;
  setAxisHandleLayout(mesh2, GIZMO_MOVE_PICK_LENGTH * 0.5);
  orientAxisHead(mesh2, _0xf6dc56);
  configureGizmoObject(mesh2);
  group.add(mesh2);
  return {
    axisName: _0xf6dc56,
    axis: _0x2dc479.clone(),
    group: group,
    shaftLine: line,
    headMesh: mesh,
    visuals: [{
      material: _0x52f903,
      color: _0x1044e4.clone(),
      opacity: 1
    }, {
      material: _0x229482,
      color: _0x1044e4.clone(),
      opacity: 1
    }],
    pickMesh: mesh2
  };
}
function createScaleAxis(_0x29e754, _0x3d929c) {
  const _0x4695fc = _0x29e754.isColor ? _0x29e754.clone() : new ThreeRuntime.Color(_0x29e754);
  const _0x54ff2c = vectorFromAxisName(_0x3d929c);
  const group = new ThreeRuntime.Group();
  configureGizmoObject(group);
  const _0x5419cf = configureGizmoMaterial(new ThreeRuntime.LineBasicMaterial({
    color: _0x4695fc.clone(),
    transparent: true,
    opacity: 0.96
  }), {
    transparent: true,
    opacity: 0.96
  });
  const line = new ThreeRuntime.Line(createLineGeometry(new ThreeRuntime.Vector3(0, 0, 0), _0x54ff2c.clone().multiplyScalar(GIZMO_SCALE_SHAFT_LENGTH)), _0x5419cf);
  configureGizmoObject(line);
  group.add(line);
  const _0x3ad700 = configureGizmoMaterial(new ThreeRuntime.MeshBasicMaterial({
    color: _0x4695fc.clone(),
    transparent: true,
    opacity: 0.98
  }), {
    transparent: true,
    opacity: 0.98
  });
  const mesh = new ThreeRuntime.Mesh(new ThreeRuntime.BoxGeometry(GIZMO_SCALE_HEAD_SIZE, GIZMO_SCALE_HEAD_SIZE, GIZMO_SCALE_HEAD_SIZE), _0x3ad700);
  mesh.userData.axisName = _0x3d929c;
  setAxisHandleLayout(mesh, GIZMO_BASE_SCALE_LENGTH - GIZMO_SCALE_HEAD_SIZE * 0.5, GIZMO_SCALE_HEAD_SIZE * 0.5);
  orientAxisHead(mesh, _0x3d929c);
  configureGizmoObject(mesh);
  group.add(mesh);
  const mesh2 = new ThreeRuntime.Mesh(new ThreeRuntime.CylinderGeometry(0.14, 0.14, GIZMO_SCALE_PICK_LENGTH, 10), configureGizmoMaterial(new ThreeRuntime.MeshBasicMaterial({
    color: 16777215,
    transparent: true,
    opacity: 0,
    depthWrite: false
  }), {
    transparent: true,
    opacity: 0
  }));
  mesh2.userData.axisName = _0x3d929c;
  setAxisHandleLayout(mesh2, GIZMO_SCALE_PICK_LENGTH * 0.5);
  orientAxisHead(mesh2, _0x3d929c);
  configureGizmoObject(mesh2);
  group.add(mesh2);
  return {
    axisName: _0x3d929c,
    axis: _0x54ff2c.clone(),
    group: group,
    shaftLine: line,
    headMesh: mesh,
    visuals: [{
      material: _0x5419cf,
      color: _0x4695fc.clone(),
      opacity: 1
    }, {
      material: _0x3ad700,
      color: _0x4695fc.clone(),
      opacity: 1
    }],
    pickMesh: mesh2
  };
}
function createRotateRing(_0x3ebd25, _0x526dc0) {
  const _0x1b6a3d = _0x3ebd25.isColor ? _0x3ebd25.clone() : new ThreeRuntime.Color(_0x3ebd25);
  const group = new ThreeRuntime.Group();
  configureGizmoObject(group);
  const _0x22d09f = configureGizmoMaterial(new ThreeRuntime.MeshBasicMaterial({
    color: _0x1b6a3d.clone(),
    transparent: true,
    opacity: 0.86,
    depthWrite: false
  }), {
    transparent: true,
    opacity: 0.86
  });
  const mesh = new ThreeRuntime.Mesh(new ThreeRuntime.TorusGeometry(GIZMO_BASE_ROTATE_RADIUS, 0.016, 8, 64), _0x22d09f);
  if (_0x526dc0 === "x") {
    mesh.rotation.y = Math.PI / 2;
  } else if (_0x526dc0 === "y") {
    mesh.rotation.x = Math.PI / 2;
  }
  configureGizmoObject(mesh);
  group.add(mesh);
  const mesh2 = new ThreeRuntime.Mesh(new ThreeRuntime.TorusGeometry(GIZMO_BASE_ROTATE_RADIUS, 0.11, 8, 64), configureGizmoMaterial(new ThreeRuntime.MeshBasicMaterial({
    color: 16777215,
    transparent: true,
    opacity: 0,
    depthWrite: false
  }), {
    transparent: true,
    opacity: 0
  }));
  mesh2.rotation.copy(mesh.rotation);
  configureGizmoObject(mesh2);
  group.add(mesh2);
  return {
    axisName: _0x526dc0,
    group: group,
    visuals: [{
      material: _0x22d09f,
      color: _0x1b6a3d.clone(),
      opacity: 0.9
    }],
    pickMesh: mesh2
  };
}
function getPlaneCornerMetrics(_0x35d73e = GIZMO_BASE_PLANE_SIZE, _0x3f6f7b = 0) {
  const _0x41355c = _0x35d73e * 0.56;
  const _0x118674 = Math.max(_0x35d73e * 0.065, 0.012);
  const _0x30a3ee = _0x35d73e * 0.06;
  const _0x5a6126 = _0x35d73e * 0.5 - _0x30a3ee;
  const _0x485d20 = _0x5a6126 - _0x41355c;
  const _0x3db02e = (_0x5a6126 + _0x485d20) * 0.5;
  const _0x2c238f = _0x118674 * 0.5 + _0x3f6f7b;
  const _0x5d2dda = _0x41355c * 0.46 - _0x3f6f7b * 0.35;
  return {
    armLength: _0x41355c,
    armThickness: _0x118674,
    cornerInset: _0x30a3ee,
    outer: _0x5a6126,
    inner: _0x485d20,
    armCenter: _0x3db02e,
    halfThickness: _0x2c238f,
    diagonalStart: Math.max(_0x485d20, _0x485d20 + _0x5d2dda),
    diagonalEnd: Math.max(_0x485d20, _0x485d20 + _0x5d2dda)
  };
}
function createPlaneCornerPickGeometry(_0x6ff9f0 = GIZMO_BASE_PLANE_SIZE) {
  const _0x2c2dfe = Math.max(_0x6ff9f0 * 0.018, 0.006);
  const planeCornerMetrics = getPlaneCornerMetrics(_0x6ff9f0, _0x2c2dfe);
  const shape = new ThreeRuntime.Shape();
  shape.moveTo(planeCornerMetrics.inner - _0x2c2dfe, planeCornerMetrics.outer + planeCornerMetrics.halfThickness);
  shape.lineTo(planeCornerMetrics.outer + planeCornerMetrics.halfThickness, planeCornerMetrics.outer + planeCornerMetrics.halfThickness);
  shape.lineTo(planeCornerMetrics.outer + planeCornerMetrics.halfThickness, planeCornerMetrics.inner - _0x2c2dfe);
  shape.lineTo(planeCornerMetrics.outer - planeCornerMetrics.halfThickness, planeCornerMetrics.inner - _0x2c2dfe);
  shape.lineTo(planeCornerMetrics.outer - planeCornerMetrics.halfThickness, planeCornerMetrics.diagonalEnd - _0x2c2dfe);
  shape.lineTo(planeCornerMetrics.diagonalStart - _0x2c2dfe, planeCornerMetrics.outer - planeCornerMetrics.halfThickness);
  shape.lineTo(planeCornerMetrics.inner - _0x2c2dfe, planeCornerMetrics.outer - planeCornerMetrics.halfThickness);
  shape.closePath();
  return new ThreeRuntime.ShapeGeometry(shape);
}
function createPlaneCornerVisual({
  horizontalColor: _0x366ac9,
  verticalColor: _0x33dcec
} = {}, _0x5756e7 = GIZMO_BASE_PLANE_SIZE) {
  const _0x1a9053 = _0x366ac9?.isColor ? _0x366ac9.clone() : _0x366ac9 ? new ThreeRuntime.Color(_0x366ac9) : resolveThemeColor("--white", "--white");
  const _0x2acd90 = _0x33dcec?.isColor ? _0x33dcec.clone() : _0x33dcec ? new ThreeRuntime.Color(_0x33dcec) : resolveThemeColor("--white", "--white");
  const group = new ThreeRuntime.Group();
  configureGizmoObject(group);
  const planeCornerMetrics = getPlaneCornerMetrics(_0x5756e7);
  const _0x3eccd6 = [];
  const _0x47cfb5 = _0x1a9053.clone().lerp(_0x2acd90, 0.5);
  const _0x1e2928 = (_0x5987bc, _0x50d09d, _0x1545ae, _0x222e2a, _0x44b104) => {
    const _0x4ede36 = configureGizmoMaterial(new ThreeRuntime.MeshBasicMaterial({
      color: _0x44b104.clone(),
      transparent: true,
      opacity: 0.98,
      side: ThreeRuntime.DoubleSide,
      depthWrite: false
    }), {
      transparent: true,
      opacity: 0.98
    });
    const mesh = new ThreeRuntime.Mesh(new ThreeRuntime.PlaneGeometry(_0x5987bc, _0x50d09d), _0x4ede36);
    mesh.position.set(_0x1545ae, _0x222e2a, 0);
    configureGizmoObject(mesh);
    group.add(mesh);
    _0x3eccd6.push({
      material: _0x4ede36,
      color: _0x44b104.clone(),
      opacity: 0.98
    });
  };
  _0x1e2928(planeCornerMetrics.armLength, planeCornerMetrics.armThickness, planeCornerMetrics.armCenter, planeCornerMetrics.outer, _0x1a9053);
  _0x1e2928(planeCornerMetrics.armThickness, planeCornerMetrics.armLength, planeCornerMetrics.outer, planeCornerMetrics.armCenter, _0x2acd90);
  {
    const _0x5b39e5 = configureGizmoMaterial(new ThreeRuntime.MeshBasicMaterial({
      color: _0x47cfb5.clone(),
      transparent: true,
      opacity: 0.98,
      side: ThreeRuntime.DoubleSide,
      depthWrite: false
    }), {
      transparent: true,
      opacity: 0.98
    });
    const mesh = new ThreeRuntime.Mesh(new ThreeRuntime.PlaneGeometry(planeCornerMetrics.armThickness, planeCornerMetrics.armThickness), _0x5b39e5);
    mesh.position.set(planeCornerMetrics.outer, planeCornerMetrics.outer, 0);
    configureGizmoObject(mesh);
    group.add(mesh);
    _0x3eccd6.push({
      material: _0x5b39e5,
      color: _0x47cfb5.clone(),
      opacity: 0.98
    });
  }
  {
    const _0x3197ed = configureGizmoMaterial(new ThreeRuntime.MeshBasicMaterial({
      color: _0x47cfb5,
      transparent: true,
      opacity: 0.38,
      side: ThreeRuntime.DoubleSide,
      depthWrite: false
    }), {
      transparent: true,
      opacity: 0.38
    });
    const bufferGeometry = new ThreeRuntime.BufferGeometry();
    const _0x4252bf = planeCornerMetrics.armThickness * 0.5;
    bufferGeometry.setAttribute("position", new ThreeRuntime.Float32BufferAttribute([planeCornerMetrics.diagonalStart, planeCornerMetrics.outer - _0x4252bf, 0, planeCornerMetrics.outer - _0x4252bf, planeCornerMetrics.outer - _0x4252bf, 0, planeCornerMetrics.outer - _0x4252bf, planeCornerMetrics.diagonalEnd, 0], 3));
    bufferGeometry.setIndex([0, 1, 2]);
    bufferGeometry.computeVertexNormals();
    const mesh = new ThreeRuntime.Mesh(bufferGeometry, _0x3197ed);
    configureGizmoObject(mesh);
    group.add(mesh);
    _0x3eccd6.push({
      material: _0x3197ed,
      color: _0x47cfb5.clone(),
      opacity: 0.38
    });
  }
  return {
    group: group,
    visuals: _0x3eccd6
  };
}
function eachMaterial(_0x58f200, _0x364755) {
  if (!_0x58f200) {
    return;
  }
  if (Array.isArray(_0x58f200)) {
    _0x58f200.forEach(_0x19431e => _0x364755(_0x19431e));
    return;
  }
  _0x364755(_0x58f200);
}
function createMannequinVisual(_0x52787b) {
  const group = new ThreeRuntime.Group();
  const group2 = new ThreeRuntime.Group();
  group.add(group2);
  const _0x40ff6d = [];
  const meshStandardMaterial = new ThreeRuntime.MeshStandardMaterial({
    color: _0x52787b,
    roughness: 0.62,
    metalness: 0.08
  });
  const _0x3ea0e5 = meshStandardMaterial.clone();
  _0x3ea0e5.color = meshStandardMaterial.color.clone().offsetHSL(0, 0, 0.08);
  const mesh = new ThreeRuntime.Mesh(new ThreeRuntime.SphereGeometry(0.155, 18, 16), _0x3ea0e5);
  mesh.position.y = 1.7;
  mesh.scale.set(0.96, 1.08, 0.94);
  group2.add(mesh);
  _0x40ff6d.push(mesh);
  const mesh2 = new ThreeRuntime.Mesh(new ThreeRuntime.CylinderGeometry(0.052, 0.064, 0.12, 12), meshStandardMaterial);
  mesh2.position.y = 1.51;
  group2.add(mesh2);
  _0x40ff6d.push(mesh2);
  const mesh3 = new ThreeRuntime.Mesh(new ThreeRuntime.CapsuleGeometry(0.17, 0.42, 6, 12), meshStandardMaterial);
  mesh3.position.y = 1.26;
  mesh3.scale.set(1.38, 1.02, 0.92);
  group2.add(mesh3);
  _0x40ff6d.push(mesh3);
  const mesh4 = new ThreeRuntime.Mesh(new ThreeRuntime.CapsuleGeometry(0.105, 0.18, 5, 10), meshStandardMaterial);
  mesh4.position.y = 0.98;
  mesh4.scale.set(1.02, 0.94, 0.86);
  group2.add(mesh4);
  _0x40ff6d.push(mesh4);
  const mesh5 = new ThreeRuntime.Mesh(new ThreeRuntime.CapsuleGeometry(0.14, 0.2, 5, 12), meshStandardMaterial);
  mesh5.position.y = 0.77;
  mesh5.scale.set(1.28, 0.96, 0.98);
  group2.add(mesh5);
  _0x40ff6d.push(mesh5);
  const mesh6 = new ThreeRuntime.Mesh(new ThreeRuntime.SphereGeometry(0.07, 12, 12), meshStandardMaterial);
  mesh6.position.set(-0.31, 1.43, 0);
  group2.add(mesh6);
  _0x40ff6d.push(mesh6);
  const _0x430de4 = mesh6.clone();
  _0x430de4.position.x = 0.31;
  group2.add(_0x430de4);
  _0x40ff6d.push(_0x430de4);
  const mesh7 = new ThreeRuntime.Mesh(new ThreeRuntime.CapsuleGeometry(0.048, 0.28, 4, 10), meshStandardMaterial);
  mesh7.position.set(-0.39, 1.17, 0);
  mesh7.rotation.z = 0.16;
  mesh7.rotation.x = 0.03;
  group2.add(mesh7);
  _0x40ff6d.push(mesh7);
  const _0x5634c5 = mesh7.clone();
  _0x5634c5.position.x = 0.39;
  _0x5634c5.rotation.z = -0.16;
  _0x5634c5.rotation.x = -0.03;
  group2.add(_0x5634c5);
  _0x40ff6d.push(_0x5634c5);
  const mesh8 = new ThreeRuntime.Mesh(new ThreeRuntime.CapsuleGeometry(0.038, 0.26, 4, 10), meshStandardMaterial);
  mesh8.position.set(-0.42, 0.86, 0.01);
  mesh8.rotation.z = 0.03;
  mesh8.rotation.x = 0.04;
  group2.add(mesh8);
  _0x40ff6d.push(mesh8);
  const _0x41f0ad = mesh8.clone();
  _0x41f0ad.position.x = 0.42;
  _0x41f0ad.rotation.z = -0.03;
  _0x41f0ad.rotation.x = -0.04;
  group2.add(_0x41f0ad);
  _0x40ff6d.push(_0x41f0ad);
  const mesh9 = new ThreeRuntime.Mesh(new ThreeRuntime.SphereGeometry(0.048, 10, 10), meshStandardMaterial);
  mesh9.position.set(-0.425, 0.62, 0.01);
  mesh9.scale.set(0.9, 1, 0.72);
  group2.add(mesh9);
  _0x40ff6d.push(mesh9);
  const _0x200f89 = mesh9.clone();
  _0x200f89.position.x = 0.425;
  group2.add(_0x200f89);
  _0x40ff6d.push(_0x200f89);
  const mesh10 = new ThreeRuntime.Mesh(new ThreeRuntime.CapsuleGeometry(0.072, 0.34, 5, 12), meshStandardMaterial);
  mesh10.position.set(-0.12, 0.47, 0);
  mesh10.rotation.z = 0.03;
  group2.add(mesh10);
  _0x40ff6d.push(mesh10);
  const _0x1880fa = mesh10.clone();
  _0x1880fa.position.x = 0.12;
  _0x1880fa.rotation.z = -0.03;
  group2.add(_0x1880fa);
  _0x40ff6d.push(_0x1880fa);
  const mesh11 = new ThreeRuntime.Mesh(new ThreeRuntime.CapsuleGeometry(0.055, 0.34, 5, 12), meshStandardMaterial);
  mesh11.position.set(-0.12, 0.03, 0.01);
  group2.add(mesh11);
  _0x40ff6d.push(mesh11);
  const _0x44d9b4 = mesh11.clone();
  _0x44d9b4.position.x = 0.12;
  group2.add(_0x44d9b4);
  _0x40ff6d.push(_0x44d9b4);
  const mesh12 = new ThreeRuntime.Mesh(new ThreeRuntime.BoxGeometry(0.115, 0.075, 0.27), meshStandardMaterial);
  mesh12.position.set(-0.12, -0.19, 0.07);
  mesh12.rotation.x = -0.08;
  group2.add(mesh12);
  _0x40ff6d.push(mesh12);
  const _0x905c40 = mesh12.clone();
  _0x905c40.position.x = 0.12;
  group2.add(_0x905c40);
  _0x40ff6d.push(_0x905c40);
  const selectionRing = createSelectionRing(8238335);
  group.add(selectionRing);
  return {
    group: group,
    material: meshStandardMaterial,
    headMaterial: _0x3ea0e5,
    selectionRing: selectionRing,
    proxyRoot: group2,
    fallbackObjects: _0x40ff6d,
    modelGender: null,
    modelLoadToken: 0,
    modelRoot: null,
    modelBodyProfileBase: null,
    baseBonePose: null,
    appliedBonePoseSignature: "",
    parts: {
      head: mesh,
      neck: mesh2,
      chest: mesh3,
      waist: mesh4,
      pelvis: mesh5,
      shoulders: [mesh6, _0x430de4],
      upperArms: [mesh7, _0x5634c5],
      lowerArms: [mesh8, _0x41f0ad],
      hands: [mesh9, _0x200f89],
      upperLegs: [mesh10, _0x1880fa],
      lowerLegs: [mesh11, _0x44d9b4],
      feet: [mesh12, _0x905c40]
    }
  };
}
function setMannequinProxyMode(_0x4a0d99) {
  (_0x4a0d99?.fallbackObjects || []).forEach(_0x24891c => {
    _0x24891c.visible = true;
  });
  [_0x4a0d99?.material, _0x4a0d99?.headMaterial].forEach(_0x33cea0 => {
    if (!_0x33cea0) {
      return;
    }
    _0x33cea0.transparent = true;
    _0x33cea0.opacity = 0.001;
    _0x33cea0.depthWrite = false;
    _0x33cea0.colorWrite = false;
  });
}
function applyCharacterClayMaterial(_0x5d1281, _0x4cebf0) {
  if (!_0x5d1281?.modelRoot) {
    return;
  }
  if (!_0x5d1281.modelMaterial) {
    _0x5d1281.modelMaterial = createCharacterClayMaterial(_0x4cebf0);
    _0x5d1281.modelRoot.traverse(_0x1f4d11 => {
      if (!_0x1f4d11.isMesh) {
        return;
      }
      disposeMaterial(_0x1f4d11.material);
      _0x1f4d11.material = _0x5d1281.modelMaterial;
    });
  }
  _0x5d1281.modelMaterial.color.copy(_0x4cebf0?.isColor ? _0x4cebf0 : new ThreeRuntime.Color(_0x4cebf0 || 16777215));
}
function applyObjectSelectionEmphasis(_0x12e59c, _0x1f1001, _0x1edd89 = 0.12) {
  if (!_0x12e59c) {
    return;
  }
  _0x12e59c.traverse(_0x58840f => {
    eachMaterial(_0x58840f.material, _0x714fea => {
      applySelectionEmphasis(_0x714fea, _0x1f1001, _0x1edd89);
    });
  });
}
function createCameraVisual() {
  const group = new ThreeRuntime.Group();
  const group2 = new ThreeRuntime.Group();
  group.add(group2);
  const lineBasicMaterial = new ThreeRuntime.LineBasicMaterial({
    color: resolveThemeColor("--white", "--white"),
    transparent: true,
    opacity: 0.8
  });
  const lineBasicMaterial2 = new ThreeRuntime.LineBasicMaterial({
    color: resolveThemeColor("--blue", "--blue"),
    transparent: true,
    opacity: 0.8
  });
  const _0x2fd107 = (_0x388ca0, _0x19a34f, _0x174a84, _0xe8a51b) => new ThreeRuntime.LineSegments(new ThreeRuntime.EdgesGeometry(new ThreeRuntime.BoxGeometry(_0x388ca0, _0x19a34f, _0x174a84)), _0xe8a51b);
  const _0x52d6af = _0x2fd107(0.26, 0.16, 0.14, lineBasicMaterial);
  _0x52d6af.position.set(0, 0, 0.075);
  group2.add(_0x52d6af);
  const _0x2fa889 = _0x2fd107(0.1, 0.045, 0.06, lineBasicMaterial);
  _0x2fa889.position.set(0, 0.102, 0.08);
  group2.add(_0x2fa889);
  const _0x446f22 = _0x2fd107(0.06, 0.045, 0.08, lineBasicMaterial);
  _0x446f22.position.set(-0.105, 0.05, 0.155);
  group2.add(_0x446f22);
  const _0x5a4461 = _0x2fd107(0.12, 0.09, 0.02, lineBasicMaterial);
  _0x5a4461.position.set(0, 0, -0.01);
  group2.add(_0x5a4461);
  const mesh = new ThreeRuntime.Mesh(new ThreeRuntime.BoxGeometry(0.42, 0.3, 0.72), new ThreeRuntime.MeshBasicMaterial({
    transparent: true,
    opacity: 0,
    depthWrite: false,
    colorWrite: false
  }));
  mesh.position.set(0, 0, -0.16);
  group2.add(mesh);
  const _0x44ea35 = new ThreeRuntime.BufferGeometry().setFromPoints([new ThreeRuntime.Vector3(-0.025, 0, 0), new ThreeRuntime.Vector3(0.025, 0, 0), new ThreeRuntime.Vector3(0, -0.025, 0), new ThreeRuntime.Vector3(0, 0.025, 0)]);
  group2.add(new ThreeRuntime.LineSegments(_0x44ea35, lineBasicMaterial));
  const vector3 = new ThreeRuntime.Vector3(0, 0, -0.02);
  const _0x2aadf1 = 0.55;
  const _0x50035c = 0.18;
  const _0x21d96d = 0.1;
  const _0x4e8466 = vector3;
  const vector32 = new ThreeRuntime.Vector3(vector3.x - _0x50035c, vector3.y + _0x21d96d, vector3.z - _0x2aadf1);
  const vector33 = new ThreeRuntime.Vector3(vector3.x + _0x50035c, vector3.y + _0x21d96d, vector3.z - _0x2aadf1);
  const vector34 = new ThreeRuntime.Vector3(vector3.x - _0x50035c, vector3.y - _0x21d96d, vector3.z - _0x2aadf1);
  const vector35 = new ThreeRuntime.Vector3(vector3.x + _0x50035c, vector3.y - _0x21d96d, vector3.z - _0x2aadf1);
  const _0xd0642e = new ThreeRuntime.BufferGeometry().setFromPoints([_0x4e8466, vector32, _0x4e8466, vector33, _0x4e8466, vector34, _0x4e8466, vector35, vector32, vector33, vector33, vector35, vector35, vector34, vector34, vector32]);
  const lineSegments = new ThreeRuntime.LineSegments(_0xd0642e, lineBasicMaterial2);
  group2.add(lineSegments);
  return {
    group: group,
    marker: group2,
    hitProxy: mesh,
    bodyMaterial: lineBasicMaterial,
    helperLineMaterial: lineBasicMaterial2
  };
}
function applyGenderShape(_0x248dc3, _0x4d0fa3) {
  const parts = _0x248dc3?.parts;
  if (!parts) {
    return;
  }
  const [_0x57e4a9, _0x2a0a14] = parts.shoulders || [];
  const [_0x105ffe, _0x582bca] = parts.upperArms || [];
  const [_0x3fa84c, _0x3c59ba] = parts.lowerArms || [];
  const [_0x1041cd, _0x489fe3] = parts.hands || [];
  const [_0x5bc271, _0x21addc] = parts.upperLegs || [];
  const [_0x517ed7, _0x480c35] = parts.lowerLegs || [];
  const [_0x9ce097, _0x59705c] = parts.feet || [];
  if (_0x4d0fa3 === "female") {
    parts.head?.scale.set(0.94, 1.08, 0.92);
    parts.neck?.scale.set(0.92, 1, 0.92);
    parts.chest?.scale.set(1.2, 0.98, 0.82);
    parts.waist?.scale.set(0.84, 0.92, 0.72);
    parts.pelvis?.scale.set(1.38, 0.98, 1.08);
    if (_0x57e4a9) {
      _0x57e4a9.position.set(-0.27, 1.42, 0);
    }
    if (_0x2a0a14) {
      _0x2a0a14.position.set(0.27, 1.42, 0);
    }
    if (_0x105ffe) {
      _0x105ffe.position.set(-0.34, 1.14, 0);
    }
    if (_0x582bca) {
      _0x582bca.position.set(0.34, 1.14, 0);
    }
    if (_0x3fa84c) {
      _0x3fa84c.position.set(-0.37, 0.84, 0.01);
    }
    if (_0x3c59ba) {
      _0x3c59ba.position.set(0.37, 0.84, 0.01);
    }
    if (_0x1041cd) {
      _0x1041cd.position.set(-0.375, 0.59, 0.01);
    }
    if (_0x489fe3) {
      _0x489fe3.position.set(0.375, 0.59, 0.01);
    }
    if (_0x5bc271) {
      _0x5bc271.position.set(-0.115, 0.45, 0);
      _0x5bc271.scale.set(0.94, 1, 0.94);
    }
    if (_0x21addc) {
      _0x21addc.position.set(0.115, 0.45, 0);
      _0x21addc.scale.set(0.94, 1, 0.94);
    }
    if (_0x517ed7) {
      _0x517ed7.position.set(-0.115, 0.01, 0.01);
      _0x517ed7.scale.set(0.92, 1.02, 0.9);
    }
    if (_0x480c35) {
      _0x480c35.position.set(0.115, 0.01, 0.01);
      _0x480c35.scale.set(0.92, 1.02, 0.9);
    }
    if (_0x9ce097) {
      _0x9ce097.scale.set(0.88, 0.96, 0.95);
    }
    if (_0x59705c) {
      _0x59705c.scale.set(0.88, 0.96, 0.95);
    }
  } else {
    parts.head?.scale.set(0.98, 1.08, 0.95);
    parts.neck?.scale.set(1.02, 1, 1.02);
    parts.chest?.scale.set(1.48, 1.04, 0.98);
    parts.waist?.scale.set(1.02, 0.96, 0.84);
    parts.pelvis?.scale.set(1.2, 0.94, 0.96);
    if (_0x57e4a9) {
      _0x57e4a9.position.set(-0.33, 1.44, 0);
    }
    if (_0x2a0a14) {
      _0x2a0a14.position.set(0.33, 1.44, 0);
    }
    if (_0x105ffe) {
      _0x105ffe.position.set(-0.42, 1.18, 0);
    }
    if (_0x582bca) {
      _0x582bca.position.set(0.42, 1.18, 0);
    }
    if (_0x3fa84c) {
      _0x3fa84c.position.set(-0.45, 0.87, 0.01);
    }
    if (_0x3c59ba) {
      _0x3c59ba.position.set(0.45, 0.87, 0.01);
    }
    if (_0x1041cd) {
      _0x1041cd.position.set(-0.455, 0.63, 0.01);
    }
    if (_0x489fe3) {
      _0x489fe3.position.set(0.455, 0.63, 0.01);
    }
    if (_0x5bc271) {
      _0x5bc271.position.set(-0.125, 0.47, 0);
      _0x5bc271.scale.set(1.06, 1, 1.02);
    }
    if (_0x21addc) {
      _0x21addc.position.set(0.125, 0.47, 0);
      _0x21addc.scale.set(1.06, 1, 1.02);
    }
    if (_0x517ed7) {
      _0x517ed7.position.set(-0.125, 0.03, 0.01);
      _0x517ed7.scale.set(1, 1, 1);
    }
    if (_0x480c35) {
      _0x480c35.position.set(0.125, 0.03, 0.01);
      _0x480c35.scale.set(1, 1, 1);
    }
    if (_0x9ce097) {
      _0x9ce097.scale.set(1, 1, 1);
    }
    if (_0x59705c) {
      _0x59705c.scale.set(1, 1, 1);
    }
  }
}
function disposeMaterial(_0x4b5db9) {
  if (!_0x4b5db9) {
    return;
  }
  if (Array.isArray(_0x4b5db9)) {
    _0x4b5db9.forEach(disposeMaterial);
    return;
  }
  if (_0x4b5db9.map) {
    _0x4b5db9.map.dispose();
    _0x4b5db9.map = null;
  }
  _0x4b5db9.dispose?.();
}
function disposeObject3D(_0xdf3aa1) {
  _0xdf3aa1.traverse(_0x4f1cfa => {
    _0x4f1cfa.geometry?.dispose?.();
    disposeMaterial(_0x4f1cfa.material);
  });
}
function vectorFromAxisName(_0x1efd01) {
  if (_0x1efd01 === "x") {
    return new ThreeRuntime.Vector3(1, 0, 0);
  }
  if (_0x1efd01 === "y") {
    return new ThreeRuntime.Vector3(0, 1, 0);
  }
  return new ThreeRuntime.Vector3(0, 0, 1);
}
function toVector3Like(_0x4fefba, _0x5aa56b = {
  x: 0,
  y: 0,
  z: 0
}) {
  return new ThreeRuntime.Vector3(Number.isFinite(Number(_0x4fefba?.x)) ? Number(_0x4fefba.x) : Number(_0x5aa56b?.x) || 0, Number.isFinite(Number(_0x4fefba?.y)) ? Number(_0x4fefba.y) : Number(_0x5aa56b?.y) || 0, Number.isFinite(Number(_0x4fefba?.z)) ? Number(_0x4fefba.z) : Number(_0x5aa56b?.z) || 0);
}
function toEulerLike(_0x3f45cf, _0x44233c = {
  x: 0,
  y: 0,
  z: 0
}, _0x5b2623 = "XYZ") {
  return new ThreeRuntime.Euler(Number.isFinite(Number(_0x3f45cf?.x)) ? Number(_0x3f45cf.x) : Number(_0x44233c?.x) || 0, Number.isFinite(Number(_0x3f45cf?.y)) ? Number(_0x3f45cf.y) : Number(_0x44233c?.y) || 0, Number.isFinite(Number(_0x3f45cf?.z)) ? Number(_0x3f45cf.z) : Number(_0x44233c?.z) || 0, _0x5b2623);
}
function toScaleVector(_0x263395) {
  if (Number.isFinite(_0x263395)) {
    const _0x3188c9 = Math.max(0.01, Number(_0x263395) || 1);
    return {
      x: _0x3188c9,
      y: _0x3188c9,
      z: _0x3188c9
    };
  }
  if (_0x263395 && Number.isFinite(_0x263395.x) && Number.isFinite(_0x263395.y) && Number.isFinite(_0x263395.z)) {
    return {
      x: Math.max(0.01, Number(_0x263395.x) || 1),
      y: Math.max(0.01, Number(_0x263395.y) || 1),
      z: Math.max(0.01, Number(_0x263395.z) || 1)
    };
  }
  return {
    x: 1,
    y: 1,
    z: 1
  };
}
function applyGroupScale(_0x1f0045, _0x15b92b) {
  const _0x525218 = toScaleVector(_0x15b92b);
  _0x1f0045.scale.set(_0x525218.x, _0x525218.y, _0x525218.z);
}
function applyGroupTransform(_0x200949, _0x1f54e5) {
  _0x200949.position.set(Number(_0x1f54e5?.position?.x) || 0, Number(_0x1f54e5?.position?.y) || 0, Number(_0x1f54e5?.position?.z) || 0);
  if (hasFiniteQuaternion(_0x1f54e5?.quaternion)) {
    const quaternionData = normalizeQuaternionData(_0x1f54e5.quaternion, {
      x: 0,
      y: 0,
      z: 0,
      w: 1
    });
    _0x200949.quaternion.set(quaternionData.x, quaternionData.y, quaternionData.z, quaternionData.w);
    return;
  }
  _0x200949.rotation.set(Number(_0x1f54e5?.rotation?.x) || 0, Number(_0x1f54e5?.rotation?.y) || 0, Number(_0x1f54e5?.rotation?.z) || 0);
}
function hasFiniteQuaternion(_0x368421) {
  return Number.isFinite(Number(_0x368421?.x)) && Number.isFinite(Number(_0x368421?.y)) && Number.isFinite(Number(_0x368421?.z)) && Number.isFinite(Number(_0x368421?.w));
}
function normalizeQuaternionData(_0x14232c, _0x218c61 = {
  x: 0,
  y: 0,
  z: 0,
  w: 1
}) {
  const _0x338138 = Number(_0x14232c?.x);
  const _0x4fa7af = Number(_0x14232c?.y);
  const _0x267fba = Number(_0x14232c?.z);
  const _0x3c4680 = Number(_0x14232c?.w);
  if (!Number.isFinite(_0x338138) || !Number.isFinite(_0x4fa7af) || !Number.isFinite(_0x267fba) || !Number.isFinite(_0x3c4680)) {
    return {
      ..._0x218c61
    };
  }
  const _0x5ea522 = Math.hypot(_0x338138, _0x4fa7af, _0x267fba, _0x3c4680);
  if (_0x5ea522 < 0.000001) {
    return {
      ..._0x218c61
    };
  }
  return {
    x: _0x338138 / _0x5ea522,
    y: _0x4fa7af / _0x5ea522,
    z: _0x267fba / _0x5ea522,
    w: _0x3c4680 / _0x5ea522
  };
}
function toQuaternionFromPose(_0x4082fc, _0x587a9f = {
  x: 0,
  y: 0,
  z: 0,
  w: 1
}, _0x5958d3 = "XYZ") {
  if (hasFiniteQuaternion(_0x4082fc?.quaternion)) {
    const quaternionData = normalizeQuaternionData(_0x4082fc.quaternion, _0x587a9f);
    return new ThreeRuntime.Quaternion(quaternionData.x, quaternionData.y, quaternionData.z, quaternionData.w);
  }
  const _0x255d74 = toEulerLike(_0x4082fc?.rotation, {
    x: 0,
    y: 0,
    z: 0
  }, _0x5958d3);
  return new ThreeRuntime.Quaternion().setFromEuler(_0x255d74);
}
function composeMatrixFromPose(_0x22fb33 = {}, _0x526b66 = "XYZ") {
  const _0x470158 = toVector3Like(_0x22fb33?.position, {
    x: 0,
    y: 0,
    z: 0
  });
  const _0x143138 = toQuaternionFromPose(_0x22fb33, {
    x: 0,
    y: 0,
    z: 0,
    w: 1
  }, _0x526b66);
  const _0x8a034f = toVector3Like(toScaleVector(_0x22fb33?.scale), {
    x: 1,
    y: 1,
    z: 1
  });
  return new ThreeRuntime.Matrix4().compose(_0x470158, _0x143138, _0x8a034f);
}
function quaternionFromRotationYXZ(_0x167908) {
  const _0x2644de = new ThreeRuntime.Quaternion().setFromEuler(new ThreeRuntime.Euler(Number(_0x167908?.x) || 0, Number(_0x167908?.y) || 0, Number(_0x167908?.z) || 0, "YXZ"));
  return normalizeQuaternionData(_0x2644de);
}
function resolveObjectPivot(_0x211876, _0x29a9ee) {
  if (Number.isFinite(Number(_0x211876?.pivot?.x)) && Number.isFinite(Number(_0x211876?.pivot?.y)) && Number.isFinite(Number(_0x211876?.pivot?.z))) {
    return toVector3Like(_0x211876.pivot);
  }
  if (_0x211876) {
    const _0x126606 = composeMatrixFromPose(_0x211876);
    const vector3 = new ThreeRuntime.Vector3();
    vector3.setFromMatrixPosition(_0x126606);
    return vector3;
  }
  if (_0x29a9ee?.group) {
    const vector3 = new ThreeRuntime.Vector3();
    _0x29a9ee.group.getWorldPosition(vector3);
    return vector3;
  }
  return new ThreeRuntime.Vector3();
}
function resolveActiveTransformTool(_0x401f14) {
  const _0xb651ff = String(_0x401f14?.ui?.transformTool || "").trim();
  if (_0xb651ff === "move" || _0xb651ff === "rotate" || _0xb651ff === "scale") {
    return _0xb651ff;
  }
  const _0x417205 = String(_0x401f14?.ui?.activeTool || "").trim();
  if (_0x417205 === "move" || _0x417205 === "rotate" || _0x417205 === "scale") {
    return _0x417205;
  }
  return "move";
}
function resolveObjectOrientationQuaternion(_0xa157c2, _0x707f05) {
  if (_0x707f05?.group) {
    const quaternion = new ThreeRuntime.Quaternion();
    _0x707f05.group.getWorldQuaternion(quaternion);
    return quaternion;
  }
  return toQuaternionFromPose(_0xa157c2, {
    x: 0,
    y: 0,
    z: 0,
    w: 1
  });
}
function areOrientationQuaternionsAligned(_0x27f366, _0x454919, _0x5a5315 = 0.00001) {
  if (!_0x27f366 || !_0x454919) {
    return false;
  }
  const _0x38c906 = Math.abs((Number(_0x27f366.x) || 0) * (Number(_0x454919.x) || 0) + (Number(_0x27f366.y) || 0) * (Number(_0x454919.y) || 0) + (Number(_0x27f366.z) || 0) * (Number(_0x454919.z) || 0) + (Number(_0x27f366.w) || 0) * (Number(_0x454919.w) || 0));
  return Math.abs(1 - _0x38c906) <= _0x5a5315;
}
function resolveSelectionGizmoOrientation(_0x150128, _0x2720e7, _0x3f4a98) {
  const quaternion = _0x2720e7?.orientationQuaternion?.clone?.() || new ThreeRuntime.Quaternion();
  if (!_0x3f4a98) {
    return {
      orientationQuaternion: quaternion,
      usesLocalOrientation: true
    };
  }
  const _0x49dfdb = _0x150128.length > 0 && _0x150128.every(_0x1ea4a7 => areOrientationQuaternionsAligned(quaternion, _0x1ea4a7.orientationQuaternion));
  return {
    orientationQuaternion: _0x49dfdb ? quaternion : new ThreeRuntime.Quaternion(),
    usesLocalOrientation: _0x49dfdb
  };
}
function rotationFromQuaternionYXZ(_0x44ce33) {
  const quaternionData = normalizeQuaternionData(_0x44ce33);
  const _0x183171 = new ThreeRuntime.Euler().setFromQuaternion(new ThreeRuntime.Quaternion(quaternionData.x, quaternionData.y, quaternionData.z, quaternionData.w), "YXZ");
  return {
    x: _0x183171.x,
    y: _0x183171.y,
    z: _0x183171.z
  };
}
function normalizeCameraPoseData(_0x5516c1 = {}) {
  const _0x35ae46 = {
    x: Number(_0x5516c1?.position?.x) || 0,
    y: Number(_0x5516c1?.position?.y) || 0,
    z: Number(_0x5516c1?.position?.z) || 0
  };
  const hasFiniteQuaternion2 = hasFiniteQuaternion(_0x5516c1?.quaternion);
  const _0x6a8a5e = hasFiniteQuaternion2 ? normalizeQuaternionData(_0x5516c1.quaternion, quaternionFromRotationYXZ(_0x5516c1?.rotation)) : quaternionFromRotationYXZ(_0x5516c1?.rotation);
  const _0x1b140c = hasFiniteQuaternion2 ? rotationFromQuaternionYXZ(_0x6a8a5e) : {
    x: Number(_0x5516c1?.rotation?.x) || 0,
    y: Number(_0x5516c1?.rotation?.y) || 0,
    z: Number(_0x5516c1?.rotation?.z) || 0
  };
  return {
    position: _0x35ae46,
    quaternion: _0x6a8a5e,
    rotation: _0x1b140c,
    fov: Number.isFinite(Number(_0x5516c1?.fov)) ? Number(_0x5516c1.fov) : focalLengthToFov(Object.prototype.hasOwnProperty.call(_0x5516c1 || {}, "focalLength") ? _0x5516c1.focalLength : SCENE_DEFAULT_FOCAL_LENGTH_MM),
    focalLength: Object.prototype.hasOwnProperty.call(_0x5516c1 || {}, "focalLength") ? Number(_0x5516c1.focalLength) || SCENE_DEFAULT_FOCAL_LENGTH_MM : Number.isFinite(Number(_0x5516c1?.fov)) ? fovToFocalLength(_0x5516c1.fov) : SCENE_DEFAULT_FOCAL_LENGTH_MM
  };
}
function collectSelectedObjects(_0xaa734e) {
  const _0x2340f4 = Array.isArray(_0xaa734e?.cubes) ? _0xaa734e.cubes : [];
  const _0x170bed = Array.isArray(_0xaa734e?.mannequins) ? _0xaa734e.mannequins : [];
  const _0x5d6544 = Array.isArray(_0xaa734e?.cameras) ? _0xaa734e.cameras : [];
  const set = new Set(_0x2340f4.map(_0x91d763 => _0x91d763.id));
  const set2 = new Set(_0x170bed.map(_0x1de077 => _0x1de077.id));
  const set3 = new Set(_0x5d6544.map(_0x30c710 => _0x30c710.id));
  const set4 = new Set();
  const _0xe935e1 = [];
  const _0x5df490 = (_0x31b224, _0x203847) => {
    if (_0x31b224 !== "cube" && _0x31b224 !== "mannequin" && _0x31b224 !== "camera") {
      return;
    }
    const _0x3df148 = String(_0x203847 || "").trim();
    if (!_0x3df148) {
      return;
    }
    const _0x58cce2 = _0x31b224 === "camera" ? set3.has(_0x3df148) : _0x31b224 === "cube" ? set.has(_0x3df148) : set2.has(_0x3df148);
    if (!_0x58cce2) {
      return;
    }
    const _0x239f0b = _0x31b224 + ":" + _0x3df148;
    if (set4.has(_0x239f0b)) {
      return;
    }
    set4.add(_0x239f0b);
    _0xe935e1.push({
      objectType: _0x31b224,
      objectId: _0x3df148
    });
  };
  const _0x54dc2c = Array.isArray(_0xaa734e?.selection?.selectedObjects) ? _0xaa734e.selection.selectedObjects : [];
  _0x54dc2c.forEach(_0x227e3a => {
    _0x5df490(_0x227e3a?.objectType, _0x227e3a?.objectId);
  });
  if (_0xe935e1.length > 0) {
    return _0xe935e1;
  }
  const selectedGroupId = _0xaa734e?.selection?.selectedGroupId || null;
  if (selectedGroupId) {
    const _0x4b7272 = (_0xaa734e?.groups || []).find(_0x38e2ff => _0x38e2ff.id === selectedGroupId);
    const _0x8499dd = Array.isArray(_0x4b7272?.memberIds) ? _0x4b7272.memberIds : [];
    _0x8499dd.forEach(_0x3958a4 => {
      _0x5df490("mannequin", _0x3958a4);
    });
    if (_0xe935e1.length > 0) {
      return _0xe935e1;
    }
  }
  const _0x34c222 = _0xaa734e?.selection?.selectedObjectType === "cube" || _0xaa734e?.selection?.selectedObjectType === "mannequin" || _0xaa734e?.selection?.selectedObjectType === "camera" ? _0xaa734e.selection.selectedObjectType : null;
  if (!_0x34c222) {
    return _0xe935e1;
  }
  const _0x3d3b03 = Array.isArray(_0xaa734e?.selection?.selectedObjectIds) ? _0xaa734e.selection.selectedObjectIds : [];
  if (_0x3d3b03.length > 0) {
    _0x3d3b03.forEach(_0x1ae26e => {
      _0x5df490(_0x34c222, _0x1ae26e);
    });
    if (_0xe935e1.length > 0) {
      return _0xe935e1;
    }
  }
  _0x5df490(_0x34c222, _0xaa734e?.selection?.selectedObjectId || null);
  return _0xe935e1;
}
function collectSelectedObjectIds(_0x4cb3ea, _0x25482b) {
  return collectSelectedObjects(_0x4cb3ea).filter(_0x1551f6 => _0x1551f6.objectType === _0x25482b).map(_0x2ab8f1 => _0x2ab8f1.objectId);
}
function buildTransformSelectionSignature(_0x4a613f) {
  const selectedObjects = collectSelectedObjects(_0x4a613f);
  if (selectedObjects.length === 0) {
    return "";
  }
  return selectedObjects.map(_0x3f7545 => _0x3f7545.objectType + ":" + _0x3f7545.objectId).sort().join("|");
}
function cloneGizmoDisplayContext(_0x5325d4) {
  if (!_0x5325d4) {
    return null;
  }
  return {
    isMultiSelection: _0x5325d4.isMultiSelection === true,
    usesLocalOrientation: _0x5325d4.usesLocalOrientation === true,
    position: _0x5325d4.position?.clone?.() || new ThreeRuntime.Vector3(),
    orientationQuaternion: _0x5325d4.orientationQuaternion?.clone?.() || new ThreeRuntime.Quaternion(),
    bounds: {
      box: _0x5325d4.bounds?.box?.clone?.() || createFallbackBounds().box,
      size: _0x5325d4.bounds?.size?.clone?.() || new ThreeRuntime.Vector3(1, 1, 1),
      sphere: _0x5325d4.bounds?.sphere ? new ThreeRuntime.Sphere(_0x5325d4.bounds.sphere.center?.clone?.() || new ThreeRuntime.Vector3(), Number(_0x5325d4.bounds.sphere.radius) || 0) : new ThreeRuntime.Sphere(new ThreeRuntime.Vector3(0, 0.5, 0), Math.sqrt(0.75)),
      extents: {
        x: Number(_0x5325d4.bounds?.extents?.x) || 0,
        y: Number(_0x5325d4.bounds?.extents?.y) || 0,
        z: Number(_0x5325d4.bounds?.extents?.z) || 0
      }
    },
    gizmoWorldMetrics: {
      extents: {
        x: Number(_0x5325d4.gizmoWorldMetrics?.extents?.x) || 0,
        y: Number(_0x5325d4.gizmoWorldMetrics?.extents?.y) || 0,
        z: Number(_0x5325d4.gizmoWorldMetrics?.extents?.z) || 0
      },
      maxExtent: Number(_0x5325d4.gizmoWorldMetrics?.maxExtent) || 0.01,
      sphereRadius: Number(_0x5325d4.gizmoWorldMetrics?.sphereRadius) || 0.01,
      margin: Number(_0x5325d4.gizmoWorldMetrics?.margin) || GIZMO_MARGIN_WORLD_MIN
    }
  };
}
function measureVisualBounds(_0x446cf1) {
  if (_0x446cf1?.boundsBox?.isBox3 && !_0x446cf1.boundsBox.isEmpty()) {
    const _0x16478d = _0x446cf1.boundsBox.clone();
    const vector3 = new ThreeRuntime.Vector3();
    const sphere = new ThreeRuntime.Sphere();
    _0x16478d.getSize(vector3);
    _0x16478d.getBoundingSphere(sphere);
    return {
      box: _0x16478d,
      size: vector3,
      sphere: sphere,
      extents: {
        x: Math.max(0, vector3.x * 0.5),
        y: Math.max(0, vector3.y * 0.5),
        z: Math.max(0, vector3.z * 0.5)
      }
    };
  }
  const proxyRoot = _0x446cf1?.proxyRoot || _0x446cf1?.group;
  if (!proxyRoot) {
    return null;
  }
  const _0x16d29f = new ThreeRuntime.Box3().setFromObject(proxyRoot);
  if (_0x16d29f.isEmpty()) {
    return null;
  }
  const vector3 = new ThreeRuntime.Vector3();
  const sphere = new ThreeRuntime.Sphere();
  _0x16d29f.getSize(vector3);
  _0x16d29f.getBoundingSphere(sphere);
  return {
    box: _0x16d29f,
    size: vector3,
    sphere: sphere,
    extents: {
      x: Math.max(0, vector3.x * 0.5),
      y: Math.max(0, vector3.y * 0.5),
      z: Math.max(0, vector3.z * 0.5)
    }
  };
}
function resolveObjectToolPivot(_0x1f411b, _0xc142c0) {
  return resolveObjectPivot(_0x1f411b, _0xc142c0);
}
function measureVisualBoundsForSelection(_0x3f419f = []) {
  const box3 = new ThreeRuntime.Box3();
  let _0x126a62 = false;
  _0x3f419f.forEach(_0x40fd58 => {
    if (_0x40fd58?.visual?.boundsBox?.isBox3 && !_0x40fd58.visual.boundsBox.isEmpty()) {
      const boundsBox = _0x40fd58.visual.boundsBox;
      if (!_0x126a62) {
        box3.copy(boundsBox);
        _0x126a62 = true;
        return;
      }
      box3.union(boundsBox);
      return;
    }
    const proxyRoot = _0x40fd58?.visual?.proxyRoot || _0x40fd58?.visual?.group;
    if (!proxyRoot) {
      return;
    }
    const _0x5dcd5e = new ThreeRuntime.Box3().setFromObject(proxyRoot);
    if (_0x5dcd5e.isEmpty()) {
      return;
    }
    if (!_0x126a62) {
      box3.copy(_0x5dcd5e);
      _0x126a62 = true;
      return;
    }
    box3.union(_0x5dcd5e);
  });
  if (!_0x126a62) {
    return null;
  }
  const vector3 = new ThreeRuntime.Vector3();
  const sphere = new ThreeRuntime.Sphere();
  box3.getSize(vector3);
  box3.getBoundingSphere(sphere);
  return {
    box: box3,
    size: vector3,
    sphere: sphere,
    extents: {
      x: Math.max(0, vector3.x * 0.5),
      y: Math.max(0, vector3.y * 0.5),
      z: Math.max(0, vector3.z * 0.5)
    }
  };
}
function createFallbackBounds() {
  return {
    box: new ThreeRuntime.Box3(new ThreeRuntime.Vector3(-0.5, 0, -0.5), new ThreeRuntime.Vector3(0.5, 1, 0.5)),
    size: new ThreeRuntime.Vector3(1, 1, 1),
    sphere: new ThreeRuntime.Sphere(new ThreeRuntime.Vector3(0, 0.5, 0), Math.sqrt(0.75)),
    extents: {
      x: 0.5,
      y: 0.5,
      z: 0.5
    }
  };
}
function computeGizmoWorldMetrics(_0x92dbc2, _0x3db5eb) {
  const extents = _0x92dbc2?.extents || {
    x: 0.5,
    y: 0.5,
    z: 0.5
  };
  const box = _0x92dbc2?.box;
  const _0x54fa02 = box && !box.isEmpty?.() && _0x3db5eb;
  const _0x8957ac = _0x54fa02 ? {
    x: Math.max(Math.abs(box.min.x - _0x3db5eb.x), Math.abs(box.max.x - _0x3db5eb.x)),
    y: Math.max(Math.abs(box.min.y - _0x3db5eb.y), Math.abs(box.max.y - _0x3db5eb.y)),
    z: Math.max(Math.abs(box.min.z - _0x3db5eb.z), Math.abs(box.max.z - _0x3db5eb.z))
  } : extents;
  const _0x30e0c7 = Math.max(0.01, Number(_0x8957ac.x) || 0, Number(_0x8957ac.y) || 0, Number(_0x8957ac.z) || 0);
  const _0x50badb = Math.max(0.01, Number(_0x92dbc2?.sphere?.radius) || 0.01);
  const _0x598aed = Math.max(GIZMO_MARGIN_WORLD_MIN, _0x50badb * GIZMO_MARGIN_WORLD_RATIO, _0x30e0c7 * 0.18);
  return {
    extents: _0x8957ac,
    maxExtent: _0x30e0c7,
    sphereRadius: _0x50badb,
    margin: _0x598aed
  };
}
function cloneRenderPose(_0x1c91d1) {
  if (!_0x1c91d1) {
    return null;
  }
  if (_0x1c91d1.kind === "camera") {
    const cameraPoseData = normalizeCameraPoseData(_0x1c91d1);
    return {
      kind: "camera",
      position: {
        ...cameraPoseData.position
      },
      quaternion: {
        ...cameraPoseData.quaternion
      },
      rotation: {
        ...cameraPoseData.rotation
      },
      fov: cameraPoseData.fov
    };
  }
  if (_0x1c91d1.kind === "panorama-default") {
    return {
      kind: "panorama-default",
      position: {
        ..._0x1c91d1.position
      },
      yaw: Number(_0x1c91d1.yaw) || 0,
      pitch: Number(_0x1c91d1.pitch) || 0,
      fov: Number(_0x1c91d1.fov) || 72
    };
  }
  return {
    kind: "scene-default",
    position: {
      ..._0x1c91d1.position
    },
    target: {
      ..._0x1c91d1.target
    },
    yaw: Number(_0x1c91d1.yaw) || 0,
    pitch: Number(_0x1c91d1.pitch) || 0,
    distance: Number(_0x1c91d1.distance) || 0,
    fov: Number(_0x1c91d1.fov) || 58
  };
}
function measurePoseDistance(_0x2ca9cd, _0x611f9a) {
  if (!_0x2ca9cd || !_0x611f9a || _0x2ca9cd.kind !== _0x611f9a.kind) {
    return Number.POSITIVE_INFINITY;
  }
  if (_0x611f9a.kind === "camera") {
    const cameraPoseData = normalizeCameraPoseData(_0x2ca9cd);
    const cameraPoseData2 = normalizeCameraPoseData(_0x611f9a);
    const _0xf4f582 = Math.abs(cameraPoseData2.position.x - cameraPoseData.position.x) + Math.abs(cameraPoseData2.position.y - cameraPoseData.position.y) + Math.abs(cameraPoseData2.position.z - cameraPoseData.position.z);
    const _0x23ee4f = Math.abs(cameraPoseData2.quaternion.x * cameraPoseData.quaternion.x + cameraPoseData2.quaternion.y * cameraPoseData.quaternion.y + cameraPoseData2.quaternion.z * cameraPoseData.quaternion.z + cameraPoseData2.quaternion.w * cameraPoseData.quaternion.w);
    const _0x13dd6d = 1 - Math.min(1, Math.max(0, _0x23ee4f));
    return _0xf4f582 + _0x13dd6d + Math.abs(cameraPoseData2.fov - cameraPoseData.fov);
  }
  if (_0x611f9a.kind === "panorama-default") {
    const _0x2aed96 = Math.abs((_0x611f9a.position?.x || 0) - (_0x2ca9cd.position?.x || 0)) + Math.abs((_0x611f9a.position?.y || 0) - (_0x2ca9cd.position?.y || 0)) + Math.abs((_0x611f9a.position?.z || 0) - (_0x2ca9cd.position?.z || 0));
    const _0x365f22 = Math.abs((_0x611f9a.yaw || 0) - (_0x2ca9cd.yaw || 0)) + Math.abs((_0x611f9a.pitch || 0) - (_0x2ca9cd.pitch || 0));
    return _0x2aed96 + _0x365f22 + Math.abs((_0x611f9a.fov || 0) - (_0x2ca9cd.fov || 0));
  }
  const _0x2cb558 = Math.abs((_0x611f9a.position?.x || 0) - (_0x2ca9cd.position?.x || 0)) + Math.abs((_0x611f9a.position?.y || 0) - (_0x2ca9cd.position?.y || 0)) + Math.abs((_0x611f9a.position?.z || 0) - (_0x2ca9cd.position?.z || 0));
  const _0x5a651a = Math.abs((_0x611f9a.target?.x || 0) - (_0x2ca9cd.target?.x || 0)) + Math.abs((_0x611f9a.target?.y || 0) - (_0x2ca9cd.target?.y || 0)) + Math.abs((_0x611f9a.target?.z || 0) - (_0x2ca9cd.target?.z || 0));
  return _0x2cb558 + _0x5a651a + Math.abs((_0x611f9a.fov || 0) - (_0x2ca9cd.fov || 0));
}
function areSceneViewsEquivalent(_0x10862e, _0x3e757e, _0x51f3a9 = 0.00001) {
  if (!_0x10862e || !_0x3e757e) {
    return false;
  }
  const target = _0x10862e.target || {};
  const target2 = _0x3e757e.target || {};
  return Math.abs((Number(target.x) || 0) - (Number(target2.x) || 0)) <= _0x51f3a9 && Math.abs((Number(target.y) || 0) - (Number(target2.y) || 0)) <= _0x51f3a9 && Math.abs((Number(target.z) || 0) - (Number(target2.z) || 0)) <= _0x51f3a9 && Math.abs(normalizeAngle((Number(_0x10862e.orbitYaw) || 0) - (Number(_0x3e757e.orbitYaw) || 0))) <= _0x51f3a9 && Math.abs((Number(_0x10862e.orbitPitch) || 0) - (Number(_0x3e757e.orbitPitch) || 0)) <= _0x51f3a9 && Math.abs((Number(_0x10862e.orbitDistance) || 0) - (Number(_0x3e757e.orbitDistance) || 0)) <= _0x51f3a9;
}
export class PanoramaScene3DBridge {
  constructor({
    container: _0x47692e,
    onPanoramaStatusChange: _0xae27d1
  } = {}) {
    this.container = _0x47692e;
    this.onPanoramaStatusChange = _0xae27d1;
    this.scene = new ThreeRuntime.Scene();
    this.camera = new ThreeRuntime.PerspectiveCamera(55, 1, 0.1, 250);
    this.camera.rotation.order = "YXZ";
    this.renderer = new ThreeRuntime.WebGLRenderer({
      antialias: true,
      alpha: true,
      preserveDrawingBuffer: true
    });
    this.renderer.sortObjects = true;
    this.renderer.outputColorSpace = ThreeRuntime.SRGBColorSpace;
    this.renderer.setPixelRatio(Math.min(window.devicePixelRatio || 1, 2));
    this.renderer.setClearAlpha(0);
    this.renderer.domElement.className = "panorama-scene-webgl";
    this.renderer.domElement.draggable = false;
    this.container?.appendChild(this.renderer.domElement);
    this._ambientLight = new ThreeRuntime.AmbientLight(16777215, 0.88);
    this._keyLight = new ThreeRuntime.DirectionalLight(16777215, 1.05);
    this._keyLight.position.set(6, 10, 4);
    this._rimLight = new ThreeRuntime.DirectionalLight(8959743, 0.38);
    this._rimLight.position.set(-6, 8, -10);
    this.scene.add(this._ambientLight, this._keyLight, this._rimLight);
    const themeColorValue = resolveThemeColorValue("--panorama-scene-grid-night", "--indigo-35");
    this._gridMinor = new ThreeRuntime.GridHelper(GRID_BASE_SPAN, Math.round(GRID_BASE_SPAN / GRID_MINOR_STEP), themeColorValue, themeColorValue);
    eachMaterial(this._gridMinor.material, _0x2f5556 => {
      _0x2f5556.transparent = true;
      _0x2f5556.opacity = 0.2;
      _0x2f5556.depthWrite = false;
      _0x2f5556.depthTest = true;
    });
    this._gridMinor.renderOrder = 1;
    this.scene.add(this._gridMinor);
    this._gridMajor = new ThreeRuntime.GridHelper(GRID_BASE_SPAN, Math.round(GRID_BASE_SPAN / GRID_MAJOR_STEP), themeColorValue, themeColorValue);
    eachMaterial(this._gridMajor.material, _0x36d02f => {
      _0x36d02f.transparent = true;
      _0x36d02f.opacity = 0.34;
      _0x36d02f.depthWrite = false;
      _0x36d02f.depthTest = true;
    });
    this._gridMajor.renderOrder = 2;
    this.scene.add(this._gridMajor);
    this._ground = new ThreeRuntime.Mesh(new ThreeRuntime.PlaneGeometry(1, 1), new ThreeRuntime.MeshBasicMaterial({
      color: resolveThemeColor("--panorama-scene-ground-night", "--indigo-12"),
      transparent: true,
      opacity: 0.1,
      side: ThreeRuntime.DoubleSide,
      depthWrite: false,
      depthTest: true,
      polygonOffset: true,
      polygonOffsetFactor: 1,
      polygonOffsetUnits: 1
    }));
    this._ground.rotation.x = -Math.PI / 2;
    this._ground.position.y = -0.001;
    this._ground.renderOrder = 0;
    this.scene.add(this._ground);
    this._panoramaSphere = new ThreeRuntime.Mesh(new ThreeRuntime.SphereGeometry(60, 48, 32), new ThreeRuntime.MeshBasicMaterial({
      color: 16777215,
      side: ThreeRuntime.BackSide
    }));
    this._panoramaSphere.visible = false;
    this.scene.add(this._panoramaSphere);
    this._textureLoader = new ThreeRuntime.TextureLoader();
    this._panoramaTextureSourceLoader = (_0x3c4a69, _0x220441 = {}) => loadPanoramaTextureSource(_0x3c4a69, {
      ..._0x220441,
      textureLoader: this._textureLoader
    });
    this._mannequinMap = new Map();
    this._mannequinStateById = new Map();
    this._cubeMap = new Map();
    this._cubeStateById = new Map();
    this._cameraMap = new Map();
    this._cameraStateById = new Map();
    this._visualOverrides = new Map();
    this._pickMap = new Map();
    this._pickRoots = [];
    this._sceneState = null;
    this._sceneContentExtent = 16;
    this._sceneContentBounds = {
      center: {
        x: 0,
        y: 0,
        z: 0
      },
      radius: 16
    };
    this._draftView = null;
    this._draftObjects = new Map();
    this._draftMannequinBonePoses = new Map();
    this._rafId = null;
    this._loadedPanoramaUrl = "";
    this._pendingPanoramaUrl = "";
    this._panoramaSourceKey = "";
    this._panoramaLoadToken = 0;
    this._panoramaTexture = null;
    this._panoramaTextureAbortController = null;
    this._panoramaFullLoadFrame = null;
    this._renderPose = null;
    this._defaultSceneFocalLength = SCENE_DEFAULT_FOCAL_LENGTH_MM;
    this._smoothedPose = null;
    this._lastRenderTime = 0;
    this._viewSmoothingUntil = 0;
    this._gridSnapState = {
      minorX: null,
      minorZ: null,
      majorX: null,
      majorZ: null
    };
    this._lastStableGizmoSelectionSignature = "";
    this._lastStableGizmoContext = null;
    this._gizmo = createScene3DGizmoVisual({
      configureGizmoMaterial: configureGizmoMaterial,
      configureGizmoObject: configureGizmoObject,
      createMoveAxis: createMoveAxis,
      createPlaneCornerPickGeometry: createPlaneCornerPickGeometry,
      createPlaneCornerVisual: createPlaneCornerVisual,
      createRotateRing: createRotateRing,
      createScaleAxis: createScaleAxis
    });
    this.scene.add(this._gizmo.root);
    this._gizmoMoveGuideLine = new ThreeRuntime.Line(createLineGeometry(new ThreeRuntime.Vector3(0, 0, 0), new ThreeRuntime.Vector3(0, 0, 0)), configureGizmoMaterial(new ThreeRuntime.LineBasicMaterial({
      color: resolveThemeColor("--white", "--white"),
      transparent: true,
      opacity: 0.76,
      depthWrite: false
    }), {
      transparent: true,
      opacity: 0.76
    }));
    configureGizmoObject(this._gizmoMoveGuideLine);
    this._gizmoMoveGuideLine.visible = false;
    this._gizmoMoveGuideLine.renderOrder = 3;
    this.scene.add(this._gizmoMoveGuideLine);
    this.resize(640, 360);
    this.requestRender();
  }
  resize(_0x5d4844, _0x118aba) {
    const _0x28e425 = Math.max(1, Math.floor(_0x5d4844 || this.container?.clientWidth || 1));
    const _0x3ca509 = Math.max(1, Math.floor(_0x118aba || this.container?.clientHeight || 1));
    this.renderer.setPixelRatio(Math.min(window.devicePixelRatio || 1, 2));
    Scene3dViewProjection.resizeBridgeViewProjection(this, _0x28e425, _0x3ca509);
    this.renderer.setSize(_0x28e425, _0x3ca509, false);
    this.requestRender();
  }
  setViewProjection(_0x12f931 = "perspective", _0x1d1bfa = {}) {
    const _0x526029 = Scene3dViewProjection.switchBridgeViewProjection(this, _0x12f931, _0x1d1bfa);
    this.requestRender();
    return _0x526029;
  }
  readViewProjection() {
    return Scene3dViewProjection.readBridgeViewProjection(this);
  }
  setGridVisible(_0x2545cf) {
    this._gridVisible = _0x2545cf !== false;
    this._syncPanoramaModeVisibility(this._isPanorama360Mode());
    this.requestRender();
  }
  setGroundFillVisible(_0x520d74) {
    this._groundFillVisible = _0x520d74 !== false;
    this._syncPanoramaModeVisibility(this._isPanorama360Mode());
    this.requestRender();
  }
  _isPanorama360Mode(_0xa464dc = this._sceneState) {
    return _0xa464dc?.type === "panorama-360";
  }
  setDraftView(_0x12fce0) {
    this._draftView = _0x12fce0 || null;
    this.requestRender();
  }
  setDefaultSceneFocalLength(_0x558620) {
    const focalLength = PANORAMA_SCENE_CAMERA_CONSTRAINTS.scene.focalLength;
    this._defaultSceneFocalLength = Math.max(focalLength.min, Math.min(focalLength.max, Number(_0x558620) || focalLength.default));
    this.requestRender();
  }
  getDefaultSceneFocalLength() {
    return this._defaultSceneFocalLength;
  }
  clearDraftView() {
    this._draftView = null;
    this.requestRender();
  }
  setDraftObjectTransform(_0x593d75, _0x59b497, _0x315ea8) {
    const _0x4e8238 = _0x593d75 + ":" + _0x59b497;
    const _0x30d567 = hasFiniteQuaternion(_0x315ea8?.quaternion) ? normalizeQuaternionData(_0x315ea8.quaternion, {
      x: 0,
      y: 0,
      z: 0,
      w: 1
    }) : _0x593d75 === "camera" ? normalizeCameraPoseData(_0x315ea8).quaternion : undefined;
    this._draftObjects.set(_0x4e8238, {
      position: {
        ..._0x315ea8.position
      },
      rotation: {
        ..._0x315ea8.rotation
      },
      quaternion: _0x30d567,
      scale: Number.isFinite(_0x315ea8?.scale) || _0x315ea8?.scale && Number.isFinite(_0x315ea8.scale.x) && Number.isFinite(_0x315ea8.scale.y) && Number.isFinite(_0x315ea8.scale.z) ? _0x315ea8.scale : undefined
    });
    this.requestRender();
  }
  setObjectVisualOverride(_0x691ccf, _0x3773e3, _0x5a3e59) {
    const _0x238fff = String(_0x691ccf || "").trim();
    const _0x5ddab8 = String(_0x3773e3 || "").trim();
    if (!_0x238fff || !_0x5ddab8 || !_0x5a3e59?.group) {
      return false;
    }
    this._visualOverrides.set(_0x238fff + ":" + _0x5ddab8, _0x5a3e59);
    this.requestRender();
    return true;
  }
  clearObjectVisualOverride(_0x12b3dc, _0x210dc3) {
    const _0x1ee79d = String(_0x12b3dc || "").trim() + ":" + String(_0x210dc3 || "").trim();
    const _0x5ac239 = this._visualOverrides.delete(_0x1ee79d);
    if (_0x5ac239) {
      this.requestRender();
    }
    return _0x5ac239;
  }
  clearDraftObjectTransform(_0x1ed635, _0x3f040e) {
    this._draftObjects.delete(_0x1ed635 + ":" + _0x3f040e);
    this.requestRender();
  }
  setDraftMannequinBonePose(_0x5efa74, _0x159d4c) {
    const _0x2f4d37 = String(_0x5efa74 || "").trim();
    if (!_0x2f4d37) {
      return;
    }
    this._draftMannequinBonePoses.set(_0x2f4d37, _0x159d4c || {});
    const _0x4466f5 = this._mannequinMap.get(_0x2f4d37);
    if (_0x4466f5?.modelRoot && _0x4466f5.baseBonePose) {
      applyPanoramaCharacterBonePose(_0x4466f5.modelRoot, _0x159d4c, _0x4466f5.baseBonePose);
      _0x4466f5.appliedBonePoseSignature = "draft:" + JSON.stringify(_0x159d4c || {});
    }
    this.requestRender();
  }
  clearDraftMannequinBonePose(_0x528743) {
    const _0xd30006 = String(_0x528743 || "").trim();
    this._draftMannequinBonePoses.delete(_0xd30006);
    const _0x1091a1 = this._mannequinStateById.get(_0xd30006);
    const _0x27ea30 = this._mannequinMap.get(_0xd30006);
    if (_0x1091a1 && _0x27ea30?.modelRoot && _0x27ea30.baseBonePose) {
      applyPanoramaCharacterBonePose(_0x27ea30.modelRoot, _0x1091a1.bonePose, _0x27ea30.baseBonePose);
      _0x27ea30.appliedBonePoseSignature = JSON.stringify(_0x1091a1.bonePose || {});
    }
    this.requestRender();
  }
  clearAllDrafts() {
    this._draftView = null;
    this._draftObjects.clear();
    this._draftMannequinBonePoses?.clear?.();
    this.clearGizmoMoveGuideLine();
    this.requestRender();
  }
  markViewSmoothingWindow(_0x53df0 = VIEW_DAMPING_WINDOW_MS) {
    const _0x3fe740 = Math.max(0, Number(_0x53df0) || VIEW_DAMPING_WINDOW_MS);
    const _0x1f892c = performance.now();
    this._viewSmoothingUntil = Math.max(this._viewSmoothingUntil || 0, _0x1f892c + _0x3fe740);
  }
  readCurrentViewPose() {
    const quaternion = new ThreeRuntime.Vector3(0, 0, -1).applyQuaternion(this.camera.quaternion);
    const bridgePerspectiveFov = Scene3dViewProjection.readBridgePerspectiveFov(this);
    return {
      position: {
        x: this.camera.position.x,
        y: this.camera.position.y,
        z: this.camera.position.z
      },
      rotation: {
        x: this.camera.rotation.x,
        y: this.camera.rotation.y,
        z: this.camera.rotation.z
      },
      quaternion: {
        x: this.camera.quaternion.x,
        y: this.camera.quaternion.y,
        z: this.camera.quaternion.z,
        w: this.camera.quaternion.w
      },
      forward: {
        x: quaternion.x,
        y: quaternion.y,
        z: quaternion.z
      },
      yaw: Math.atan2(quaternion.x, quaternion.z),
      pitch: Math.asin(Math.max(-1, Math.min(1, quaternion.y))),
      fov: bridgePerspectiveFov,
      focalLength: fovToFocalLength(bridgePerspectiveFov),
      projection: this.readViewProjection()
    };
  }
  readObjectFrame(_0x3cad81, _0x2261d4) {
    return readSceneObjectFrame({
      objectType: _0x3cad81,
      objectId: _0x2261d4,
      cubeMap: this._cubeMap,
      mannequinMap: this._mannequinMap,
      cameraMap: this._cameraMap,
      camera: this.camera
    });
  }
  readSelectionFrame() {
    return readSceneSelectionFrame({
      selectionObjects: collectSelectedObjects(this._sceneState),
      cubeMap: this._cubeMap,
      mannequinMap: this._mannequinMap,
      cameraMap: this._cameraMap,
      camera: this.camera
    });
  }
  _resolvePointerRay(_0x47e95c, _0x492bbd) {
    const boundingClientRect = this.renderer.domElement.getBoundingClientRect();
    const vector2 = new ThreeRuntime.Vector2((_0x47e95c - boundingClientRect.left) / boundingClientRect.width * 2 - 1, -((_0x492bbd - boundingClientRect.top) / boundingClientRect.height * 2 - 1));
    const raycaster = new ThreeRuntime.Raycaster();
    raycaster.setFromCamera(vector2, this.camera);
    return raycaster;
  }
  setGizmoHoverHandle(_0x3343cf) {
    const _0x366fe0 = _0x3343cf || null;
    if ((this._gizmo?.hoverHandle || null) === _0x366fe0) {
      return;
    }
    this._gizmo.hoverHandle = _0x366fe0;
    this._applyGizmoHighlight();
    this.requestRender();
  }
  setGizmoActiveHandle(_0x3d2563) {
    const _0xfe0df6 = _0x3d2563 || null;
    const dragLock = _0xfe0df6 === null && this._gizmo?.dragLock;
    if ((this._gizmo?.activeHandle || null) === _0xfe0df6 && !dragLock) {
      return;
    }
    this._gizmo.activeHandle = _0xfe0df6;
    if (_0xfe0df6 === null) {
      this._gizmo.dragLock = null;
    }
    this._applyGizmoHighlight();
    this.requestRender();
  }
  clearGizmoHandleState() {
    if (!this._gizmo) {
      return;
    }
    const hoverHandle = this._gizmo.hoverHandle || this._gizmo.activeHandle || this._gizmo.dragLock;
    this._gizmo.hoverHandle = null;
    this._gizmo.activeHandle = null;
    this._gizmo.dragLock = null;
    if (hoverHandle) {
      this._applyGizmoHighlight();
      this.requestRender();
    }
  }
  setGizmoMoveGuideLine({
    from: _0x19540a,
    to: _0xa649d0
  } = {}) {
    const _gizmoMoveGuideLine = this._gizmoMoveGuideLine;
    if (!_gizmoMoveGuideLine) {
      return;
    }
    const _0x217796 = toVector3Like(_0x19540a, {
      x: 0,
      y: 0,
      z: 0
    });
    const _0x469ade = toVector3Like(_0xa649d0, _0x217796);
    setLineGeometryPoints(_gizmoMoveGuideLine, _0x217796, _0x469ade);
    _gizmoMoveGuideLine.visible = true;
    this.requestRender();
  }
  clearGizmoMoveGuideLine() {
    const _gizmoMoveGuideLine = this._gizmoMoveGuideLine;
    if (!_gizmoMoveGuideLine?.visible) {
      return;
    }
    _gizmoMoveGuideLine.visible = false;
    this.requestRender();
  }
  _clearStableGizmoContext() {
    this._lastStableGizmoSelectionSignature = "";
    this._lastStableGizmoContext = null;
  }
  _cacheStableGizmoContext(_0x401c94, _0x347e58) {
    const transformSelectionSignature = buildTransformSelectionSignature(_0x401c94);
    if (!transformSelectionSignature || !_0x347e58) {
      return;
    }
    this._lastStableGizmoSelectionSignature = transformSelectionSignature;
    this._lastStableGizmoContext = cloneGizmoDisplayContext(_0x347e58);
  }
  _resolveStableGizmoContext(_0x17bfb5) {
    const transformSelectionSignature = buildTransformSelectionSignature(_0x17bfb5);
    if (!transformSelectionSignature) {
      return null;
    }
    if (transformSelectionSignature !== this._lastStableGizmoSelectionSignature) {
      return null;
    }
    return this._lastStableGizmoContext || null;
  }
  pickGizmoHandle(_0x13b39c, _0x1a1934) {
    if (this._isPanorama360Mode()) {
      return null;
    }
    if (!this._gizmo?.root?.visible) {
      return null;
    }
    const visible = this._gizmo?.moveGroup?.visible || this._gizmo?.rotateGroup?.visible || this._gizmo?.scaleGroup?.visible;
    if (!visible) {
      return null;
    }
    const _0x5c5a93 = Array.isArray(this._gizmo.pickMeshes) ? this._gizmo.pickMeshes : [];
    if (_0x5c5a93.length === 0) {
      return null;
    }
    const _0x599d36 = this._resolvePointerRay(_0x13b39c, _0x1a1934);
    const _0xc11d00 = _0x599d36.intersectObjects(_0x5c5a93, true);
    for (const _0x4eae3c of _0xc11d00) {
      let object = _0x4eae3c.object;
      while (object) {
        const gizmoHandleKey = object.userData?.gizmoHandleKey;
        if (gizmoHandleKey) {
          const _0x18b60e = this._gizmo.handles?.get?.(gizmoHandleKey) || null;
          if (!_0x18b60e) {
            return null;
          }
          const currentTool = this._gizmo?.currentTool || "move";
          const _0x368674 = _0x18b60e.mode === "scale-axis" || _0x18b60e.mode === "scale-plane" || _0x18b60e.mode === "scale-uniform";
          const _0x223a03 = currentTool === "move" && (_0x18b60e.mode === "axis" || _0x18b60e.mode === "plane") || currentTool === "rotate" && _0x18b60e.mode === "rotate" || currentTool === "scale" && _0x368674;
          if (!_0x223a03) {
            object = object.parent;
            continue;
          }
          return {
            kind: "gizmo-handle",
            handleKey: gizmoHandleKey,
            mode: _0x18b60e.mode,
            axis: _0x18b60e.axis || null,
            normalAxis: _0x18b60e.normalAxis || null,
            linkedAxes: Array.isArray(_0x18b60e.linkedAxes) ? [..._0x18b60e.linkedAxes] : [],
            point: {
              x: _0x4eae3c.point.x,
              y: _0x4eae3c.point.y,
              z: _0x4eae3c.point.z
            }
          };
        }
        object = object.parent;
      }
    }
    return null;
  }
  beginMoveGizmoDrag({
    handleKey: _0x429a5c,
    clientX: _0x418575,
    clientY: _0x7ea9f9
  } = {}) {
    if (!_0x429a5c) {
      return null;
    }
    const _0x382c49 = this._gizmo?.handles?.get?.(_0x429a5c);
    if (!_0x382c49) {
      return null;
    }
    const _0x4bf14a = this._gizmo.root.position.clone();
    const _0xf3763a = this._gizmo.root.quaternion.clone();
    const _0x4c3148 = _0x382c49.mode === "axis" ? _0x382c49.axis : _0x382c49.normalAxis;
    if (!_0x4c3148) {
      return null;
    }
    const _0x5ddb44 = vectorFromAxisName(_0x4c3148).applyQuaternion(_0xf3763a).normalize();
    let _0x312e9b = _0x5ddb44.clone();
    if (_0x382c49.mode === "axis") {
      const _0x2e22e1 = this.camera.getWorldDirection(new ThreeRuntime.Vector3()).normalize();
      const _0xbdbda6 = new ThreeRuntime.Vector3().crossVectors(_0x2e22e1, _0x5ddb44);
      if (_0xbdbda6.lengthSq() < 0.00001) {
        _0xbdbda6.copy(new ThreeRuntime.Vector3(0, 1, 0).cross(_0x5ddb44));
        if (_0xbdbda6.lengthSq() < 0.00001) {
          _0xbdbda6.copy(new ThreeRuntime.Vector3(1, 0, 0).cross(_0x5ddb44));
        }
      }
      _0x312e9b = new ThreeRuntime.Vector3().crossVectors(_0x5ddb44, _0xbdbda6).normalize();
    }
    if (_0x312e9b.lengthSq() < 0.000001) {
      _0x312e9b = new ThreeRuntime.Vector3(0, 1, 0);
    }
    const _0x4dd58c = new ThreeRuntime.Plane().setFromNormalAndCoplanarPoint(_0x312e9b, _0x4bf14a);
    const _0x208878 = this._resolvePointerRay(_0x418575, _0x7ea9f9);
    const vector3 = new ThreeRuntime.Vector3();
    const _0x32cf90 = _0x208878.ray.intersectPlane(_0x4dd58c, vector3);
    const _0x1135fd = _0x32cf90 ? vector3.clone() : _0x4bf14a.clone();
    return {
      handleKey: _0x429a5c,
      mode: _0x382c49.mode,
      constraint: _0x382c49.mode === "axis" ? _0x382c49.axis : (_0x382c49.linkedAxes || []).join(""),
      axisName: _0x382c49.mode === "axis" ? _0x382c49.axis : null,
      axisWorld: _0x382c49.mode === "axis" ? _0x5ddb44.clone() : null,
      axis: _0x382c49.mode === "axis" ? _0x5ddb44.clone() : null,
      planeNormalWorld: _0x312e9b.clone(),
      planeNormal: _0x312e9b.clone(),
      pivot: _0x4bf14a.clone(),
      gizmoQuaternion: _0xf3763a.clone(),
      startPoint: _0x1135fd.clone(),
      dragPlane: _0x4dd58c
    };
  }
  beginRotateGizmoDrag({
    handleKey: _0x239b34,
    clientX: _0x2d7aa4,
    clientY: _0x3f0b33
  } = {}) {
    if (!_0x239b34) {
      return null;
    }
    const _0x68bdd0 = this._gizmo?.handles?.get?.(_0x239b34);
    if (!_0x68bdd0 || _0x68bdd0.mode !== "rotate") {
      return null;
    }
    const _0x3a3873 = this._resolveGizmoContext(this._sceneState);
    if (!_0x3a3873) {
      return null;
    }
    const _0x27b642 = this._gizmo.root.position.clone();
    const _0x5322e8 = this._gizmo.root.quaternion.clone();
    const _0x44f16a = vectorFromAxisName(_0x68bdd0.axis).applyQuaternion(_0x5322e8).normalize();
    const _0x1e8946 = new ThreeRuntime.Plane().setFromNormalAndCoplanarPoint(_0x44f16a, _0x27b642);
    const _0x39a66f = this._resolvePointerRay(_0x2d7aa4, _0x3f0b33);
    const vector3 = new ThreeRuntime.Vector3();
    const _0x56d979 = _0x39a66f.ray.intersectPlane(_0x1e8946, vector3);
    if (!_0x56d979) {
      return null;
    }
    this._captureGizmoDragLock(_0x3a3873);
    return {
      handleKey: _0x239b34,
      mode: "rotate",
      constraint: _0x68bdd0.axis,
      axisName: _0x68bdd0.axis,
      axisWorld: _0x44f16a.clone(),
      axis: _0x44f16a.clone(),
      pivot: _0x27b642.clone(),
      gizmoQuaternion: _0x5322e8.clone(),
      dragPlane: _0x1e8946,
      startPoint: vector3.clone()
    };
  }
  computeRotateGizmoAngle(_0x26cd4d, _0x4f93ae) {
    if (!_0x26cd4d?.startPoint || !_0x4f93ae) {
      return 0;
    }
    return computeSignedRotationDelta({
      startPoint: {
        x: _0x26cd4d.startPoint.x,
        y: _0x26cd4d.startPoint.y,
        z: _0x26cd4d.startPoint.z
      },
      currentPoint: _0x4f93ae,
      pivot: {
        x: _0x26cd4d.pivot.x,
        y: _0x26cd4d.pivot.y,
        z: _0x26cd4d.pivot.z
      },
      axis: {
        x: _0x26cd4d.axisWorld?.x ?? _0x26cd4d.axis?.x,
        y: _0x26cd4d.axisWorld?.y ?? _0x26cd4d.axis?.y,
        z: _0x26cd4d.axisWorld?.z ?? _0x26cd4d.axis?.z
      }
    });
  }
  beginScaleGizmoDrag({
    handleKey: _0x38d35c,
    clientX: _0x3d05d7,
    clientY: _0x1feb95
  } = {}) {
    if (!_0x38d35c) {
      return null;
    }
    const _0x22b41d = this._gizmo?.handles?.get?.(_0x38d35c);
    if (!_0x22b41d || _0x22b41d.mode !== "scale-axis" && _0x22b41d.mode !== "scale-plane" && _0x22b41d.mode !== "scale-uniform") {
      return null;
    }
    const _0x5e8356 = this._resolveGizmoContext(this._sceneState);
    if (!_0x5e8356) {
      return null;
    }
    const _0x4443e1 = this._gizmo.root.position.clone();
    const _0x474ff2 = this._gizmo.root.quaternion.clone();
    const _0x5ce0f8 = this._resolvePointerRay(_0x3d05d7, _0x1feb95);
    if (_0x22b41d.mode === "scale-plane" || _0x22b41d.mode === "scale-uniform") {
      const _0x7414f2 = this.camera.getWorldDirection(new ThreeRuntime.Vector3()).normalize();
      const _0x36b6ca = new ThreeRuntime.Plane().setFromNormalAndCoplanarPoint(_0x7414f2, _0x4443e1);
      const vector3 = new ThreeRuntime.Vector3();
      const _0x15c431 = _0x5ce0f8.ray.intersectPlane(_0x36b6ca, vector3);
      if (!_0x15c431) {
        return null;
      }
      this._captureGizmoDragLock(_0x5e8356);
      return {
        handleKey: _0x38d35c,
        mode: _0x22b41d.mode,
        constraint: _0x22b41d.mode === "scale-uniform" ? "xyz" : (_0x22b41d.linkedAxes || []).join(""),
        linkedAxes: Array.isArray(_0x22b41d.linkedAxes) ? [..._0x22b41d.linkedAxes] : [],
        pivot: _0x4443e1.clone(),
        axisWorld: null,
        gizmoQuaternion: _0x474ff2.clone(),
        dragPlane: _0x36b6ca,
        startPoint: vector3.clone(),
        startClientX: Number(_0x3d05d7) || 0,
        startClientY: Number(_0x1feb95) || 0,
        referenceDistance: Math.max(0.25, vector3.distanceTo(_0x4443e1))
      };
    }
    const _0x329edd = vectorFromAxisName(_0x22b41d.axis).applyQuaternion(_0x474ff2).normalize();
    const _0xcf4797 = this.camera.getWorldDirection(new ThreeRuntime.Vector3()).normalize();
    let _0x5aab14 = new ThreeRuntime.Vector3().crossVectors(_0xcf4797, _0x329edd);
    if (_0x5aab14.lengthSq() < 0.00001) {
      _0x5aab14 = new ThreeRuntime.Vector3(0, 1, 0).cross(_0x329edd);
      if (_0x5aab14.lengthSq() < 0.00001) {
        _0x5aab14 = new ThreeRuntime.Vector3(1, 0, 0).cross(_0x329edd);
      }
    }
    const _0x20f164 = new ThreeRuntime.Vector3().crossVectors(_0x329edd, _0x5aab14).normalize();
    const _0x87efcd = new ThreeRuntime.Plane().setFromNormalAndCoplanarPoint(_0x20f164, _0x4443e1);
    const vector3 = new ThreeRuntime.Vector3();
    const _0x41e925 = _0x5ce0f8.ray.intersectPlane(_0x87efcd, vector3);
    if (!_0x41e925) {
      return null;
    }
    this._captureGizmoDragLock(_0x5e8356);
    const _0x3785c2 = Math.max(0.35, Math.abs(vector3.clone().sub(_0x4443e1).dot(_0x329edd)), (Number(this._gizmo?.root?.scale?.x) || 1) * 0.9);
    const axisScreenDragMetric = resolveAxisScreenDragMetric({
      pivot: _0x4443e1,
      axisWorld: _0x329edd,
      camera: this.camera,
      domElement: this.renderer?.domElement,
      worldDistance: _0x3785c2
    });
    return {
      handleKey: _0x38d35c,
      mode: "scale-axis",
      constraint: _0x22b41d.axis,
      axisName: _0x22b41d.axis,
      axisWorld: _0x329edd.clone(),
      dragDirectionWorld: _0x329edd.clone(),
      axis: _0x329edd.clone(),
      pivot: _0x4443e1.clone(),
      planeNormalWorld: _0x20f164.clone(),
      gizmoQuaternion: _0x474ff2.clone(),
      dragPlane: _0x87efcd,
      startPoint: vector3.clone(),
      startClientX: Number(_0x3d05d7) || 0,
      startClientY: Number(_0x1feb95) || 0,
      axisScreenDirection: axisScreenDragMetric?.axisScreenDirection || null,
      screenReferencePixels: axisScreenDragMetric?.screenReferencePixels || null,
      referenceDistance: _0x3785c2
    };
  }
  computeScaleGizmoFactor(_0x451ece, event) {
    if (!_0x451ece?.startPoint || !event) {
      return 1;
    }
    if (_0x451ece.mode === "scale-axis") {
      if (_0x451ece.axisScreenDirection && Number.isFinite(Number(event.clientX)) && Number.isFinite(Number(event.clientY))) {
        return computeAxisScaleFactorFromScreenDelta({
          startX: _0x451ece.startClientX,
          startY: _0x451ece.startClientY,
          currentX: event.clientX,
          currentY: event.clientY,
          axisDirection: _0x451ece.axisScreenDirection,
          referencePixels: _0x451ece.screenReferencePixels
        });
      }
      return computeAxisScaleFactor({
        startPoint: {
          x: _0x451ece.startPoint.x,
          y: _0x451ece.startPoint.y,
          z: _0x451ece.startPoint.z
        },
        currentPoint: event,
        pivot: {
          x: _0x451ece.pivot.x,
          y: _0x451ece.pivot.y,
          z: _0x451ece.pivot.z
        },
        axis: {
          x: _0x451ece.axisWorld?.x ?? _0x451ece.axis?.x,
          y: _0x451ece.axisWorld?.y ?? _0x451ece.axis?.y,
          z: _0x451ece.axisWorld?.z ?? _0x451ece.axis?.z
        },
        dragDirection: {
          x: _0x451ece.dragDirectionWorld?.x ?? _0x451ece.axisWorld?.x ?? _0x451ece.axis?.x,
          y: _0x451ece.dragDirectionWorld?.y ?? _0x451ece.axisWorld?.y ?? _0x451ece.axis?.y,
          z: _0x451ece.dragDirectionWorld?.z ?? _0x451ece.axisWorld?.z ?? _0x451ece.axis?.z
        },
        referenceDistance: _0x451ece.referenceDistance
      });
    }
    if (_0x451ece.mode === "scale-uniform" && Number.isFinite(Number(event.clientX)) && Number.isFinite(Number(event.clientY))) {
      const _0xf6337c = Number(event.clientX) - Number(_0x451ece.startClientX || 0);
      const _0x5995b7 = Number(_0x451ece.startClientY || 0) - Number(event.clientY);
      return Math.max(0.001, Math.exp((_0x5995b7 + _0xf6337c * 0.35) / 180));
    }
    return computeUniformScaleFactor({
      startPoint: {
        x: _0x451ece.startPoint.x,
        y: _0x451ece.startPoint.y,
        z: _0x451ece.startPoint.z
      },
      currentPoint: event,
      pivot: {
        x: _0x451ece.pivot.x,
        y: _0x451ece.pivot.y,
        z: _0x451ece.pivot.z
      },
      minDistance: _0x451ece.referenceDistance
    });
  }
  sampleMoveGizmoDragPoint(_0x5ce6d7, _0x29b525, _0x2801c0) {
    if (!_0x5ce6d7?.dragPlane) {
      return null;
    }
    const _0xb89154 = this._resolvePointerRay(_0x29b525, _0x2801c0);
    const vector3 = new ThreeRuntime.Vector3();
    const _0x40dbaf = _0xb89154.ray.intersectPlane(_0x5ce6d7.dragPlane, vector3);
    if (!_0x40dbaf) {
      return null;
    }
    return {
      x: vector3.x,
      y: vector3.y,
      z: vector3.z,
      clientX: _0x29b525,
      clientY: _0x2801c0
    };
  }
  computeMoveGizmoDelta(_0x5c6448, _0x57aacc) {
    if (!_0x5c6448?.startPoint || !_0x57aacc) {
      return null;
    }
    const constrainedMoveDelta = computeConstrainedMoveDelta({
      startPoint: {
        x: _0x5c6448.startPoint.x,
        y: _0x5c6448.startPoint.y,
        z: _0x5c6448.startPoint.z
      },
      currentPoint: _0x57aacc,
      axis: _0x5c6448?.axisWorld ? {
        x: _0x5c6448.axisWorld.x,
        y: _0x5c6448.axisWorld.y,
        z: _0x5c6448.axisWorld.z
      } : _0x5c6448?.axis ? {
        x: _0x5c6448.axis.x,
        y: _0x5c6448.axis.y,
        z: _0x5c6448.axis.z
      } : null,
      planeNormal: {
        x: _0x5c6448?.planeNormalWorld?.x ?? _0x5c6448?.planeNormal?.x,
        y: _0x5c6448?.planeNormalWorld?.y ?? _0x5c6448?.planeNormal?.y,
        z: _0x5c6448?.planeNormalWorld?.z ?? _0x5c6448?.planeNormal?.z
      },
      mode: _0x5c6448.mode
    });
    return constrainedMoveDelta;
  }
  pick(_0x5dc39a, _0x1be2ff) {
    if (this._isPanorama360Mode()) {
      return null;
    }
    if (!this._pickRoots.length) {
      return null;
    }
    const _0x489718 = this._resolvePointerRay(_0x5dc39a, _0x1be2ff);
    const _0x37a363 = _0x489718.intersectObjects(this._pickRoots, false);
    for (const _0x3bcc11 of _0x37a363) {
      let object = _0x3bcc11.object;
      while (object) {
        const _0x5c50cf = this._pickMap.get(object.id);
        if (_0x5c50cf) {
          return {
            ..._0x5c50cf,
            point: {
              x: _0x3bcc11.point.x,
              y: _0x3bcc11.point.y,
              z: _0x3bcc11.point.z
            }
          };
        }
        object = object.parent;
      }
    }
    return null;
  }
  pickObjectsInRect(_0x200661) {
    if (this._isPanorama360Mode()) {
      return [];
    }
    const boundingClientRect = this.renderer.domElement.getBoundingClientRect();
    const _0x4c5c96 = [];
    const _0x305da3 = (_0x20764a, _0x3007f8) => {
      _0x20764a.forEach((_0x3c4a61, _0x208c89) => {
        const vector3 = new ThreeRuntime.Vector3();
        _0x3c4a61.group.getWorldPosition(vector3);
        const _0x47c46f = vector3.clone().project(this.camera);
        if (_0x47c46f.x < -1 || _0x47c46f.x > 1 || _0x47c46f.y < -1 || _0x47c46f.y > 1 || _0x47c46f.z < -1 || _0x47c46f.z > 1) {
          return;
        }
        const _0x26856a = boundingClientRect.left + (_0x47c46f.x + 1) * 0.5 * boundingClientRect.width;
        const _0x6b6e06 = boundingClientRect.top + (1 - _0x47c46f.y) * 0.5 * boundingClientRect.height;
        if (_0x26856a >= _0x200661.left && _0x26856a <= _0x200661.right && _0x6b6e06 >= _0x200661.top && _0x6b6e06 <= _0x200661.bottom) {
          _0x4c5c96.push({
            objectType: _0x3007f8,
            objectId: _0x208c89,
            depth: _0x47c46f.z
          });
        }
      });
    };
    _0x305da3(this._mannequinMap, "mannequin");
    _0x305da3(this._cubeMap, "cube");
    _0x305da3(this._cameraMap, "camera");
    _0x4c5c96.sort((_0x14aed5, _0x3548ae) => _0x14aed5.depth - _0x3548ae.depth);
    return _0x4c5c96;
  }
  resolveDollyAnchor(_0x2e3edb, _0x5bc074) {
    if (this._isPanorama360Mode()) {
      return null;
    }
    const sceneView = this._draftView?.kind === "scene-default" ? this._draftView.sceneView : this._sceneState?.viewport?.sceneView;
    return resolvePointerDollyAnchor({
      raycaster: this._resolvePointerRay(_0x2e3edb, _0x5bc074),
      pickRoots: this._pickRoots,
      sceneView: sceneView,
      camera: this.camera
    });
  }
  intersectGround(_0x4ea959, _0xe6b7ce, _0x3a3760 = 0) {
    if (this._isPanorama360Mode()) {
      return null;
    }
    const _0x2971ad = this._resolvePointerRay(_0x4ea959, _0xe6b7ce);
    const plane = new ThreeRuntime.Plane(new ThreeRuntime.Vector3(0, 1, 0), -_0x3a3760);
    const vector3 = new ThreeRuntime.Vector3();
    const _0x5dd9d3 = _0x2971ad.ray.intersectPlane(plane, vector3);
    if (!_0x5dd9d3) {
      return null;
    }
    return {
      x: vector3.x,
      y: vector3.y,
      z: vector3.z
    };
  }
  async _withCleanCaptureFrame(_0x6be9b8) {
    const _0x51df7d = [this._gizmo?.root, this._gizmoMoveGuideLine, ...Array.from(this._cameraMap.values()).map(_0x239ecb => _0x239ecb?.group)].filter(Boolean);
    const _0x31d71f = _0x51df7d.map(_0x56c8d0 => ({
      object3d: _0x56c8d0,
      visible: _0x56c8d0.visible
    }));
    const _0x56ee80 = [];
    const _0x2b7f00 = _0x48edcd => {
      if (!_0x48edcd || _0x56ee80.some(_0x56e525 => _0x56e525.material === _0x48edcd)) {
        return;
      }
      _0x56ee80.push({
        material: _0x48edcd,
        emissive: _0x48edcd.emissive?.isColor ? _0x48edcd.emissive.clone() : undefined,
        emissiveIntensity: typeof _0x48edcd.emissiveIntensity === "number" ? _0x48edcd.emissiveIntensity : undefined,
        opacity: typeof _0x48edcd.opacity === "number" ? _0x48edcd.opacity : undefined
      });
    };
    this._mannequinMap.forEach(_0x39eb9d => {
      _0x39eb9d?.group?.traverse?.(_0x4f8400 => eachMaterial(_0x4f8400.material, _0x2b7f00));
    });
    this._cubeMap.forEach(_0x13281c => {
      _0x13281c?.group?.traverse?.(_0x10d829 => eachMaterial(_0x10d829.material, _0x2b7f00));
    });
    _0x31d71f.forEach(({
      object3d: _0x47eeda
    }) => {
      _0x47eeda.visible = false;
    });
    this._mannequinMap.forEach(_0x2c25b1 => applyObjectSelectionEmphasis(_0x2c25b1?.group, false));
    this._cubeMap.forEach(_0x58cf42 => applyObjectSelectionEmphasis(_0x58cf42?.group, false));
    try {
      return await _0x6be9b8();
    } finally {
      _0x31d71f.forEach(({
        object3d: _0x1094ad,
        visible: _0x348f78
      }) => {
        _0x1094ad.visible = _0x348f78;
      });
      _0x56ee80.forEach(({
        material: _0x5118c8,
        emissive: _0x276c65,
        emissiveIntensity: _0x1f53ca,
        opacity: _0x5c9347
      }) => {
        if (_0x276c65?.isColor && _0x5118c8.emissive?.isColor) {
          _0x5118c8.emissive.copy(_0x276c65);
        }
        if (typeof _0x1f53ca === "number") {
          _0x5118c8.emissiveIntensity = _0x1f53ca;
        }
        if (typeof _0x5c9347 === "number") {
          _0x5118c8.opacity = _0x5c9347;
        }
        _0x5118c8.needsUpdate = true;
      });
      this.requestRender();
    }
  }
  captureBlob({
    includeEditorOverlays = true
  } = {}) {
    const _0x3ea060 = () => new Promise((_0x6e526b, _0x480733) => {
      this.renderNow();
      const domElement = this.renderer.domElement;
      if (typeof domElement.toBlob === "function") {
        domElement.toBlob(_0x241d6f => {
          if (!_0x241d6f) {
            _0x480733(new Error(panoramaSceneText("errors.captureExportFailed")));
            return;
          }
          _0x6e526b(_0x241d6f);
        }, "image/png");
        return;
      }
      try {
        const _0x4edddf = domElement.toDataURL("image/png");
        const [, _0x368d18] = _0x4edddf.split(",");
        const _0x1eb5c9 = _0x4edddf.slice(_0x4edddf.indexOf(":") + 1, _0x4edddf.indexOf(";"));
        const _0x3c9adc = atob(_0x368d18 || "");
        const uint8Array = new Uint8Array(_0x3c9adc.length);
        for (let _0x25bb91 = 0; _0x25bb91 < _0x3c9adc.length; _0x25bb91 += 1) {
          uint8Array[_0x25bb91] = _0x3c9adc.charCodeAt(_0x25bb91);
        }
        _0x6e526b(new Blob([uint8Array], {
          type: _0x1eb5c9 || "image/png"
        }));
      } catch (error_41247a) {
        _0x480733(error_41247a);
      }
    });
    if (includeEditorOverlays === false) {
      return this._withCleanCaptureFrame(_0x3ea060);
    }
    return _0x3ea060();
  }
  sync(_0x717b23) {
    this._sceneState = _0x717b23;
    this._sceneContentExtent = estimateSceneContentExtent(_0x717b23);
    this._sceneContentBounds = estimateSceneContentBounds(_0x717b23);
    const _0x57697b = this._isPanorama360Mode(_0x717b23);
    this._syncEnvironment(_0x717b23?.environmentMode);
    this._syncPanorama(_0x717b23?.panorama);
    this._syncMannequins(_0x717b23, _0x57697b);
    this._syncCubes(_0x717b23, _0x57697b);
    this._syncCameras(_0x717b23, _0x57697b);
    this._syncGizmo(_0x717b23, _0x57697b);
    this._syncPanoramaModeVisibility(_0x57697b);
    this._syncPanoramaCanvasVisibility(_0x57697b);
    this.requestRender();
  }
  requestRender() {
    if (this._rafId !== null) {
      return;
    }
    this._rafId = requestAnimationFrame(() => {
      this._rafId = null;
      this.renderNow();
    });
  }
  renderNow() {
    if (!this._sceneState) {
      this.renderer.render(this.scene, this.camera);
      return;
    }
    const _0x47d703 = this._isPanorama360Mode(this._sceneState);
    const _0x1ea58d = this._applyRenderView();
    if (!_0x47d703) {
      this._syncInfiniteGrid();
    }
    this._applyDraftObjects();
    if (!_0x47d703) {
      this._applyGizmoPosition();
    }
    this.renderer.render(this.scene, this.camera);
    if (_0x1ea58d?.keepAnimating) {
      this.requestRender();
    }
  }
  dispose() {
    if (this._rafId !== null) {
      cancelAnimationFrame(this._rafId);
      this._rafId = null;
    }
    this._panoramaLoadToken += 1;
    this._abortPanoramaTextureLoad();
    this._cancelPanoramaFullLoad();
    this._smoothedPose = null;
    this._lastRenderTime = 0;
    this._viewSmoothingUntil = 0;
    this._mannequinMap.forEach(_0x22b420 => {
      this.scene.remove(_0x22b420.group);
      disposeObject3D(_0x22b420.group);
    });
    this._cubeMap.forEach(_0xd6e15f => {
      this.scene.remove(_0xd6e15f.group);
      disposeObject3D(_0xd6e15f.group);
    });
    this._cameraMap.forEach(_0x4e5ffb => {
      this.scene.remove(_0x4e5ffb.group);
      disposeObject3D(_0x4e5ffb.group);
    });
    this._mannequinMap.clear();
    this._mannequinStateById.clear();
    this._draftMannequinBonePoses.clear();
    this._cubeMap.clear();
    this._cubeStateById.clear();
    this._cameraMap.clear();
    this._cameraStateById.clear();
    this._visualOverrides.clear();
    this._pickMap.clear();
    this._pickRoots = [];
    this._clearStableGizmoContext();
    this.scene.remove(this._gizmo.root);
    disposeObject3D(this._gizmo.root);
    if (this._panoramaTexture) {
      this._panoramaTexture.dispose();
      this._panoramaTexture = null;
    }
    disposeObject3D(this._panoramaSphere);
    disposeObject3D(this._ground);
    disposeObject3D(this._gridMinor);
    disposeObject3D(this._gridMajor);
    this.scene.clear();
    this.renderer.dispose();
    this.renderer.forceContextLoss?.();
    this.renderer.domElement.remove();
  }
  _syncEnvironment(_0x25b394) {
    const _0x3a07cf = _0x25b394 === "night";
    const themeColor = resolveThemeColor(_0x3a07cf ? "--panorama-scene-fog-night" : "--panorama-scene-fog-day", _0x3a07cf ? "--panorama-scene-fog-night" : "--panorama-scene-fog-day");
    this.scene.background = null;
    this.renderer.setClearColor(0, 0);
    this.scene.fog = this._isPanorama360Mode(this._sceneState) ? null : new ThreeRuntime.Fog(themeColor, _0x3a07cf ? 46 : 58, _0x3a07cf ? 138 : 170);
    this._ambientLight.intensity = _0x3a07cf ? 0.56 : 0.94;
    this._keyLight.intensity = _0x3a07cf ? 0.72 : 1.12;
    this._rimLight.intensity = _0x3a07cf ? 0.2 : 0.16;
    eachMaterial(this._gridMinor.material, _0x5498df => {
      _0x5498df.opacity = _0x3a07cf ? 0.28 : 0.24;
      _0x5498df.color.copy(resolveThemeColor(_0x3a07cf ? "--panorama-scene-grid-night" : "--panorama-scene-grid-day", _0x3a07cf ? "--indigo-35" : "--black-20"));
      _0x5498df.needsUpdate = true;
    });
    eachMaterial(this._gridMajor.material, _0x353f46 => {
      _0x353f46.opacity = _0x3a07cf ? 0.52 : 0.42;
      _0x353f46.color.copy(resolveThemeColor(_0x3a07cf ? "--panorama-scene-grid-night-major" : "--panorama-scene-grid-day-major", _0x3a07cf ? "--indigo-35" : "--black-20"));
      _0x353f46.needsUpdate = true;
    });
    this._ground.material.opacity = _0x3a07cf ? 0.96 : 0.92;
    this._ground.material.color = resolveThemeColor(_0x3a07cf ? "--panorama-scene-ground-night" : "--panorama-scene-ground-day", _0x3a07cf ? "--indigo-12" : "--black-10");
    this._ground.material.needsUpdate = true;
  }
  _syncPanoramaModeVisibility(_0x4c4d9e) {
    this._gridMinor.visible = this._gridVisible !== false && !_0x4c4d9e;
    this._gridMajor.visible = this._gridVisible !== false && !_0x4c4d9e;
    this._ground.visible = this._groundFillVisible !== false && !_0x4c4d9e;
    if (!_0x4c4d9e) {
      return;
    }
    this._gizmo.root.visible = false;
    this.clearGizmoHandleState();
    this._mannequinMap.forEach(_0x5d6d91 => {
      _0x5d6d91.group.visible = false;
      _0x5d6d91.selectionRing.visible = false;
    });
    this._cubeMap.forEach(_0x589ae => {
      _0x589ae.group.visible = false;
      _0x589ae.selectionRing.visible = false;
    });
    this._cameraMap.forEach(_0x59e3a4 => {
      _0x59e3a4.group.visible = false;
    });
    this._panoramaSphere.visible = Boolean(this._panoramaSphere.material?.map);
  }
  _syncPanoramaCanvasVisibility(_0x59caef = this._isPanorama360Mode(this._sceneState)) {
    const domElement = this.renderer?.domElement;
    if (!domElement) {
      return;
    }
    const _0x49cb3c = Boolean(this._panoramaSphere?.material?.map);
    const _0x1d0bdd = _0x59caef && !_0x49cb3c;
    domElement.style.opacity = _0x1d0bdd ? "0" : "1";
    domElement.style.background = "transparent";
    domElement.dataset.panoramaEmpty = _0x1d0bdd ? "1" : "0";
  }
  _syncInfiniteGrid() {
    const _0x3c378b = Number(this.camera?.position?.x) || 0;
    const _0x27c9b3 = Number(this.camera?.position?.z) || 0;
    const stableGridSnap = computeStableGridSnap(_0x3c378b, GRID_MINOR_STEP, this._gridSnapState.minorX, GRID_SNAP_HYSTERESIS);
    const stableGridSnap2 = computeStableGridSnap(_0x27c9b3, GRID_MINOR_STEP, this._gridSnapState.minorZ, GRID_SNAP_HYSTERESIS);
    const stableGridSnap3 = computeStableGridSnap(_0x3c378b, GRID_MAJOR_STEP, this._gridSnapState.majorX, GRID_SNAP_HYSTERESIS);
    const stableGridSnap4 = computeStableGridSnap(_0x27c9b3, GRID_MAJOR_STEP, this._gridSnapState.majorZ, GRID_SNAP_HYSTERESIS);
    this._gridSnapState.minorX = stableGridSnap;
    this._gridSnapState.minorZ = stableGridSnap2;
    this._gridSnapState.majorX = stableGridSnap3;
    this._gridSnapState.majorZ = stableGridSnap4;
    this._gridMinor.position.set(stableGridSnap, 0, stableGridSnap2);
    this._gridMajor.position.set(stableGridSnap3, 0.0002, stableGridSnap4);
    const _0x24141a = Number(this._renderPose?.distance) || 0;
    const _0x5853e5 = Math.max(GRID_BASE_SPAN, Math.abs(Number(this.camera?.position?.y) || 0) * 26, _0x24141a * 28);
    this._ground.position.set(stableGridSnap3, -0.001, stableGridSnap4);
    this._ground.scale.set(_0x5853e5, _0x5853e5, 1);
    const _0x155361 = this._sceneState?.environmentMode === "night";
    const _0x5c67df = _0x155361 ? 0.28 : 0.24;
    const _0x1f4c1d = _0x155361 ? 0.52 : 0.42;
    const _0x5f3914 = Math.abs(Number.isFinite(this._renderPose?.pitch) ? this._renderPose.pitch : Number(this.camera?.rotation?.x) || 0);
    const _0xb5ff47 = clamp01((_0x5f3914 - 0.08) / 0.32);
    const _0x27a473 = 0.18 + _0xb5ff47 * 0.82;
    const _0x238e35 = clamp01((_0x24141a - 8) / 26);
    const _0x2ae453 = 1 - _0x238e35 * 0.52;
    const _0x3119e4 = _0x27a473 * _0x2ae453;
    const _0x19b2aa = _0x5c67df * _0x3119e4;
    const _0xfc9f4f = _0x1f4c1d * (0.32 + _0x3119e4 * 0.68);
    eachMaterial(this._gridMinor.material, _0x2ebb2c => {
      _0x2ebb2c.opacity = _0x19b2aa;
    });
    eachMaterial(this._gridMajor.material, _0xa4df04 => {
      _0xa4df04.opacity = _0xfc9f4f;
    });
  }
  _syncPanorama(_0x3d73b2) {
    const panoramaTextureUrl = normalizePanoramaTextureUrl(_0x3d73b2?.imageUrl, _0x3d73b2?.localPath);
    const panoramaTextureUrl2 = normalizePanoramaTextureUrl(_0x3d73b2?.previewImageUrl, null);
    const _0x281c93 = panoramaTextureUrl || panoramaTextureUrl2;
    if (!_0x281c93) {
      this._panoramaLoadToken += 1;
      this._abortPanoramaTextureLoad();
      this._cancelPanoramaFullLoad();
      this._panoramaSourceKey = "";
      this._loadedPanoramaUrl = "";
      this._pendingPanoramaUrl = "";
      if (this._panoramaTexture) {
        this._panoramaTexture.dispose();
        this._panoramaTexture = null;
      }
      this._panoramaSphere.material.map = null;
      this._panoramaSphere.material.needsUpdate = true;
      this._panoramaSphere.visible = false;
      this._syncPanoramaCanvasVisibility();
      return;
    }
    const _0x432f77 = panoramaTextureUrl2 + "\n" + panoramaTextureUrl;
    if (_0x432f77 !== this._panoramaSourceKey) {
      this._panoramaSourceKey = _0x432f77;
      this._panoramaLoadToken += 1;
      this._abortPanoramaTextureLoad();
      this._pendingPanoramaUrl = "";
      this._cancelPanoramaFullLoad();
    }
    const _panoramaLoadToken = this._panoramaLoadToken;
    const _0x10368f = Boolean(panoramaTextureUrl2 && panoramaTextureUrl2 !== panoramaTextureUrl);
    if (panoramaTextureUrl && panoramaTextureUrl === this._loadedPanoramaUrl) {
      return;
    }
    if (_0x10368f) {
      if (panoramaTextureUrl2 === this._loadedPanoramaUrl) {
        this._schedulePanoramaFullLoad(panoramaTextureUrl, _panoramaLoadToken);
        return;
      }
      if (panoramaTextureUrl2 === this._pendingPanoramaUrl || panoramaTextureUrl === this._pendingPanoramaUrl) {
        return;
      }
      this._loadPanoramaTexture(panoramaTextureUrl2, {
        token: _panoramaLoadToken,
        isPreview: true,
        fullUrl: panoramaTextureUrl
      });
      return;
    }
    if (_0x281c93 === this._loadedPanoramaUrl || _0x281c93 === this._pendingPanoramaUrl) {
      return;
    }
    this._loadPanoramaTexture(_0x281c93, {
      token: _panoramaLoadToken,
      isPreview: Boolean(panoramaTextureUrl2),
      fullUrl: ""
    });
  }
  _loadPanoramaTexture(_0x2b86e4, {
    token: _0x38e13c,
    isPreview = false,
    fullUrl = ""
  } = {}) {
    return loadPanoramaBridgeTexture(this, _0x2b86e4, {
      token: _0x38e13c,
      isPreview: isPreview,
      fullUrl: fullUrl
    });
  }
  _abortPanoramaTextureLoad() {
    abortPanoramaTextureLoad(this);
  }
  _schedulePanoramaFullLoad(_0x3114fc, _0x2ea216) {
    schedulePanoramaFullLoad(this, _0x3114fc, _0x2ea216);
  }
  _cancelPanoramaFullLoad() {
    cancelPanoramaFullLoad(this);
  }
  _resolveMannequinColor(_0x16c580) {
    const blue = PANORAMA_SCENE_COLOR_TOKENS[_0x16c580] || PANORAMA_SCENE_COLOR_TOKENS.blue;
    if (/^#[0-9a-f]{6}$/i.test(String(_0x16c580 || "").trim())) {
      return new ThreeRuntime.Color(_0x16c580);
    } else {
      return resolveThemeColor(blue, "--blue");
    }
  }
  _registerPickable(_0xf31399, _0x1caa67) {
    const _0x3bff95 = (_0x50ccee, _0x163259 = true) => {
      if (!_0x50ccee) {
        return;
      }
      const _0x5cfc00 = _0x163259 && _0x50ccee.visible !== false;
      if (!_0x5cfc00) {
        return;
      }
      if (_0x50ccee.isMesh === true) {
        this._pickMap.set(_0x50ccee.id, _0x1caa67);
        this._pickRoots.push(_0x50ccee);
      }
      for (const _0x407c1c of _0x50ccee.children || []) {
        _0x3bff95(_0x407c1c, _0x5cfc00);
      }
    };
    _0x3bff95(_0xf31399);
  }
  _rebuildPickRoots() {
    this._pickMap.clear();
    this._pickRoots = [];
    this._mannequinMap.forEach((_0x52668a, _0x3dbfb5) => {
      this._registerPickable(_0x52668a.proxyRoot || _0x52668a.group, {
        objectType: "mannequin",
        objectId: _0x3dbfb5
      });
    });
    this._cubeMap.forEach((_0x1c2c3f, _0xa58816) => {
      this._registerPickable(_0x1c2c3f.group, {
        objectType: "cube",
        objectId: _0xa58816
      });
    });
    this._cameraMap?.forEach((_0x2c495f, _0x16099d) => {
      this._registerPickable(_0x2c495f.group, {
        objectType: "camera",
        objectId: _0x16099d
      });
    });
  }
  _loadCharacterModelForVisual(_0x3413e3, _0x2cb683, _0x22531a) {
    if (!_0x3413e3) {
      return;
    }
    const panoramaCharacterGender = resolvePanoramaCharacterGender(_0x22531a);
    const _0x104463 = (_0x3413e3.modelLoadToken || 0) + 1;
    _0x3413e3.modelLoadToken = _0x104463;
    _0x3413e3.modelGender = panoramaCharacterGender;
    _0x3413e3.modelLoadError = null;
    setMannequinProxyMode(_0x3413e3);
    _0x3413e3.modelStyle = this._mannequinStateById.get(_0x2cb683)?.characterStyle || "anatomical";
    createPanoramaCharacterModelInstance(panoramaCharacterGender, {
      style: _0x3413e3.modelStyle
    }).then(_0x42fa25 => {
      if (this._mannequinMap.get(_0x2cb683) !== _0x3413e3 || _0x3413e3.modelLoadToken !== _0x104463) {
        disposeObject3D(_0x42fa25);
        return;
      }
      if (_0x3413e3.modelRoot) {
        _0x3413e3.group.remove(_0x3413e3.modelRoot);
        disposeObject3D(_0x3413e3.modelRoot);
      }
      _0x3413e3.modelMaterial = null;
      _0x3413e3.modelRoot = _0x42fa25;
      _0x3413e3.modelBodyProfileBase = captureCharacterModelBodyProfileBase(_0x42fa25);
      _0x3413e3.group.add(_0x42fa25);
      const _0x555ab3 = this._mannequinStateById.get(_0x2cb683) || {};
      _0x3413e3.baseBonePose = capturePanoramaCharacterBoneBase(_0x42fa25);
      _0x3413e3.appliedBonePoseSignature = JSON.stringify(_0x555ab3.bonePose || {});
      applyPanoramaCharacterBonePose(_0x42fa25, this._draftMannequinBonePoses?.get(_0x2cb683) || _0x555ab3.bonePose, _0x3413e3.baseBonePose);
      const colorKey = _0x555ab3.colorKey;
      applyCharacterClayMaterial(_0x3413e3, this._resolveMannequinColor(colorKey));
      applyCharacterBodyProfile(_0x3413e3, _0x555ab3.bodyProfile);
      setMannequinProxyMode(_0x3413e3);
      this._rebuildPickRoots();
      if (typeof requestAnimationFrame === "function") {
        this.requestRender();
      }
    }).catch(_0x4f378d => {
      if (this._mannequinMap.get(_0x2cb683) !== _0x3413e3 || _0x3413e3.modelLoadToken !== _0x104463) {
        return;
      }
      _0x3413e3.modelLoadError = _0x4f378d || new Error("Quaternius character model failed to load");
      if (_0x3413e3.modelRoot) {
        _0x3413e3.group.remove(_0x3413e3.modelRoot);
        disposeObject3D(_0x3413e3.modelRoot);
        _0x3413e3.modelRoot = null;
      }
      _0x3413e3.modelMaterial = null;
      _0x3413e3.modelBodyProfileBase = null;
      setMannequinProxyMode(_0x3413e3);
      if (typeof requestAnimationFrame === "function") {
        this.requestRender();
      }
    });
  }
  _syncMannequins(_0x28bca4, _0x4738bb = false) {
    const mannequins = _0x28bca4?.mannequins || [];
    const set = new Set(collectSelectedObjectIds(_0x28bca4, "mannequin"));
    const _0x48b2b4 = !_0x4738bb;
    const set2 = new Set();
    mannequins.forEach(_0x2bc375 => {
      set2.add(_0x2bc375.id);
      this._mannequinStateById.set(_0x2bc375.id, _0x2bc375);
      let _0x28aafb = this._mannequinMap.get(_0x2bc375.id);
      if (!_0x28aafb) {
        _0x28aafb = createMannequinVisual(this._resolveMannequinColor(_0x2bc375.colorKey));
        this._mannequinMap.set(_0x2bc375.id, _0x28aafb);
        this.scene.add(_0x28aafb.group);
        this._loadCharacterModelForVisual(_0x28aafb, _0x2bc375.id, _0x2bc375.gender);
      } else if (_0x28aafb.modelGender !== resolvePanoramaCharacterGender(_0x2bc375.gender) || _0x28aafb.modelStyle !== (_0x2bc375.characterStyle || "anatomical")) {
        if (_0x28aafb.modelRoot) {
          _0x28aafb.group.remove(_0x28aafb.modelRoot);
          disposeObject3D(_0x28aafb.modelRoot);
          _0x28aafb.modelRoot = null;
        }
        _0x28aafb.modelBodyProfileBase = null;
        this._loadCharacterModelForVisual(_0x28aafb, _0x2bc375.id, _0x2bc375.gender);
      }
      const _0x37218c = this._resolveMannequinColor(_0x2bc375.colorKey);
      _0x28aafb.material.color.copy(_0x37218c);
      _0x28aafb.headMaterial.color.copy(_0x37218c.clone().offsetHSL(0, 0, 0.08));
      applyGenderShape(_0x28aafb, _0x2bc375.gender);
      applyCharacterBodyProfile(_0x28aafb, _0x2bc375.bodyProfile);
      const _0x374cc5 = this._draftMannequinBonePoses?.get?.(_0x2bc375.id);
      const bonePose = _0x374cc5 || _0x2bc375.bonePose || {};
      const _0x2b397d = _0x374cc5 ? "draft:" + JSON.stringify(bonePose) : JSON.stringify(bonePose);
      if (_0x28aafb.modelRoot && _0x28aafb.baseBonePose && _0x28aafb.appliedBonePoseSignature !== _0x2b397d) {
        applyPanoramaCharacterBonePose(_0x28aafb.modelRoot, bonePose, _0x28aafb.baseBonePose);
        _0x28aafb.appliedBonePoseSignature = _0x2b397d;
      }
      const _0x251acb = this._draftObjects.get("mannequin:" + _0x2bc375.id);
      applyGroupTransform(_0x28aafb.group, _0x251acb || _0x2bc375);
      _0x28aafb.group.position.y = _0x251acb?.position?.y ?? _0x2bc375.position.y ?? 0;
      applyGroupScale(_0x28aafb.group, _0x251acb?.scale ?? _0x2bc375.scale ?? 1);
      const _0x12d5c7 = _0x48b2b4 && _0x28bca4?.ui?.isEditing === true && _0x28bca4?.ui?.showOutline !== false && set.has(_0x2bc375.id);
      _0x28aafb.group.visible = _0x48b2b4;
      _0x28aafb.selectionRing.visible = false;
      setMannequinProxyMode(_0x28aafb);
      applyCharacterClayMaterial(_0x28aafb, _0x37218c);
      applySelectionEmphasis(_0x28aafb.material, _0x12d5c7, 0.18);
      applySelectionEmphasis(_0x28aafb.headMaterial, _0x12d5c7, 0.26);
      applyObjectSelectionEmphasis(_0x28aafb.modelRoot, _0x12d5c7, 0.12);
    });
    for (const [_0x2ee23c, _0x2a054b] of this._mannequinMap.entries()) {
      if (set2.has(_0x2ee23c)) {
        continue;
      }
      this.scene.remove(_0x2a054b.group);
      disposeObject3D(_0x2a054b.group);
      this._mannequinMap.delete(_0x2ee23c);
      this._mannequinStateById.delete(_0x2ee23c);
      this._draftMannequinBonePoses?.delete?.(_0x2ee23c);
    }
    if (this._pickMap) {
      this._rebuildPickRoots();
    }
  }
  _syncCubes(_0x4b87f1, _0x36206e = false) {
    const cubes = _0x4b87f1?.cubes || [];
    const set = new Set(collectSelectedObjectIds(_0x4b87f1, "cube"));
    const _0x57aee9 = !_0x36206e;
    const set2 = new Set();
    cubes.forEach(_0x6c452c => {
      set2.add(_0x6c452c.id);
      this._cubeStateById.set(_0x6c452c.id, _0x6c452c);
      let _0x1e7338 = this._cubeMap.get(_0x6c452c.id);
      const sceneAsset = resolveSceneAsset(_0x6c452c.assetId);
      const _0x38a500 = this._resolveMannequinColor(_0x6c452c.colorKey || sceneAsset?.colorKey);
      const _0x54968a = _0x10e00a => /^#[0-9a-f]{6}$/i.test(String(_0x6c452c.colorKey || "").trim()) ? _0x38a500 : this._resolveMannequinColor(_0x10e00a);
      if (!_0x1e7338 || _0x1e7338.assetId !== sceneAsset?.id) {
        if (_0x1e7338) {
          this.scene.remove(_0x1e7338.group);
          disposeObject3D(_0x1e7338.group);
        }
        _0x1e7338 = createSceneAssetVisual(sceneAsset, _0x38a500, _0x54968a);
        this._cubeMap.set(_0x6c452c.id, _0x1e7338);
        this.scene.add(_0x1e7338.group);
      }
      applySceneAssetColors(_0x1e7338, _0x38a500, _0x54968a);
      const _0x7881ba = this._draftObjects.get("cube:" + _0x6c452c.id);
      const _0x1d69f9 = _0x7881ba || _0x6c452c;
      applyGroupTransform(_0x1e7338.group, _0x1d69f9);
      _0x1e7338.group.position.y = Number(_0x1d69f9?.position?.y) || 0;
      applyGroupScale(_0x1e7338.group, _0x1d69f9?.scale ?? _0x6c452c?.scale ?? 1);
      const _0x23a9a8 = _0x57aee9 && _0x4b87f1?.ui?.isEditing === true && _0x4b87f1?.ui?.showOutline !== false && set.has(_0x6c452c.id);
      _0x1e7338.group.visible = _0x57aee9;
      _0x1e7338.selectionRing.visible = false;
      _0x1e7338.materialsByColorKey.forEach(_0x55cf30 => {
        applySelectionEmphasis(_0x55cf30, _0x23a9a8, 0.22);
      });
      _0x1e7338.edgeMaterialsByColorKey.forEach(_0x1dad0d => {
        _0x1dad0d.opacity = _0x23a9a8 ? 1 : 0.78;
      });
    });
    for (const [_0x388641, _0x26e5c9] of this._cubeMap.entries()) {
      if (set2.has(_0x388641)) {
        continue;
      }
      this.scene.remove(_0x26e5c9.group);
      disposeObject3D(_0x26e5c9.group);
      this._cubeMap.delete(_0x388641);
      this._cubeStateById.delete(_0x388641);
    }
    this._rebuildPickRoots();
  }
  _syncCameras(_0x4753df, _0x1e4dae = false) {
    const _0x1e8e82 = Array.isArray(_0x4753df?.cameras) ? _0x4753df.cameras : [];
    const _0x399014 = _0x4753df?.viewport?.activeView === "camera" && _0x4753df?.viewport?.activeCameraId ? String(_0x4753df.viewport.activeCameraId) : null;
    const _0x2886a2 = this._draftView?.kind === "camera" && this._draftView?.cameraId ? String(this._draftView.cameraId) : null;
    const set = new Set(collectSelectedObjectIds(_0x4753df, "camera"));
    const _0x548702 = !_0x1e4dae && _0x1e8e82.some(_0x40bc30 => {
      if (!_0x40bc30?.id) {
        return false;
      }
      const cameraPoseData = normalizeCameraPoseData(_0x40bc30);
      const _0x41ff1e = cameraPoseToSceneViewFromReference(cameraPoseData, _0x4753df?.viewport?.sceneView);
      return areSceneViewsEquivalent(_0x4753df?.viewport?.sceneView, _0x41ff1e);
    });
    const _0x46f944 = Boolean(_0x399014 || _0x2886a2 || _0x548702);
    const set2 = new Set();
    _0x1e8e82.forEach(_0x44a953 => {
      if (!_0x44a953?.id) {
        return;
      }
      const _0x24587e = String(_0x44a953.id);
      set2.add(_0x24587e);
      this._cameraStateById.set(_0x24587e, _0x44a953);
      let _0x5d337c = this._cameraMap.get(_0x24587e);
      if (!_0x5d337c) {
        _0x5d337c = createCameraVisual();
        this._cameraMap.set(_0x24587e, _0x5d337c);
        this.scene.add(_0x5d337c.group);
      }
      const _0x592f93 = this._draftObjects?.get?.("camera:" + _0x24587e);
      const cameraPoseData = normalizeCameraPoseData(_0x592f93 || _0x44a953);
      _0x5d337c.group.position.set(cameraPoseData.position.x, cameraPoseData.position.y, cameraPoseData.position.z);
      _0x5d337c.group.quaternion.set(cameraPoseData.quaternion.x, cameraPoseData.quaternion.y, cameraPoseData.quaternion.z, cameraPoseData.quaternion.w);
      const _0x487e65 = set.has(_0x24587e);
      _0x5d337c.group.visible = !_0x1e4dae && (!_0x46f944 || _0x487e65);
      _0x5d337c.bodyMaterial.opacity = _0x487e65 ? 1 : 0.8;
      _0x5d337c.helperLineMaterial.opacity = _0x487e65 ? 1 : 0.8;
    });
    for (const [_0xe36ad3, _0x5b617f] of this._cameraMap.entries()) {
      if (set2.has(_0xe36ad3)) {
        continue;
      }
      this.scene.remove(_0x5b617f.group);
      disposeObject3D(_0x5b617f.group);
      this._cameraMap.delete(_0xe36ad3);
      this._cameraStateById.delete(_0xe36ad3);
    }
    if (this._pickMap) {
      this._rebuildPickRoots();
    }
  }
  _resolveGizmoContext(_0xf92493) {
    const selectedObjects = collectSelectedObjects(_0xf92493);
    if (selectedObjects.length === 0) {
      return null;
    }
    const activeTransformTool = resolveActiveTransformTool(_0xf92493);
    const _0x281710 = selectedObjects.map(_0x10e434 => ({
      objectType: _0x10e434.objectType,
      id: _0x10e434.objectId,
      item: this._draftObjects.get(_0x10e434.objectType + ":" + _0x10e434.objectId) || this._getObjectStateByObjectType(_0x10e434.objectType, _0x10e434.objectId),
      visual: this._getVisualByObjectType(_0x10e434.objectType, _0x10e434.objectId)
    })).filter(_0x788963 => !!_0x788963.visual && !!_0x788963.item);
    if (_0x281710.length === 0) {
      return null;
    }
    _0x281710.forEach(_0x556243 => {
      _0x556243.pivotWorld = resolveObjectToolPivot(_0x556243.item, _0x556243.visual, activeTransformTool, _0x556243.objectType);
      _0x556243.orientationQuaternion = resolveObjectOrientationQuaternion(_0x556243.item, _0x556243.visual);
    });
    const _0x31fa1b = _0xf92493?.selection?.selectedObjectType === "cube" || _0xf92493?.selection?.selectedObjectType === "mannequin" || _0xf92493?.selection?.selectedObjectType === "camera" ? _0xf92493.selection.selectedObjectType : null;
    const selectedObjectId = _0xf92493?.selection?.selectedObjectId || null;
    const _0x5afe9b = selectedObjectId && _0x31fa1b ? _0x281710.find(_0x41ad35 => _0x41ad35.objectType === _0x31fa1b && _0x41ad35.id === selectedObjectId) || null : null;
    const _0x3de741 = _0x5afe9b || _0x281710[0];
    const vector3 = new ThreeRuntime.Vector3();
    const _0x2927a2 = _0x281710.length > 1;
    if (_0x2927a2) {
      _0x281710.forEach(_0x29e4fb => {
        vector3.add(_0x29e4fb.pivotWorld);
      });
      vector3.multiplyScalar(1 / _0x281710.length);
    } else if (_0x3de741?.pivotWorld) {
      vector3.copy(_0x3de741.pivotWorld);
    }
    const fallbackBounds = _0x2927a2 ? measureVisualBoundsForSelection(_0x281710) || createFallbackBounds() : measureVisualBounds(_0x3de741.visual) || createFallbackBounds();
    const gizmoWorldMetrics = computeGizmoWorldMetrics(fallbackBounds, vector3);
    const {
      orientationQuaternion: orientationQuaternion,
      usesLocalOrientation: usesLocalOrientation
    } = resolveSelectionGizmoOrientation(_0x281710, _0x3de741, _0x2927a2);
    const objectType = _0x3de741?.objectType || null;
    const _0x419efd = _0x281710.filter(_0x19745b => _0x19745b.objectType === objectType).map(_0x3ac63e => _0x3ac63e.id);
    return {
      selectedObjectType: objectType,
      selectedIds: _0x419efd,
      selectedObjects: _0x281710.map(_0x58fb77 => ({
        objectType: _0x58fb77.objectType,
        objectId: _0x58fb77.id
      })),
      selectedVisuals: _0x281710,
      activeEntry: _0x3de741,
      isMultiSelection: _0x2927a2,
      pivot: vector3.clone(),
      position: vector3.clone(),
      orientationQuaternion: orientationQuaternion,
      usesLocalOrientation: usesLocalOrientation,
      bounds: fallbackBounds,
      gizmoWorldMetrics: gizmoWorldMetrics
    };
  }
  _computeWorldUnitsPerPixelAt(_0x38ee82) {
    if (!_0x38ee82 || !this.camera?.position) {
      return 0;
    }
    const _0xe3366a = Math.max(1, Number(this.renderer?.domElement?.clientHeight) || Number(this.renderer?.domElement?.height) || 1);
    return Scene3dViewProjection.computeScene3DWorldUnitsPerPixel(this.camera, _0xe3366a, _0x38ee82);
  }
  _computeScreenConstantGizmoScale(_0xaa4113, _0x3e613b = 104) {
    const _0xb8acd5 = this._computeWorldUnitsPerPixelAt(_0xaa4113);
    if (!(_0xb8acd5 > 0)) {
      return 1;
    }
    return Math.max(0.35, Math.min(6, _0xb8acd5 * _0x3e613b));
  }
  _captureGizmoDragLock(_0x6426b6) {
    if (!this._gizmo || !_0x6426b6) {
      return null;
    }
    const _0x3bae6c = this._gizmo.root.position.clone();
    const _0x186c03 = this._gizmo.root.quaternion.clone();
    const _0x7b690d = {
      box: _0x6426b6.bounds?.box?.clone?.() || createFallbackBounds().box,
      size: _0x6426b6.bounds?.size?.clone?.() || new ThreeRuntime.Vector3(1, 1, 1),
      sphere: _0x6426b6.bounds?.sphere ? new ThreeRuntime.Sphere(_0x6426b6.bounds.sphere.center?.clone?.() || new ThreeRuntime.Vector3(), Number(_0x6426b6.bounds.sphere.radius) || 0) : new ThreeRuntime.Sphere(new ThreeRuntime.Vector3(0, 0.5, 0), Math.sqrt(0.75)),
      extents: {
        x: Number(_0x6426b6.bounds?.extents?.x) || 0,
        y: Number(_0x6426b6.bounds?.extents?.y) || 0,
        z: Number(_0x6426b6.bounds?.extents?.z) || 0
      }
    };
    const _0x95fac8 = {
      extents: {
        x: Number(_0x6426b6.gizmoWorldMetrics?.extents?.x) || 0,
        y: Number(_0x6426b6.gizmoWorldMetrics?.extents?.y) || 0,
        z: Number(_0x6426b6.gizmoWorldMetrics?.extents?.z) || 0
      },
      maxExtent: Number(_0x6426b6.gizmoWorldMetrics?.maxExtent) || 0.01,
      sphereRadius: Number(_0x6426b6.gizmoWorldMetrics?.sphereRadius) || 0.01,
      margin: Number(_0x6426b6.gizmoWorldMetrics?.margin) || GIZMO_MARGIN_WORLD_MIN
    };
    const _0x498e74 = {
      ..._0x6426b6,
      position: _0x3bae6c,
      pivot: _0x6426b6.pivot?.clone?.() || _0x3bae6c.clone(),
      orientationQuaternion: _0x186c03,
      bounds: _0x7b690d,
      gizmoWorldMetrics: _0x95fac8
    };
    const _0x153ec1 = this._computeScreenConstantGizmoScale(_0x3bae6c);
    this._gizmo.dragLock = {
      context: _0x498e74,
      position: _0x3bae6c.clone(),
      orientationQuaternion: _0x186c03.clone(),
      bounds: _0x7b690d,
      gizmoWorldMetrics: _0x95fac8,
      scale: _0x153ec1
    };
    return this._gizmo.dragLock;
  }
  _applyGizmoLayoutFromContext(_0x24f808, _0x355bbe) {
    const baseLayout = this._gizmo?.baseLayout;
    const gizmoWorldMetrics = _0x24f808?.gizmoWorldMetrics;
    if (!baseLayout || !gizmoWorldMetrics) {
      return;
    }
    const extents = gizmoWorldMetrics.extents;
    const margin = gizmoWorldMetrics.margin;
    const _0x1912c7 = Math.max(0.01, Number(gizmoWorldMetrics.maxExtent) || 0.01);
    const _0x4b319c = Math.max(0.001, Number(_0x355bbe) || 1);
    const _0x5812f7 = GIZMO_MOVE_HEAD_LENGTH * 0.5;
    const _0xe6ef00 = GIZMO_SCALE_HEAD_SIZE * 0.5;
    const _0x3c607b = GIZMO_MOVE_PICK_LENGTH - GIZMO_BASE_AXIS_LENGTH;
    const _0x109697 = GIZMO_SCALE_PICK_LENGTH - GIZMO_BASE_SCALE_LENGTH;
    const _0x5ef8bc = {
      x: extents.x + margin,
      y: extents.y + margin,
      z: extents.z + margin
    };
    ["x", "y", "z"].forEach(_0x3551f8 => {
      const _0x5f3c36 = this._gizmo?.moveAxes?.[_0x3551f8];
      const _0x4cd0d0 = this._gizmo?.scaleAxes?.[_0x3551f8];
      const _0x30dd6b = Math.max(baseLayout.axisLength, _0x5ef8bc[_0x3551f8] / _0x4b319c);
      const _0x16720f = Math.max(GIZMO_MOVE_SHAFT_LENGTH, _0x30dd6b - _0x5812f7);
      const _0x451e85 = Math.max(GIZMO_MOVE_PICK_LENGTH, _0x30dd6b + _0x3c607b);
      if (_0x5f3c36?.shaftLine) {
        setAxisLineEnd(_0x5f3c36.shaftLine, _0x3551f8, _0x16720f);
      }
      if (_0x5f3c36?.headMesh) {
        setAxisHandleLayout(_0x5f3c36.headMesh, _0x30dd6b - _0x5812f7, _0x5812f7);
      }
      if (_0x5f3c36?.pickMesh) {
        setAxisHandleLayout(_0x5f3c36.pickMesh, _0x451e85 * 0.5);
        _0x5f3c36.pickMesh.scale.set(1, _0x451e85 / GIZMO_MOVE_PICK_LENGTH, 1);
      }
      const scaleLength = baseLayout.scaleLength;
      const _0x4ea5cb = Math.max(GIZMO_SCALE_SHAFT_LENGTH, scaleLength - _0xe6ef00);
      const _0x322015 = Math.max(GIZMO_SCALE_PICK_LENGTH, scaleLength + _0x109697);
      if (_0x4cd0d0?.shaftLine) {
        setAxisLineEnd(_0x4cd0d0.shaftLine, _0x3551f8, _0x4ea5cb);
      }
      if (_0x4cd0d0?.headMesh) {
        setAxisHandleLayout(_0x4cd0d0.headMesh, scaleLength - _0xe6ef00, _0xe6ef00);
      }
      if (_0x4cd0d0?.pickMesh) {
        setAxisHandleLayout(_0x4cd0d0.pickMesh, _0x322015 * 0.5);
        _0x4cd0d0.pickMesh.scale.set(1, _0x322015 / GIZMO_SCALE_PICK_LENGTH, 1);
      }
    });
    ["x", "y", "z"].forEach(_0xee11e6 => {
      const _0x44fd09 = this._gizmo?.rotateRings?.[_0xee11e6];
      if (_0x44fd09?.group) {
        _0x44fd09.group.scale.setScalar(1);
      }
    });
    const _0x911e69 = Math.max(baseLayout.planeOffset * 0.5, margin * 0.42);
    const _0x34089e = Math.max(baseLayout.planeOffset, (extents.x + _0x911e69) / _0x4b319c);
    const _0x4b1496 = Math.max(baseLayout.planeOffset, (extents.y + _0x911e69) / _0x4b319c);
    const _0x42a7ab = Math.max(baseLayout.planeOffset, (extents.z + _0x911e69) / _0x4b319c);
    const _0x35cda0 = baseLayout.planeSize * 0.86;
    const _0x5419d2 = Math.max(baseLayout.planeSize * 1.2, _0x1912c7 / _0x4b319c * 0.32);
    const _0x5f5d18 = (_0x10cc72, _0x147729) => Math.max(_0x35cda0, Math.min(_0x5419d2, Math.min(_0x10cc72, _0x147729) * 0.34));
    const _0x262107 = _0x5f5d18(_0x34089e, _0x4b1496);
    const _0x3bd6a3 = _0x5f5d18(_0x34089e, _0x42a7ab);
    const _0x22b431 = _0x5f5d18(_0x4b1496, _0x42a7ab);
    const _0x370c7d = Math.max(baseLayout.planeSize * 0.18, margin * 0.28) / _0x4b319c;
    const _0x5a7334 = (_0x2f0635, _0x278005, _0x1bd5d8, _0xa30ffa, _0x406b22, _0x5675ba = 1, _0x2b94b0 = 1) => {
      if (!_0x2f0635) {
        return;
      }
      const _0x303636 = _0x406b22 / Math.max(0.001, baseLayout.planeSize);
      if (_0x2f0635.visualGroup) {
        _0x2f0635.visualGroup.position.set(_0x278005, _0x1bd5d8, _0xa30ffa);
        _0x2f0635.visualGroup.scale.set(_0x5675ba * _0x303636, _0x2b94b0 * _0x303636, _0x303636);
      }
      if (_0x2f0635.pickMesh) {
        _0x2f0635.pickMesh.position.set(_0x278005, _0x1bd5d8, _0xa30ffa);
        _0x2f0635.pickMesh.scale.setScalar(_0x303636);
      }
    };
    const _0x3348ab = (_0x55c48a, _0xc83470) => {
      const _0x1be299 = _0x55c48a?.[_0xc83470 + "xy"];
      if (_0x1be299) {
        _0x5a7334(_0x1be299, _0x34089e, _0x4b1496, _0x370c7d, _0x262107, 1, 1);
      }
      const _0x2523ba = _0x55c48a?.[_0xc83470 + "xz"];
      if (_0x2523ba) {
        _0x5a7334(_0x2523ba, _0x34089e, _0x370c7d, _0x42a7ab, _0x3bd6a3, 1, 1);
      }
      const _0x18d3bf = _0x55c48a?.[_0xc83470 + "yz"];
      if (_0x18d3bf) {
        _0x5a7334(_0x18d3bf, _0x370c7d, _0x4b1496, _0x42a7ab, _0x22b431, 1, 1);
      }
    };
    _0x3348ab(this._gizmo?.planeHandles, "plane-");
    _0x3348ab(this._gizmo?.scalePlaneHandles, "scale-plane-");
  }
  _applyGizmoOrientationFromContext(_0xa6888c, _0x2d97c = "local") {
    if (!this._gizmo?.root?.quaternion) {
      return;
    }
    if (!_0xa6888c) {
      this._gizmo.root.quaternion.identity();
      return;
    }
    const _0x8d6fb3 = this._gizmo?.currentTool === "scale" || _0x2d97c === "local";
    if (!_0x8d6fb3) {
      this._gizmo.root.quaternion.identity();
      return;
    }
    if (_0xa6888c.isMultiSelection && _0xa6888c.usesLocalOrientation !== true) {
      this._gizmo.root.quaternion.identity();
      return;
    }
    if (_0xa6888c.orientationQuaternion) {
      this._gizmo.root.quaternion.copy(_0xa6888c.orientationQuaternion);
      return;
    }
    this._gizmo.root.quaternion.identity();
  }
  _syncGizmo(_0x2d2cee, _0x2ccb21 = false) {
    if (_0x2ccb21 || _0x2d2cee?.mode !== "scene") {
      this._gizmo.root.visible = false;
      this._clearStableGizmoContext();
      this.clearGizmoHandleState();
      return;
    }
    if (!_0x2d2cee?.ui?.isEditing) {
      this._gizmo.root.visible = false;
      this._clearStableGizmoContext();
      this.clearGizmoHandleState();
      return;
    }
    const activeTransformTool = resolveActiveTransformTool(_0x2d2cee);
    this._gizmo.currentTool = activeTransformTool;
    this._gizmo.root.visible = activeTransformTool === "move" || activeTransformTool === "rotate" || activeTransformTool === "scale";
    if (!this._gizmo.root.visible) {
      this._clearStableGizmoContext();
      this.clearGizmoHandleState();
      return;
    }
    const transformSelectionSignature = buildTransformSelectionSignature(_0x2d2cee);
    if (!transformSelectionSignature) {
      this._gizmo.root.visible = false;
      this._clearStableGizmoContext();
      this.clearGizmoHandleState();
      return;
    }
    const _0xde2bd1 = this._resolveGizmoContext(_0x2d2cee);
    const _0x1b111b = _0xde2bd1 || this._resolveStableGizmoContext(_0x2d2cee);
    if (!_0x1b111b) {
      this._gizmo.root.visible = false;
      this.clearGizmoHandleState();
      return;
    }
    if (_0xde2bd1) {
      this._cacheStableGizmoContext(_0x2d2cee, _0xde2bd1);
    }
    this._gizmo.moveGroup.visible = activeTransformTool === "move";
    this._gizmo.rotateGroup.visible = activeTransformTool === "rotate";
    this._gizmo.scaleGroup.visible = activeTransformTool === "scale";
    this._gizmo.root.position.copy(_0x1b111b.position);
    this._applyGizmoOrientationFromContext(_0x1b111b, _0x2d2cee?.ui?.transformSpace);
    this._applyGizmoHighlight();
  }
  _applyGizmoPosition() {
    if (!this._sceneState?.ui?.isEditing) {
      return;
    }
    if (!this._gizmo.root.visible) {
      return;
    }
    const dragLock = this._gizmo.dragLock;
    if (dragLock) {
      this._gizmo.root.position.copy(dragLock.position);
      this._gizmo.root.quaternion.copy(dragLock.orientationQuaternion);
      this._gizmo.root.scale.setScalar(dragLock.scale);
      this._applyGizmoLayoutFromContext(dragLock.context, dragLock.scale);
      return;
    }
    const _0x454440 = this._resolveGizmoContext(this._sceneState);
    const _0x1eb840 = _0x454440 || this._resolveStableGizmoContext(this._sceneState);
    if (!_0x1eb840) {
      return;
    }
    if (_0x454440) {
      this._cacheStableGizmoContext(this._sceneState, _0x454440);
    }
    this._gizmo.root.position.copy(_0x1eb840.position);
    this._applyGizmoOrientationFromContext(_0x1eb840, this._sceneState?.ui?.transformSpace);
    const _0x43483b = this._computeScreenConstantGizmoScale(_0x1eb840.position);
    this._gizmo.root.scale.setScalar(_0x43483b);
    this._applyGizmoLayoutFromContext(_0x1eb840, _0x43483b);
  }
  _applyGizmoHighlight() {
    const hoverHandle = this._gizmo?.hoverHandle || null;
    const activeHandle = this._gizmo?.activeHandle || null;
    const _0x223357 = _0x3366a7 => {
      const set = new Set();
      if (!_0x3366a7) {
        return set;
      }
      set.add(_0x3366a7);
      const _0x4cebff = this._gizmo?.handles?.get?.(_0x3366a7) || null;
      if (_0x4cebff?.mode === "plane") {
        (_0x4cebff.linkedAxes || []).forEach(_0x2cb81c => {
          if (_0x2cb81c) {
            set.add("axis-" + _0x2cb81c);
          }
        });
      }
      return set;
    };
    const _0x10c8cc = _0x223357(activeHandle);
    const _0xb18d9e = _0x223357(hoverHandle);
    this._gizmo?.handles?.forEach((_0x584dea, _0x30e419) => {
      const _0x465cd5 = _0x10c8cc.has(_0x30e419);
      const _0x33f956 = !_0x465cd5 && _0xb18d9e.has(_0x30e419);
      const _0x29c1ac = _0x465cd5 ? 0.52 : _0x33f956 ? 0.3 : 0;
      const _0x11530e = _0x465cd5 ? 1 : _0x33f956 ? 0.92 : 0.8;
      (_0x584dea.visuals || []).forEach(_0x552d13 => {
        const material = _0x552d13?.material;
        const color = _0x552d13?.color;
        if (!material?.color || !color) {
          return;
        }
        material.color.copy(color).lerp(new ThreeRuntime.Color(16777215), _0x29c1ac);
        if (typeof _0x552d13.opacity === "number" && "opacity" in material) {
          material.opacity = _0x552d13.opacity * _0x11530e;
        }
        material.needsUpdate = true;
      });
    });
  }
  _applyRenderView() {
    const _0x5bb97d = this._resolveTargetRenderPose();
    const _0x3d6aed = performance.now();
    const _0x2f14cb = this._shouldSmoothTargetPose(_0x5bb97d, _0x3d6aed);
    const _0x4618f6 = _0x2f14cb ? this._applyPoseSmoothing(_0x5bb97d, _0x3d6aed) : cloneRenderPose(_0x5bb97d);
    const _0x3018d9 = _0x2f14cb && measurePoseDistance(_0x4618f6, _0x5bb97d) > POSE_SETTLE_EPSILON;
    if (!_0x2f14cb || !_0x3018d9) {
      this._smoothedPose = cloneRenderPose(_0x5bb97d);
      this._lastRenderTime = _0x3d6aed;
    }
    this._renderPose = _0x4618f6;
    this._commitCameraFromPose(_0x4618f6);
    return {
      keepAnimating: _0x3018d9
    };
  }
  _resolveTargetRenderPose() {
    const _sceneState = this._sceneState;
    const _draftView = this._draftView;
    const _0x557234 = this._isPanorama360Mode(_sceneState);
    let _0x3581b4;
    if (_0x557234) {
      const panoramaView = _draftView?.kind === "panorama-default" ? _draftView.panoramaView || _sceneState?.viewport?.panoramaView : _sceneState?.viewport?.panoramaView;
      _0x3581b4 = resolvePanoramaViewPose(panoramaView, {
        x: 0,
        y: 0,
        z: 0
      });
    } else if (_draftView?.kind === "camera") {
      const cameraPoseData = normalizeCameraPoseData(_draftView);
      _0x3581b4 = {
        kind: "camera",
        position: cameraPoseData.position,
        quaternion: cameraPoseData.quaternion,
        rotation: cameraPoseData.rotation,
        fov: cameraPoseData.fov
      };
    } else if (_draftView?.kind === "scene-default") {
      _0x3581b4 = resolveSceneCameraPose(_draftView.sceneView || _sceneState.viewport.sceneView, Number.isFinite(Number(_draftView.fov)) ? Number(_draftView.fov) : focalLengthToFov(this._defaultSceneFocalLength));
    } else if (_draftView?.kind === "panorama-default") {
      _0x3581b4 = resolvePanoramaViewPose(_draftView.panoramaView || _sceneState.viewport.panoramaView);
    } else if (_sceneState.mode === "panorama") {
      _0x3581b4 = resolvePanoramaViewPose(_sceneState.viewport.panoramaView);
    } else if (_sceneState?.viewport?.activeView === "camera" && _sceneState?.viewport?.activeCameraId) {
      _0x3581b4 = resolveSceneCameraPose(_sceneState.viewport.sceneView, focalLengthToFov(this._defaultSceneFocalLength));
    } else {
      _0x3581b4 = resolveSceneCameraPose(_sceneState.viewport.sceneView, focalLengthToFov(this._defaultSceneFocalLength));
    }
    return _0x3581b4;
  }
  _shouldSmoothTargetPose(_0x3c8903, _0x3708c3 = performance.now()) {
    if (this._draftView?.disableSmoothing === true) {
      return false;
    }
    if (!_0x3c8903 || _0x3c8903.kind === "camera") {
      return false;
    }
    if (_0x3708c3 <= (this._viewSmoothingUntil || 0)) {
      return true;
    }
    if (!this._smoothedPose || this._smoothedPose.kind !== _0x3c8903.kind) {
      return false;
    }
    return measurePoseDistance(this._smoothedPose, _0x3c8903) > POSE_SETTLE_EPSILON;
  }
  _applyPoseSmoothing(_0x39d56e, _0x15fdff = performance.now()) {
    if (!this._smoothedPose || this._smoothedPose.kind !== _0x39d56e.kind) {
      this._smoothedPose = cloneRenderPose(_0x39d56e);
      this._lastRenderTime = _0x15fdff;
      return cloneRenderPose(_0x39d56e);
    }
    const _0x2e2ccc = Math.min(VIEW_DAMPING_MAX_DT_MS, Math.max(0, _0x15fdff - (this._lastRenderTime || _0x15fdff)));
    this._lastRenderTime = _0x15fdff;
    const _smoothedPose = this._smoothedPose;
    if (_0x39d56e.kind === "panorama-default") {
      _smoothedPose.position.x = dampScalar(_smoothedPose.position.x, _0x39d56e.position.x, _0x2e2ccc, VIEW_DAMPING_TIME_CONSTANT_MS);
      _smoothedPose.position.y = dampScalar(_smoothedPose.position.y, _0x39d56e.position.y, _0x2e2ccc, VIEW_DAMPING_TIME_CONSTANT_MS);
      _smoothedPose.position.z = dampScalar(_smoothedPose.position.z, _0x39d56e.position.z, _0x2e2ccc, VIEW_DAMPING_TIME_CONSTANT_MS);
      _smoothedPose.yaw = dampAngle(_smoothedPose.yaw, _0x39d56e.yaw, _0x2e2ccc, VIEW_DAMPING_TIME_CONSTANT_MS);
      _smoothedPose.pitch = dampScalar(_smoothedPose.pitch, _0x39d56e.pitch, _0x2e2ccc, VIEW_DAMPING_TIME_CONSTANT_MS);
      _smoothedPose.fov = dampScalar(_smoothedPose.fov, _0x39d56e.fov, _0x2e2ccc, VIEW_DAMPING_TIME_CONSTANT_MS);
      return cloneRenderPose(_smoothedPose);
    }
    _smoothedPose.position.x = dampScalar(_smoothedPose.position.x, _0x39d56e.position.x, _0x2e2ccc, VIEW_DAMPING_TIME_CONSTANT_MS);
    _smoothedPose.position.y = dampScalar(_smoothedPose.position.y, _0x39d56e.position.y, _0x2e2ccc, VIEW_DAMPING_TIME_CONSTANT_MS);
    _smoothedPose.position.z = dampScalar(_smoothedPose.position.z, _0x39d56e.position.z, _0x2e2ccc, VIEW_DAMPING_TIME_CONSTANT_MS);
    _smoothedPose.target.x = dampScalar(_smoothedPose.target.x, _0x39d56e.target.x, _0x2e2ccc, VIEW_DAMPING_TIME_CONSTANT_MS);
    _smoothedPose.target.y = dampScalar(_smoothedPose.target.y, _0x39d56e.target.y, _0x2e2ccc, VIEW_DAMPING_TIME_CONSTANT_MS);
    _smoothedPose.target.z = dampScalar(_smoothedPose.target.z, _0x39d56e.target.z, _0x2e2ccc, VIEW_DAMPING_TIME_CONSTANT_MS);
    _smoothedPose.fov = dampScalar(_smoothedPose.fov, _0x39d56e.fov, _0x2e2ccc, VIEW_DAMPING_TIME_CONSTANT_MS);
    _smoothedPose.yaw = _0x39d56e.yaw;
    _smoothedPose.pitch = _0x39d56e.pitch;
    _smoothedPose.distance = _0x39d56e.distance;
    return cloneRenderPose(_smoothedPose);
  }
  _commitCameraFromPose(_0x4fe7c6) {
    if (!_0x4fe7c6) {
      return;
    }
    const _0x113948 = _0x4fe7c6?.kind === "panorama-default" ? 55 : 58;
    if (Scene3dViewProjection.applyBridgeCameraProjection(this, _0x4fe7c6, _0x113948)) {
      return;
    }
    if (_0x4fe7c6.kind === "camera") {
      const cameraPoseData = normalizeCameraPoseData(_0x4fe7c6);
      this.camera.position.set(cameraPoseData.position.x, cameraPoseData.position.y, cameraPoseData.position.z);
      this.camera.quaternion.set(cameraPoseData.quaternion.x, cameraPoseData.quaternion.y, cameraPoseData.quaternion.z, cameraPoseData.quaternion.w);
      return;
    }
    if (_0x4fe7c6.kind === "panorama-default") {
      const _0x246a2e = forwardVectorFromYawPitch(_0x4fe7c6.yaw, _0x4fe7c6.pitch);
      this.camera.position.set(0, 0, 0);
      this.camera.lookAt(_0x246a2e.x, _0x246a2e.y, _0x246a2e.z);
      return;
    }
    this.camera.position.set(_0x4fe7c6.position.x, _0x4fe7c6.position.y, _0x4fe7c6.position.z);
    this.camera.lookAt(_0x4fe7c6.target.x, _0x4fe7c6.target.y, _0x4fe7c6.target.z);
  }
  _applyDraftObjects() {
    if (!this._sceneState) {
      return;
    }
    this._mannequinMap.forEach((_0x3d468e, _0x384528) => {
      const _0x5efd16 = this._mannequinStateById.get(_0x384528);
      if (!_0x5efd16) {
        return;
      }
      const _0x245bbe = this._draftObjects.get("mannequin:" + _0x384528);
      const _0x33a5d3 = _0x245bbe || _0x5efd16;
      applyGroupTransform(_0x3d468e.group, _0x33a5d3);
      _0x3d468e.group.position.y = Number(_0x33a5d3?.position?.y) || 0;
      applyGroupScale(_0x3d468e.group, _0x33a5d3?.scale ?? _0x5efd16?.scale ?? 1);
    });
    this._cubeMap.forEach((_0x1b497c, _0x51c024) => {
      const _0x3c294e = this._cubeStateById.get(_0x51c024);
      if (!_0x3c294e) {
        return;
      }
      const _0x342eda = this._draftObjects.get("cube:" + _0x51c024);
      const _0x46566c = _0x342eda || _0x3c294e;
      applyGroupTransform(_0x1b497c.group, _0x46566c);
      _0x1b497c.group.position.y = Number(_0x46566c?.position?.y) || 0;
      applyGroupScale(_0x1b497c.group, _0x46566c?.scale ?? _0x3c294e?.scale ?? 1);
    });
    this._cameraMap.forEach((_0x573e8b, _0x13c082) => {
      const _0x4c1cf1 = this._cameraStateById.get(_0x13c082);
      if (!_0x4c1cf1) {
        return;
      }
      const _0x273c6b = this._draftObjects.get("camera:" + _0x13c082);
      applyGroupTransform(_0x573e8b.group, _0x273c6b || _0x4c1cf1);
    });
  }
  _getObjectStateByObjectType(_0x566496, _0x59054a) {
    if (_0x566496 === "cube") {
      return this._cubeStateById.get(_0x59054a) || null;
    }
    if (_0x566496 === "mannequin") {
      return this._mannequinStateById.get(_0x59054a) || null;
    }
    if (_0x566496 === "camera") {
      return this._cameraStateById.get(_0x59054a) || null;
    }
    return null;
  }
  _getVisualByObjectType(_0x463714, _0x335b5d) {
    const _0x2f877d = this._visualOverrides?.get?.(_0x463714 + ":" + _0x335b5d);
    if (_0x2f877d) {
      return _0x2f877d;
    }
    if (_0x463714 === "cube") {
      return this._cubeMap.get(_0x335b5d);
    }
    if (_0x463714 === "mannequin") {
      return this._mannequinMap.get(_0x335b5d);
    }
    if (_0x463714 === "camera") {
      return this._cameraMap.get(_0x335b5d);
    }
    return null;
  }
}
