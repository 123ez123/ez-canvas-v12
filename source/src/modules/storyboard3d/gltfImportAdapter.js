import * as ThreeRuntime from "../panoramaSceneNode/threeRuntime.js";
import { GLTFLoader } from "../../../vendor/three/examples/jsm/loaders/GLTFLoader.js";
export const STORYBOARD_3D_RESOURCE_BASE_URL = "storyboard3d-resource:///";
export const STORYBOARD_3D_MODEL_IMPORT_CAPABILITIES = Object.freeze({
  glb: Object.freeze({
    format: "glb",
    inspection: true,
    parsing: "available",
    parserId: "gltf",
    limitations: Object.freeze(["Draco 压缩模型需要调用方配置 DRACOLoader。", "Meshopt 压缩模型需要调用方配置 MeshoptDecoder。", "KTX2 纹理需要调用方配置 KTX2Loader。"])
  }),
  gltf: Object.freeze({
    format: "gltf",
    inspection: true,
    parsing: "available",
    parserId: "gltf",
    limitations: Object.freeze(["支持同一次选择中提供的外部 bin 与纹理资源。", "Draco、Meshopt 和 KTX2 资源需要调用方额外配置对应解码器。"])
  }),
  fbx: Object.freeze({
    format: "fbx",
    inspection: true,
    parsing: "available",
    parserId: "fbx",
    reason: "使用官方 Three r180 FBXLoader。",
    limitations: Object.freeze(["FBX 版本需满足官方 FBXLoader 要求；外部贴图需与模型同批选择。"])
  }),
  obj: Object.freeze({
    format: "obj",
    inspection: true,
    parsing: "available",
    parserId: "obj",
    reason: "使用官方 Three r180 OBJLoader。",
    limitations: Object.freeze(["当前 adapter 不解析独立 MTL 文件，OBJ 会使用 loader 默认材质。"])
  }),
  stl: Object.freeze({
    format: "stl",
    inspection: true,
    parsing: "available",
    parserId: "stl",
    reason: "使用官方 Three r180 STLLoader。",
    limitations: Object.freeze(["STL 不携带完整材质，adapter 会创建默认标准材质。"])
  })
});
export function getStoryboard3DModelImportCapability(_0x13db14) {
  return STORYBOARD_3D_MODEL_IMPORT_CAPABILITIES[String(_0x13db14 || "").trim().toLowerCase()] || null;
}
function normalizeResourceKey(_0x4e27fa) {
  let _0x463b84 = String(_0x4e27fa || "").trim();
  if (_0x463b84.startsWith(STORYBOARD_3D_RESOURCE_BASE_URL)) {
    _0x463b84 = _0x463b84.slice(STORYBOARD_3D_RESOURCE_BASE_URL.length);
  }
  try {
    _0x463b84 = decodeURIComponent(_0x463b84);
  } catch {}
  return _0x463b84.replaceAll("\\", "/").split(/[?#]/, 1)[0].replace(/^\.\//, "");
}
function findResource(_0xfbbad9, _0x15ca0e) {
  const resourceKey = normalizeResourceKey(_0x15ca0e);
  return _0xfbbad9?.get?.(resourceKey) || _0xfbbad9?.get?.(resourceKey.split("/").at(-1)) || null;
}
export function createStoryboard3DResourceUrlScope(_0x3b84d3, _0x52c010) {
  const map = new Map();
  return {
    resolve(_0x4ec2e5) {
      if (/^(blob:|data:|https?:)/i.test(_0x4ec2e5)) {
        return _0x4ec2e5;
      }
      const resource = findResource(_0x3b84d3, _0x4ec2e5);
      if (!resource) {
        return _0x4ec2e5;
      }
      if (!map.has(resource)) {
        map.set(resource, _0x52c010.createObjectURL(resource));
      }
      return map.get(resource);
    },
    dispose() {
      for (const _0x4f9ac6 of map.values()) {
        _0x52c010.revokeObjectURL(_0x4f9ac6);
      }
      map.clear();
    }
  };
}
export function measureStoryboard3DImportedSceneBounds(_0x444db2) {
  if (!_0x444db2) {
    return null;
  }
  _0x444db2.updateMatrixWorld?.(true);
  const _0x56bd9c = new ThreeRuntime.Box3().setFromObject(_0x444db2);
  const _0x35dac8 = [_0x56bd9c.min.x, _0x56bd9c.min.y, _0x56bd9c.min.z, _0x56bd9c.max.x, _0x56bd9c.max.y, _0x56bd9c.max.z];
  if (!_0x35dac8.every(Number.isFinite) || _0x56bd9c.isEmpty()) {
    return null;
  }
  return {
    min: {
      x: _0x56bd9c.min.x,
      y: _0x56bd9c.min.y,
      z: _0x56bd9c.min.z
    },
    max: {
      x: _0x56bd9c.max.x,
      y: _0x56bd9c.max.y,
      z: _0x56bd9c.max.z
    }
  };
}
export function countStoryboard3DSceneTriangles(_0x4c6338) {
  let _0x2c252b = 0;
  _0x4c6338?.traverse?.(_0x135033 => {
    if (!_0x135033?.isMesh || !_0x135033.geometry) {
      return;
    }
    const geometry = _0x135033.geometry;
    const _0x20ee91 = Math.max(0, Number(geometry.index?.count ?? geometry.getAttribute?.("position")?.count) || 0);
    const _0x1999a7 = Math.max(0, Math.min(_0x20ee91, Number(geometry.drawRange?.start) || 0));
    const _0x4ca3f7 = Number(geometry.drawRange?.count);
    const _0x2aa7e1 = Number.isFinite(_0x4ca3f7) ? Math.max(0, Math.min(_0x20ee91 - _0x1999a7, _0x4ca3f7)) : _0x20ee91 - _0x1999a7;
    const _0x5bf080 = _0x135033.isInstancedMesh ? Math.max(0, Number(_0x135033.count) || 0) : 1;
    _0x2c252b += Math.floor(_0x2aa7e1 / 3) * _0x5bf080;
  });
  return _0x2c252b;
}
export function createThreeGltfStoryboard3DParser({
  urlApi = globalThis.URL,
  configureLoader = null
} = {}) {
  return async function _0x1a596b(response_4be73c, {
    resources = new Map()
  } = {}) {
    if (typeof response_4be73c?.arrayBuffer !== "function") {
      throw new Error("GLB/glTF file is unreadable.");
    }
    if (typeof urlApi?.createObjectURL !== "function" || typeof urlApi?.revokeObjectURL !== "function") {
      throw new Error("Browser object URL support is unavailable.");
    }
    const loadingManager = new ThreeRuntime.LoadingManager();
    const storyboard3DResourceUrlScope = createStoryboard3DResourceUrlScope(resources, urlApi);
    loadingManager.setURLModifier(_0x45b30d => storyboard3DResourceUrlScope.resolve(_0x45b30d));
    const gLTFLoader = new GLTFLoader(loadingManager);
    if (typeof configureLoader === "function") {
      configureLoader(gLTFLoader);
    }
    try {
      const _0x1a03da = await response_4be73c.arrayBuffer();
      const _0x45db90 = String(response_4be73c.name || "").toLowerCase().endsWith(".gltf");
      const _0x441ec1 = _0x45db90 ? new TextDecoder().decode(_0x1a03da) : _0x1a03da;
      const async = await gLTFLoader.parseAsync(_0x441ec1, STORYBOARD_3D_RESOURCE_BASE_URL);
      if (!async?.scene) {
        throw new Error("GLB/glTF did not contain a default scene.");
      }
      return {
        scene: async.scene,
        scenes: async.scenes || [async.scene],
        animations: async.animations || [],
        cameras: async.cameras || [],
        asset: async.asset || null,
        userData: async.userData || {},
        bounds: measureStoryboard3DImportedSceneBounds(async.scene),
        triangleCount: countStoryboard3DSceneTriangles(async.scene)
      };
    } finally {
      storyboard3DResourceUrlScope.dispose();
    }
  };
}
export const parseStoryboard3DGltfFile = createThreeGltfStoryboard3DParser();
