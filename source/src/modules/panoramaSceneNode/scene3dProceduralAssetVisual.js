import * as ThreeRuntime from "./threeRuntime.js";
import { createSelectionRing } from "./scene3dTheme.js";
function createSceneAssetGeometry(_0x4d40e2) {
  if (_0x4d40e2?.primitive === "cylinder") {
    return new ThreeRuntime.CylinderGeometry(Number(_0x4d40e2.radiusTop) || 0.5, Number(_0x4d40e2.radiusBottom) || 0.5, Number(_0x4d40e2.height) || 1, 18);
  }
  if (_0x4d40e2?.primitive === "sphere") {
    return new ThreeRuntime.SphereGeometry(Number(_0x4d40e2.radius) || 0.5, 18, 12);
  }
  if (_0x4d40e2?.primitive === "torus") {
    return new ThreeRuntime.TorusGeometry(Number(_0x4d40e2.radius) || 0.5, Number(_0x4d40e2.tube) || 0.08, 10, 24);
  }
  const size = _0x4d40e2?.size || {};
  return new ThreeRuntime.BoxGeometry(Number(size.x) || 1, Number(size.y) || 1, Number(size.z) || 1);
}
export function createSceneAssetVisual(_0x3cf364, _0x2fda76, _0x1787a5) {
  const group = new ThreeRuntime.Group();
  const group2 = new ThreeRuntime.Group();
  group.add(group2);
  const map = new Map();
  const map2 = new Map();
  const _0x3fe0df = "__default";
  const _0x24218a = _0x2cbbab => {
    const _0x2e18ec = _0x2cbbab || _0x3fe0df;
    if (!map.has(_0x2e18ec)) {
      const _0x3708e9 = _0x2cbbab ? _0x1787a5(_0x2cbbab) : _0x2fda76;
      map.set(_0x2e18ec, new ThreeRuntime.MeshStandardMaterial({
        color: _0x3708e9,
        roughness: 0.55,
        metalness: _0x3cf364?.category === "stage" ? 0.14 : 0.04
      }));
      map2.set(_0x2e18ec, new ThreeRuntime.LineBasicMaterial({
        color: new ThreeRuntime.Color(_0x3708e9).clone().offsetHSL(0, 0, -0.18),
        transparent: true,
        opacity: 0.78
      }));
    }
    return {
      material: map.get(_0x2e18ec),
      edgeMaterial: map2.get(_0x2e18ec)
    };
  };
  const _0x427d13 = Array.isArray(_0x3cf364?.parts) && _0x3cf364.parts.length > 0 ? _0x3cf364.parts : [{
    primitive: "box",
    size: {
      x: 1,
      y: 1,
      z: 1
    },
    position: {
      x: 0,
      y: 0.5,
      z: 0
    },
    rotation: {
      x: 0,
      y: 0,
      z: 0
    }
  }];
  _0x427d13.forEach(_0x126661 => {
    const sceneAssetGeometry = createSceneAssetGeometry(_0x126661);
    const {
      material: material,
      edgeMaterial: edgeMaterial
    } = _0x24218a(_0x126661.colorKey);
    const mesh = new ThreeRuntime.Mesh(sceneAssetGeometry, material);
    mesh.position.set(Number(_0x126661?.position?.x) || 0, Number(_0x126661?.position?.y) || 0, Number(_0x126661?.position?.z) || 0);
    mesh.rotation.set(Number(_0x126661?.rotation?.x) || 0, Number(_0x126661?.rotation?.y) || 0, Number(_0x126661?.rotation?.z) || 0);
    group2.add(mesh);
    const lineSegments = new ThreeRuntime.LineSegments(new ThreeRuntime.EdgesGeometry(sceneAssetGeometry), edgeMaterial);
    lineSegments.position.copy(mesh.position);
    lineSegments.rotation.copy(mesh.rotation);
    group2.add(lineSegments);
  });
  const selectionRing = createSelectionRing(8238335);
  group.add(selectionRing);
  const value = map.get(_0x3fe0df) || map.values().next().value;
  const value2 = map2.get(_0x3fe0df) || map2.values().next().value;
  return {
    assetId: _0x3cf364?.id || null,
    group: group,
    content: group2,
    material: value,
    edgeMaterial: value2,
    materialsByColorKey: map,
    edgeMaterialsByColorKey: map2,
    selectionRing: selectionRing
  };
}
export function applySceneAssetColors(_0x215ecb, _0x3679ee, _0x434dc4) {
  _0x215ecb?.materialsByColorKey?.forEach((_0x3c008b, _0x1815ec) => {
    _0x3c008b.color.copy(_0x1815ec === "__default" ? _0x3679ee : _0x434dc4(_0x1815ec));
  });
  _0x215ecb?.edgeMaterialsByColorKey?.forEach((_0x4d3126, _0x2414e5) => {
    const _0x1f08a4 = _0x2414e5 === "__default" ? _0x3679ee : _0x434dc4(_0x2414e5);
    _0x4d3126.color.copy(new ThreeRuntime.Color(_0x1f08a4).offsetHSL(0, 0, -0.18));
  });
}
