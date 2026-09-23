import * as ThreeRuntime from "../panoramaSceneNode/threeRuntime.js";
import { FBXLoader } from "../../../vendor/three/examples/jsm/loaders/FBXLoader.js";
import { OBJLoader } from "../../../vendor/three/examples/jsm/loaders/OBJLoader.js";
import { STLLoader } from "../../../vendor/three/examples/jsm/loaders/STLLoader.js";
import { STORYBOARD_3D_RESOURCE_BASE_URL, createStoryboard3DResourceUrlScope, measureStoryboard3DImportedSceneBounds, createThreeGltfStoryboard3DParser, countStoryboard3DSceneTriangles } from "./gltfImportAdapter.js";
function requireReadableFile(_0x55a11f, _0x56d44c) {
  if (typeof _0x55a11f?.arrayBuffer !== "function") {
    throw new Error(_0x56d44c.toUpperCase() + " file is unreadable.");
  }
}
export function createThreeObjStoryboard3DParser() {
  return async function _0xf060d5(response_2aff36) {
    requireReadableFile(response_2aff36, "obj");
    const _0xb2423c = new TextDecoder().decode(await response_2aff36.arrayBuffer());
    const _0x46760f = new OBJLoader().parse(_0xb2423c);
    return {
      scene: _0x46760f,
      scenes: [_0x46760f],
      animations: [],
      cameras: [],
      bounds: measureStoryboard3DImportedSceneBounds(_0x46760f),
      triangleCount: countStoryboard3DSceneTriangles(_0x46760f),
      materialLibraries: [...(_0x46760f.materialLibraries || [])]
    };
  };
}
export function createThreeStlStoryboard3DParser({
  materialFactory = _0x1fd7b2 => new ThreeRuntime.MeshStandardMaterial({
    color: 12107464,
    vertexColors: _0x1fd7b2.hasAttribute("color"),
    roughness: 0.72,
    metalness: 0.04
  })
} = {}) {
  return async function _0x53903f(response_3e51f9) {
    requireReadableFile(response_3e51f9, "stl");
    const _0x1ca182 = new STLLoader().parse(await response_3e51f9.arrayBuffer());
    _0x1ca182.computeBoundingBox();
    _0x1ca182.computeBoundingSphere();
    const mesh = new ThreeRuntime.Mesh(_0x1ca182, materialFactory(_0x1ca182));
    mesh.name = String(response_3e51f9.name || "STL model").replace(/\.stl$/i, "");
    const group = new ThreeRuntime.Group();
    group.name = mesh.name;
    group.add(mesh);
    return {
      scene: group,
      scenes: [group],
      animations: [],
      cameras: [],
      geometry: _0x1ca182,
      bounds: measureStoryboard3DImportedSceneBounds(group),
      triangleCount: countStoryboard3DSceneTriangles(group)
    };
  };
}
export function createThreeFbxStoryboard3DParser({
  urlApi = globalThis.URL
} = {}) {
  return async function _0x2cb2d2(response_52ecd3, {
    resources = new Map()
  } = {}) {
    requireReadableFile(response_52ecd3, "fbx");
    if (typeof urlApi?.createObjectURL !== "function" || typeof urlApi?.revokeObjectURL !== "function") {
      throw new Error("Browser object URL support is unavailable.");
    }
    const loadingManager = new ThreeRuntime.LoadingManager();
    const storyboard3DResourceUrlScope = createStoryboard3DResourceUrlScope(resources, urlApi);
    loadingManager.setURLModifier(_0x13ad17 => storyboard3DResourceUrlScope.resolve(_0x13ad17));
    loadingManager.onLoad = () => storyboard3DResourceUrlScope.dispose();
    loadingManager.onError = () => storyboard3DResourceUrlScope.dispose();
    try {
      const _0xf2dcaf = new FBXLoader(loadingManager).parse(await response_52ecd3.arrayBuffer(), STORYBOARD_3D_RESOURCE_BASE_URL);
      return {
        scene: _0xf2dcaf,
        scenes: [_0xf2dcaf],
        animations: _0xf2dcaf.animations || [],
        cameras: [],
        bounds: measureStoryboard3DImportedSceneBounds(_0xf2dcaf),
        triangleCount: countStoryboard3DSceneTriangles(_0xf2dcaf),
        disposeResources: () => storyboard3DResourceUrlScope.dispose()
      };
    } catch (error_49aff4) {
      storyboard3DResourceUrlScope.dispose();
      throw error_49aff4;
    }
  };
}
export function createThreeStoryboard3DModelParsers(_0x203aeb = {}) {
  return {
    gltf: createThreeGltfStoryboard3DParser(_0x203aeb.gltf),
    obj: createThreeObjStoryboard3DParser(_0x203aeb.obj),
    stl: createThreeStlStoryboard3DParser(_0x203aeb.stl),
    fbx: createThreeFbxStoryboard3DParser(_0x203aeb.fbx)
  };
}
