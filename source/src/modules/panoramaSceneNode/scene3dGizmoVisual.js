import * as ThreeRuntime from "./threeRuntime.js";
import { resolveThemeColor } from "./scene3dTheme.js";
export const GIZMO_BASE_AXIS_LENGTH = 1.35;
export const GIZMO_BASE_SCALE_LENGTH = 1.22;
export const GIZMO_BASE_ROTATE_RADIUS = GIZMO_BASE_SCALE_LENGTH * 0.5;
export const GIZMO_BASE_PLANE_OFFSET = 0.38;
export const GIZMO_BASE_PLANE_SIZE = 0.42;
export const GIZMO_MOVE_SHAFT_LENGTH = 1.2;
export const GIZMO_MOVE_HEAD_LENGTH = 0.18;
export const GIZMO_MOVE_PICK_LENGTH = 1.6;
export const GIZMO_SCALE_SHAFT_LENGTH = 1.05;
export const GIZMO_SCALE_HEAD_SIZE = 0.135;
export const GIZMO_SCALE_PICK_LENGTH = 1.5;
export function createScene3DGizmoVisual({
  configureGizmoMaterial: _0x4fae50,
  configureGizmoObject: _0x1341ef,
  createMoveAxis: _0x1cd9be,
  createPlaneCornerPickGeometry: _0x2201e8,
  createPlaneCornerVisual: _0x568f28,
  createRotateRing: _0x22a95e,
  createScaleAxis: _0x186b4b
} = {}) {
  const themeColor = resolveThemeColor("--red", "--red");
  const themeColor2 = resolveThemeColor("--green", "--green");
  const themeColor3 = resolveThemeColor("--blue", "--blue");
  const group = new ThreeRuntime.Group();
  group.visible = false;
  _0x1341ef(group);
  const group2 = new ThreeRuntime.Group();
  const map = new Map();
  const _0x4d8355 = [];
  const _0x3690c9 = {};
  const _0x506d1b = {};
  const _0x1f59fc = {};
  const _0x496e65 = {};
  const _0x25988e = {};
  const _0x41ea05 = _0x1cd9be(themeColor, "x");
  const _0x23a06e = _0x1cd9be(themeColor2, "y");
  const _0x38bb8e = _0x1cd9be(themeColor3, "z");
  group2.add(_0x41ea05.group);
  group2.add(_0x23a06e.group);
  group2.add(_0x38bb8e.group);
  _0x3690c9.x = _0x41ea05;
  _0x3690c9.y = _0x23a06e;
  _0x3690c9.z = _0x38bb8e;
  map.set("axis-x", {
    key: "axis-x",
    mode: "axis",
    axis: "x",
    visuals: _0x41ea05.visuals
  });
  map.set("axis-y", {
    key: "axis-y",
    mode: "axis",
    axis: "y",
    visuals: _0x23a06e.visuals
  });
  map.set("axis-z", {
    key: "axis-z",
    mode: "axis",
    axis: "z",
    visuals: _0x38bb8e.visuals
  });
  _0x41ea05.pickMesh.userData.gizmoHandleKey = "axis-x";
  _0x23a06e.pickMesh.userData.gizmoHandleKey = "axis-y";
  _0x38bb8e.pickMesh.userData.gizmoHandleKey = "axis-z";
  _0x4d8355.push(_0x41ea05.pickMesh, _0x23a06e.pickMesh, _0x38bb8e.pickMesh);
  const _0x4083c3 = ({
    key: _0x47bada,
    group: _0x1cfec3,
    handleStore: _0x5a0e61,
    mode = "plane",
    normalAxis: _0x1bc7af,
    offset: _0x119df1,
    horizontalColor: _0x151b8a,
    verticalColor: _0x1530f3,
    linkedAxes: _0x4f07d6,
    rotation: _0x582d13
  }) => {
    const {
      group: group3,
      visuals: visuals
    } = _0x568f28({
      horizontalColor: _0x151b8a,
      verticalColor: _0x1530f3
    }, GIZMO_BASE_PLANE_SIZE);
    const _0x41207e = _0x4fae50(new ThreeRuntime.MeshBasicMaterial({
      color: 16777215,
      transparent: true,
      opacity: 0,
      side: ThreeRuntime.DoubleSide,
      depthWrite: false
    }), {
      transparent: true,
      opacity: 0
    });
    const mesh = new ThreeRuntime.Mesh(_0x2201e8(GIZMO_BASE_PLANE_SIZE), _0x41207e);
    group3.position.copy(_0x119df1);
    mesh.position.copy(_0x119df1);
    if (_0x582d13?.x) {
      group3.rotation.x = _0x582d13.x;
      mesh.rotation.x = _0x582d13.x;
    }
    if (_0x582d13?.y) {
      group3.rotation.y = _0x582d13.y;
      mesh.rotation.y = _0x582d13.y;
    }
    if (_0x582d13?.z) {
      group3.rotation.z = _0x582d13.z;
      mesh.rotation.z = _0x582d13.z;
    }
    _0x1341ef(group3);
    _0x1341ef(mesh);
    mesh.userData.gizmoHandleKey = _0x47bada;
    _0x1cfec3.add(group3);
    _0x1cfec3.add(mesh);
    map.set(_0x47bada, {
      key: _0x47bada,
      mode: mode,
      normalAxis: _0x1bc7af,
      linkedAxes: Array.isArray(_0x4f07d6) ? [..._0x4f07d6] : [],
      visuals: visuals
    });
    _0x4d8355.push(mesh);
    _0x5a0e61[_0x47bada] = {
      visualGroup: group3,
      pickMesh: mesh
    };
  };
  _0x4083c3({
    key: "plane-xy",
    group: group2,
    handleStore: _0x496e65,
    normalAxis: "z",
    offset: new ThreeRuntime.Vector3(0.38, 0.38, 0),
    horizontalColor: themeColor3,
    verticalColor: themeColor3,
    linkedAxes: ["x", "y"],
    rotation: null
  });
  _0x4083c3({
    key: "plane-xz",
    group: group2,
    handleStore: _0x496e65,
    normalAxis: "y",
    offset: new ThreeRuntime.Vector3(0.38, 0, 0.38),
    horizontalColor: themeColor2,
    verticalColor: themeColor2,
    linkedAxes: ["x", "z"],
    rotation: {
      x: -Math.PI / 2,
      z: -Math.PI / 2
    }
  });
  _0x4083c3({
    key: "plane-yz",
    group: group2,
    handleStore: _0x496e65,
    normalAxis: "x",
    offset: new ThreeRuntime.Vector3(0, 0.38, 0.38),
    horizontalColor: themeColor,
    verticalColor: themeColor,
    linkedAxes: ["y", "z"],
    rotation: {
      y: Math.PI / 2,
      z: Math.PI / 2
    }
  });
  group.add(group2);
  const group3 = new ThreeRuntime.Group();
  const _0x3250ae = _0x22a95e(themeColor, "x");
  const _0x55cc1b = _0x22a95e(themeColor2, "y");
  const _0x4b30af = _0x22a95e(themeColor3, "z");
  group3.add(_0x3250ae.group, _0x55cc1b.group, _0x4b30af.group);
  _0x1f59fc.x = _0x3250ae;
  _0x1f59fc.y = _0x55cc1b;
  _0x1f59fc.z = _0x4b30af;
  map.set("rotate-x", {
    key: "rotate-x",
    mode: "rotate",
    axis: "x",
    visuals: _0x3250ae.visuals
  });
  map.set("rotate-y", {
    key: "rotate-y",
    mode: "rotate",
    axis: "y",
    visuals: _0x55cc1b.visuals
  });
  map.set("rotate-z", {
    key: "rotate-z",
    mode: "rotate",
    axis: "z",
    visuals: _0x4b30af.visuals
  });
  _0x3250ae.pickMesh.userData.gizmoHandleKey = "rotate-x";
  _0x55cc1b.pickMesh.userData.gizmoHandleKey = "rotate-y";
  _0x4b30af.pickMesh.userData.gizmoHandleKey = "rotate-z";
  _0x4d8355.push(_0x3250ae.pickMesh, _0x55cc1b.pickMesh, _0x4b30af.pickMesh);
  group.add(group3);
  const group4 = new ThreeRuntime.Group();
  const _0x3800a8 = _0x186b4b(themeColor, "x");
  const _0x3cb665 = _0x186b4b(themeColor2, "y");
  const _0x4b50d3 = _0x186b4b(themeColor3, "z");
  group4.add(_0x3800a8.group, _0x3cb665.group, _0x4b50d3.group);
  _0x506d1b.x = _0x3800a8;
  _0x506d1b.y = _0x3cb665;
  _0x506d1b.z = _0x4b50d3;
  map.set("scale-x", {
    key: "scale-x",
    mode: "scale-axis",
    axis: "x",
    visuals: _0x3800a8.visuals
  });
  map.set("scale-y", {
    key: "scale-y",
    mode: "scale-axis",
    axis: "y",
    visuals: _0x3cb665.visuals
  });
  map.set("scale-z", {
    key: "scale-z",
    mode: "scale-axis",
    axis: "z",
    visuals: _0x4b50d3.visuals
  });
  _0x3800a8.pickMesh.userData.gizmoHandleKey = "scale-x";
  _0x3cb665.pickMesh.userData.gizmoHandleKey = "scale-y";
  _0x4b50d3.pickMesh.userData.gizmoHandleKey = "scale-z";
  _0x4d8355.push(_0x3800a8.pickMesh, _0x3cb665.pickMesh, _0x4b50d3.pickMesh);
  const themeColor4 = resolveThemeColor("--white", "--white");
  const _0x678c9b = _0x4fae50(new ThreeRuntime.MeshBasicMaterial({
    color: themeColor4.clone(),
    transparent: true,
    opacity: 0.98
  }), {
    transparent: true,
    opacity: 0.98
  });
  const mesh = new ThreeRuntime.Mesh(new ThreeRuntime.BoxGeometry(0.18, 0.18, 0.18), _0x678c9b);
  _0x1341ef(mesh);
  mesh.userData.gizmoHandleKey = "scale-uniform";
  group4.add(mesh);
  const mesh2 = new ThreeRuntime.Mesh(new ThreeRuntime.BoxGeometry(0.34, 0.34, 0.34), _0x4fae50(new ThreeRuntime.MeshBasicMaterial({
    color: 16777215,
    transparent: true,
    opacity: 0
  }), {
    transparent: true,
    opacity: 0
  }));
  _0x1341ef(mesh2);
  mesh2.userData.gizmoHandleKey = "scale-uniform";
  group4.add(mesh2);
  map.set("scale-uniform", {
    key: "scale-uniform",
    mode: "scale-uniform",
    linkedAxes: ["x", "y", "z"],
    visuals: [{
      material: _0x678c9b,
      color: themeColor4.clone(),
      opacity: 0.98
    }]
  });
  _0x4d8355.push(mesh2);
  for (const [_0x57beb3, _0x4a805d, _0x59a7a6, _0x7b8382, _0x1abb62, _0x9d1169] of [["scale-plane-xy", "z", new ThreeRuntime.Vector3(0.38, 0.38, 0), themeColor3, ["x", "y"], null], ["scale-plane-xz", "y", new ThreeRuntime.Vector3(0.38, 0, 0.38), themeColor2, ["x", "z"], {
    x: -Math.PI / 2,
    z: -Math.PI / 2
  }], ["scale-plane-yz", "x", new ThreeRuntime.Vector3(0, 0.38, 0.38), themeColor, ["y", "z"], {
    y: Math.PI / 2,
    z: Math.PI / 2
  }]]) {
    _0x4083c3({
      key: _0x57beb3,
      group: group4,
      handleStore: _0x25988e,
      mode: "scale-plane",
      normalAxis: _0x4a805d,
      offset: _0x59a7a6,
      horizontalColor: _0x7b8382,
      verticalColor: _0x7b8382,
      linkedAxes: _0x1abb62,
      rotation: _0x9d1169
    });
  }
  group.add(group4);
  return {
    root: group,
    moveGroup: group2,
    rotateGroup: group3,
    scaleGroup: group4,
    handles: map,
    pickMeshes: _0x4d8355,
    hoverHandle: null,
    activeHandle: null,
    dragLock: null,
    currentTool: "move",
    moveAxes: _0x3690c9,
    scaleAxes: _0x506d1b,
    rotateRings: _0x1f59fc,
    planeHandles: _0x496e65,
    scalePlaneHandles: _0x25988e,
    baseLayout: {
      axisLength: GIZMO_BASE_AXIS_LENGTH,
      scaleLength: GIZMO_BASE_SCALE_LENGTH,
      rotateRadius: GIZMO_BASE_ROTATE_RADIUS,
      planeOffset: GIZMO_BASE_PLANE_OFFSET,
      planeSize: GIZMO_BASE_PLANE_SIZE
    }
  };
}
