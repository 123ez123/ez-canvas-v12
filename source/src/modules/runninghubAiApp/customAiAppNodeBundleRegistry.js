import { registerManifestBundle, resolveModelExecution, unregisterManifestBundle } from "../../manifests/index.js";
export function getCustomAiAppBundleModelId(_0x1ff068) {
  return String(_0x1ff068?.models?.[0]?.modelId || "").trim();
}
export function getCustomAiAppBundleKey(_0x3a87a3) {
  return String(_0x3a87a3?.sourceId || getCustomAiAppBundleModelId(_0x3a87a3)).trim();
}
function canReuseRegisteredBundle(_0x2be481) {
  const customAiAppBundleModelId = getCustomAiAppBundleModelId(_0x2be481);
  if (!customAiAppBundleModelId) {
    return false;
  }
  return Boolean(resolveModelExecution(customAiAppBundleModelId));
}
export function registerCustomAiAppBundle(_0x1c262f, _0x5da91f, {
  replace = false
} = {}) {
  const customAiAppBundleKey = getCustomAiAppBundleKey(_0x1c262f);
  if (!customAiAppBundleKey) {
    return true;
  }
  if (!replace && _0x5da91f.has(customAiAppBundleKey)) {
    return true;
  }
  if (replace) {
    unregisterCustomAiAppBundle(_0x1c262f, _0x5da91f);
  }
  try {
    registerManifestBundle(_0x1c262f);
    _0x5da91f.add(customAiAppBundleKey);
    return true;
  } catch (error_455174) {
    if (String(error_455174?.message || "").includes("duplicate key") && !replace && canReuseRegisteredBundle(_0x1c262f)) {
      _0x5da91f.add(customAiAppBundleKey);
      return true;
    }
    throw error_455174;
  }
}
export function unregisterCustomAiAppBundle(_0x25ea98, _0x4bda12) {
  const customAiAppBundleKey = getCustomAiAppBundleKey(_0x25ea98);
  if (!customAiAppBundleKey) {
    return true;
  }
  try {
    unregisterManifestBundle(_0x25ea98);
    _0x4bda12.delete(customAiAppBundleKey);
    return true;
  } catch (error_1b44bb) {
    console.warn("[Custom AI App] unregister manifest failed:", error_1b44bb);
    return false;
  }
}
export function projectCustomAiAppBundleForNodeRuntime(_0x25d028) {
  const _0x244ff1 = Array.isArray(_0x25d028?.models) ? _0x25d028.models : [];
  let _0x10de12 = false;
  const _0x3b7cc3 = _0x244ff1.map(_0x8aed33 => {
    const extensions = _0x8aed33?.extensions;
    if (!extensions || typeof extensions !== "object") {
      return _0x8aed33;
    }
    let _0x158659 = extensions;
    ["rhAiApp", "comfyUiWorkflow"].forEach(_0x1edabd => {
      const _0x1dec37 = extensions[_0x1edabd];
      if (!_0x1dec37 || typeof _0x1dec37 !== "object") {
        return;
      }
      if (_0x158659 === extensions) {
        _0x158659 = {
          ...extensions
        };
      }
      _0x158659[_0x1edabd] = {
        ..._0x1dec37,
        appKey: "",
        isSavedApp: false
      };
      _0x10de12 = true;
    });
    if (_0x158659 === extensions) {
      return _0x8aed33;
    } else {
      return {
        ..._0x8aed33,
        extensions: _0x158659
      };
    }
  });
  if (_0x10de12) {
    return {
      ..._0x25d028,
      models: _0x3b7cc3
    };
  } else {
    return _0x25d028;
  }
}
export function createCustomAiAppNodeBundleRegistry({
  registerBundle: _0x109454,
  unregisterBundle: _0x1d4da0,
  isBundleRegistered = () => false,
  onWarning = (..._0x124ba6) => console.warn(..._0x124ba6)
} = {}) {
  const map = new Map();
  return Object.freeze({
    reconcile({
      bundles = [],
      savedBundleKeys = []
    } = {}) {
      const set = new Set(Array.from(savedBundleKeys || []).map(_0xfb45ec => String(_0xfb45ec || "").trim()).filter(Boolean));
      const map2 = new Map();
      (Array.isArray(bundles) ? bundles : []).forEach(_0x230555 => {
        const customAiAppBundleKey = getCustomAiAppBundleKey(_0x230555);
        if (!customAiAppBundleKey || !_0x230555?.models || !_0x230555?.executions) {
          return;
        }
        if (!map2.has(customAiAppBundleKey)) {
          map2.set(customAiAppBundleKey, _0x230555);
        }
      });
      map.forEach((_0xad167c, _0x27bc5c) => {
        if (set.has(_0x27bc5c)) {
          map.delete(_0x27bc5c);
          return;
        }
        if (map2.has(_0x27bc5c)) {
          return;
        }
        try {
          const _0x4c464e = _0x1d4da0?.(_0xad167c);
          if (_0x4c464e === false) {
            return;
          }
        } catch (error_2bfa67) {
          onWarning("[Custom AI App] unregister stale node manifest failed:", error_2bfa67);
          return;
        }
        map.delete(_0x27bc5c);
      });
      map2.forEach((_0x54853a, _0x39d986) => {
        if (set.has(_0x39d986)) {
          return;
        }
        const _0x344583 = map.get(_0x39d986);
        if (_0x344583 && isBundleRegistered(_0x39d986)) {
          return;
        }
        const _0x359029 = projectCustomAiAppBundleForNodeRuntime(_0x54853a);
        try {
          _0x109454?.(_0x359029, {
            replace: !_0x344583 && isBundleRegistered(_0x39d986)
          });
          map.set(_0x39d986, _0x359029);
        } catch (error_1de98c) {
          onWarning("[Custom AI App] register node manifest failed:", error_1de98c);
        }
      });
      return {
        liveBundleKeys: Array.from(map2.keys()),
        trackedBundleKeys: Array.from(map.keys())
      };
    }
  });
}
