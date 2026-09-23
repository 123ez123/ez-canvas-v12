function normalizeNodeId(_0x32fff8) {
  return String(_0x32fff8 || "").trim();
}
function hasGenerationRuntimeMethod(_0x2df335 = {}) {
  return typeof _0x2df335.runGeneration === "function" || typeof _0x2df335.getGenerationStatus === "function" || typeof _0x2df335.cancelGeneration === "function" || typeof _0x2df335.resumeGeneration === "function";
}
export function createNodeRuntimeRegistry() {
  const map = new Map();
  const map2 = new Map();
  return {
    registerResolver(_0x3ddba1, _0x413a44) {
      if (typeof _0x413a44 !== "function") {
        throw new TypeError("Node runtime resolver must be a function");
      }
      map2.set(_0x3ddba1, _0x413a44);
      return () => {
        if (map2.get(_0x3ddba1) === _0x413a44) {
          map2.delete(_0x3ddba1);
        }
      };
    },
    resolve(_0x5c0946, _0x489865 = {}) {
      const nodeId = normalizeNodeId(_0x5c0946);
      const _0x5891ac = _0x489865.store?.getStateRaw?.()?.nodes?.[nodeId] || _0x489865.store?.getState?.()?.nodes?.[nodeId];
      if (_0x5891ac && map2.has(_0x5891ac.type)) {
        return map2.get(_0x5891ac.type)(nodeId, _0x489865);
      }
      if (nodeId) {
        return map.get(nodeId) || null;
      } else {
        return null;
      }
    },
    register(_0xe2144a, _0x5d8c0a = {}) {
      const nodeId = normalizeNodeId(_0xe2144a);
      if (!nodeId || !_0x5d8c0a || typeof _0x5d8c0a !== "object") {
        return null;
      }
      if (!hasGenerationRuntimeMethod(_0x5d8c0a)) {
        return null;
      }
      map.set(nodeId, _0x5d8c0a);
      return _0x5d8c0a;
    },
    unregister(_0x1915f9) {
      const nodeId = normalizeNodeId(_0x1915f9);
      if (!nodeId) {
        return false;
      }
      return map.delete(nodeId);
    },
    get(_0x19f36c) {
      const nodeId = normalizeNodeId(_0x19f36c);
      if (nodeId) {
        return map.get(nodeId) || null;
      } else {
        return null;
      }
    },
    clear() {
      map.clear();
    }
  };
}
export const nodeRuntimeRegistry = createNodeRuntimeRegistry();
export default nodeRuntimeRegistry;
