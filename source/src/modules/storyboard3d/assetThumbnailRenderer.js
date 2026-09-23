import * as ThreeRuntime from "../panoramaSceneNode/threeRuntime.js";
import { resolveSceneAsset } from "../panoramaSceneNode/sceneAssetCatalog.js";
import { createSceneAssetVisual } from "../panoramaSceneNode/scene3dProceduralAssetVisual.js";
const DEFAULT_CACHE_LIMIT = 512;
const DEFAULT_WIDTH = 240;
const DEFAULT_HEIGHT = 150;
const PREVIEW_COLORS = Object.freeze({
  blue: 7252223,
  red: 15693687,
  green: 7327639,
  yellow: 15911277,
  purple: 11834357,
  white: 15265269
});
function normalizeText(_0x37140c) {
  return String(_0x37140c || "").trim();
}
function createCacheKey(_0x1cd451) {
  const text = normalizeText(_0x1cd451?.id);
  const text2 = normalizeText(_0x1cd451?.source?.url || _0x1cd451?.url);
  if (text) {
    return text + "::" + text2;
  } else {
    return "";
  }
}
export function createStoryboard3DAssetThumbnailCache({
  limit = DEFAULT_CACHE_LIMIT
} = {}) {
  const map = new Map();
  const _0xa33ecf = Math.max(1, Math.floor(Number(limit) || DEFAULT_CACHE_LIMIT));
  return {
    get(_0xea2c60) {
      const cacheKey = createCacheKey(_0xea2c60);
      if (!cacheKey || !map.has(cacheKey)) {
        return "";
      }
      const _0x260d18 = map.get(cacheKey);
      map.delete(cacheKey);
      map.set(cacheKey, _0x260d18);
      return _0x260d18;
    },
    set(_0x365999, _0x2e1ca1) {
      const cacheKey = createCacheKey(_0x365999);
      const text = normalizeText(_0x2e1ca1);
      if (!cacheKey || !text) {
        return "";
      }
      map.delete(cacheKey);
      map.set(cacheKey, text);
      while (map.size > _0xa33ecf) {
        map.delete(map.keys().next().value);
      }
      return text;
    },
    clear() {
      map.clear();
    },
    get size() {
      return map.size;
    }
  };
}
export const storyboard3DAssetThumbnailCache = createStoryboard3DAssetThumbnailCache();
export function createStoryboard3DBuiltinAssetThumbnailModel(_0x3c4cfe, {
  clayColor = ""
} = {}) {
  const sceneAsset = resolveSceneAsset(_0x3c4cfe, "");
  if (!sceneAsset || sceneAsset.id !== _0x3c4cfe) {
    return null;
  }
  const text = normalizeText(clayColor);
  const _0x78d50e = _0x7790f6 => new ThreeRuntime.Color(text || PREVIEW_COLORS[_0x7790f6] || PREVIEW_COLORS.blue);
  const sceneAssetVisual = createSceneAssetVisual(sceneAsset, _0x78d50e(sceneAsset.colorKey), _0x78d50e);
  if (sceneAssetVisual.selectionRing) {
    sceneAssetVisual.selectionRing.visible = false;
  }
  return sceneAssetVisual.group;
}
export function disposeStoryboard3DAssetThumbnailModel(_0x5142bc) {
  _0x5142bc?.traverse?.(_0x27ba16 => {
    _0x27ba16.geometry?.dispose?.();
    const _0x94bce1 = Array.isArray(_0x27ba16.material) ? _0x27ba16.material : [_0x27ba16.material];
    _0x94bce1.filter(Boolean).forEach(_0x3143df => _0x3143df.dispose?.());
  });
}
function createPreviewScene(_0x2bcaa3) {
  const scene = new ThreeRuntime.Scene();
  scene.background = new ThreeRuntime.Color(1513760);
  scene.add(new ThreeRuntime.HemisphereLight(15922943, 3159101, 1.7));
  const directionalLight = new ThreeRuntime.DirectionalLight(16777215, 2.2);
  directionalLight.position.set(4, 7, 5);
  const directionalLight2 = new ThreeRuntime.DirectionalLight(9156863, 1.1);
  directionalLight2.position.set(-5, 3, -4);
  scene.add(directionalLight, directionalLight2, _0x2bcaa3);
  return scene;
}
export function createStoryboard3DAssetThumbnailFraming(_0x2dba22, {
  aspect = DEFAULT_WIDTH / DEFAULT_HEIGHT
} = {}) {
  _0x2dba22?.updateMatrixWorld?.(true);
  const _0x3a3449 = new ThreeRuntime.Box3().setFromObject(_0x2dba22, true);
  if (_0x3a3449.isEmpty()) {
    throw new Error("模型没有可渲染的几何体。");
  }
  const center = _0x3a3449.getCenter(new ThreeRuntime.Vector3());
  const boundingSphere = _0x3a3449.getBoundingSphere(new ThreeRuntime.Sphere());
  const _0xd0640b = Math.max(0.08, Number(boundingSphere.radius) || 0.08);
  const perspectiveCamera = new ThreeRuntime.PerspectiveCamera(32, Math.max(0.1, Number(aspect) || 1), 0.01, _0xd0640b * 30);
  const _0x57a19a = new ThreeRuntime.Vector3(1.35, 0.85, 1.35).normalize();
  const _0x1b1dfc = ThreeRuntime.MathUtils.degToRad(perspectiveCamera.fov * 0.5);
  const _0x44de6e = Math.max(_0xd0640b * 2.4, _0xd0640b / Math.sin(_0x1b1dfc) * 1.12);
  perspectiveCamera.position.copy(center).addScaledVector(_0x57a19a, _0x44de6e);
  perspectiveCamera.near = Math.max(0.01, _0x44de6e - _0xd0640b * 2.2);
  perspectiveCamera.far = _0x44de6e + _0xd0640b * 4;
  perspectiveCamera.lookAt(center);
  perspectiveCamera.updateProjectionMatrix();
  return {
    bounds: _0x3a3449,
    camera: perspectiveCamera,
    center: center,
    distance: _0x44de6e,
    radius: _0xd0640b
  };
}
export function createStoryboard3DAssetThumbnailRenderer({
  documentObject = globalThis.document,
  rendererFactory = _0x2b64f8 => new ThreeRuntime.WebGLRenderer(_0x2b64f8),
  width = DEFAULT_WIDTH,
  height = DEFAULT_HEIGHT
} = {}) {
  const _0x2dcfd2 = Math.max(96, Math.floor(Number(width) || DEFAULT_WIDTH));
  const _0x368b62 = Math.max(72, Math.floor(Number(height) || DEFAULT_HEIGHT));
  let _0x508c8e = null;
  function _0x598aef() {
    if (_0x508c8e) {
      return _0x508c8e;
    }
    const _0x53c703 = documentObject?.createElement?.("canvas");
    if (!_0x53c703) {
      throw new Error("当前环境无法创建模型缩略图画布。");
    }
    _0x508c8e = rendererFactory({
      canvas: _0x53c703,
      antialias: true,
      alpha: false,
      preserveDrawingBuffer: true,
      powerPreference: "low-power"
    });
    _0x508c8e.setPixelRatio?.(1);
    _0x508c8e.setSize?.(_0x2dcfd2, _0x368b62, false);
    if ("outputColorSpace" in _0x508c8e) {
      _0x508c8e.outputColorSpace = ThreeRuntime.SRGBColorSpace;
    }
    return _0x508c8e;
  }
  return {
    render(_0x3a5958) {
      if (!_0x3a5958?.clone) {
        throw new Error("模型场景不可用于生成缩略图。");
      }
      const _0x497bdc = _0x3a5958.clone(true);
      const previewScene = createPreviewScene(_0x497bdc);
      const {
        camera: camera
      } = createStoryboard3DAssetThumbnailFraming(_0x497bdc, {
        aspect: _0x2dcfd2 / _0x368b62
      });
      const _0x17d4a3 = _0x598aef();
      _0x17d4a3.render(previewScene, camera);
      const text = normalizeText(_0x17d4a3.domElement?.toDataURL?.("image/jpeg", 0.82));
      if (!text) {
        throw new Error("模型缩略图渲染失败。");
      }
      previewScene.remove(_0x497bdc);
      return text;
    },
    dispose() {
      _0x508c8e?.dispose?.();
      _0x508c8e?.forceContextLoss?.();
      _0x508c8e = null;
    }
  };
}
