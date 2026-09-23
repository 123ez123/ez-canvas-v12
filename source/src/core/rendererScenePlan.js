import { isNodeInsideViewportPadding } from "./rendererVirtualization.js";
import { getRendererSpatialIndexNode, queryRendererSpatialIndexIds, screenViewportToWorldBounds } from "./rendererSpatialIndex.js";
import { shouldShowGenerationBusyUi } from "./generationTaskUiState.js";
import { calculateDenseLowZoomRasterStrength } from "./rendererRasterProxyPolicy.js";
function toIdSet(_0x50c1c7) {
  if (_0x50c1c7 instanceof Set) {
    return new Set(_0x50c1c7);
  }
  if (Array.isArray(_0x50c1c7)) {
    return new Set(_0x50c1c7);
  }
  return new Set();
}
function getContainerSize(node) {
  return {
    width: Number.isFinite(node?.width) ? node.width : 0,
    height: Number.isFinite(node?.height) ? node.height : 0
  };
}
function createSpatialNodeMapView(_0x3662a0, _0x5c4823) {
  const nodesById = _0x3662a0?.nodesById;
  if (!(nodesById instanceof Map)) {
    return null;
  }
  const _0x3b0cbb = _0x4aec8c => {
    if (_0x5c4823 instanceof Map) {
      return _0x5c4823.get(_0x4aec8c);
    }
    if (_0x5c4823 && typeof _0x5c4823 === "object" && !Array.isArray(_0x5c4823)) {
      return _0x5c4823[_0x4aec8c];
    }
    return getRendererSpatialIndexNode(_0x3662a0, _0x4aec8c);
  };
  return {
    get size() {
      return nodesById.size;
    },
    get(_0x21f840) {
      return _0x3b0cbb(_0x21f840);
    },
    has(_0x2f50fa) {
      return nodesById.has(_0x2f50fa);
    },
    keys() {
      return nodesById.keys();
    },
    *[Symbol.iterator]() {
      for (const [_0x3632d9] of nodesById) {
        yield [_0x3632d9, _0x3b0cbb(_0x3632d9)];
      }
    }
  };
}
function createNodeMap(_0x570841, _0x34cb38 = null) {
  const spatialNodeMapView = createSpatialNodeMapView(_0x34cb38, _0x570841);
  if (spatialNodeMapView) {
    return spatialNodeMapView;
  }
  const map = new Map();
  let _0x4cd801 = [];
  if (Array.isArray(_0x570841)) {
    _0x4cd801 = _0x570841.map(_0xb95fc6 => [_0xb95fc6?.id, _0xb95fc6]);
  } else if (_0x570841 instanceof Map) {
    _0x4cd801 = _0x570841.entries();
  } else if (_0x570841 && typeof _0x570841 === "object") {
    _0x4cd801 = Object.entries(_0x570841);
  }
  for (const [_0x37f783, _0x2cfc31] of _0x4cd801) {
    if (!_0x2cfc31 || typeof _0x2cfc31 !== "object") {
      continue;
    }
    const id = _0x2cfc31.id ?? _0x37f783;
    if (id == null || id === "") {
      continue;
    }
    map.set(id, _0x2cfc31);
  }
  return map;
}
function getSpatialNodeOrder(_0x56eac5, _0x518990) {
  const order = _0x56eac5?.nodesById?.get?.(_0x518990)?.order;
  if (Number.isFinite(order)) {
    return order;
  } else {
    return 0;
  }
}
function collectViewportRangeIds({
  nodeById: _0x464d05,
  spatialIndex: _0x8110fe,
  viewport: _0x258adb,
  width: _0x5d7491,
  height: _0x45ca76,
  padding: _0x590392
}) {
  if (!_0x8110fe) {
    return new Set([..._0x464d05.keys()].filter(_0x3ea425 => isNodeInsideViewportPadding(_0x464d05.get(_0x3ea425), _0x258adb, _0x5d7491, _0x45ca76, _0x590392)));
  }
  const _0x5519cf = screenViewportToWorldBounds({
    viewport: _0x258adb,
    containerWidth: _0x5d7491,
    containerHeight: _0x45ca76,
    padding: _0x590392
  });
  return new Set([...queryRendererSpatialIndexIds(_0x8110fe, _0x5519cf)].filter(_0x12ab43 => isNodeInsideViewportPadding(_0x464d05.get(_0x12ab43), _0x258adb, _0x5d7491, _0x45ca76, _0x590392)));
}
function smoothstep(_0x103e29, _0x3d64a4, _0x1879f6) {
  if (_0x1879f6 <= _0x103e29) {
    return 0;
  }
  if (_0x1879f6 >= _0x3d64a4) {
    return 1;
  }
  const _0x23f848 = (_0x1879f6 - _0x103e29) / (_0x3d64a4 - _0x103e29);
  return _0x23f848 * _0x23f848 * (3 - _0x23f848 * 2);
}
function calculateScenePressure(_0x17ef30, _0x4cd583) {
  const _0x3f9fb5 = smoothstep(24, 120, _0x17ef30);
  const _0x4284e1 = smoothstep(80, 320, _0x4cd583);
  return Math.max(_0x3f9fb5, _0x4284e1);
}
function calculateProjectedDetail(_0x73a5c3, _0x229b3c, _0x30afc6) {
  if (_0x73a5c3.size === 0) {
    return 0;
  }
  const _0x3fbfb2 = Number.isFinite(_0x30afc6?.zoom) && _0x30afc6.zoom > 0 ? _0x30afc6.zoom : 1;
  let _0x598f58 = 0;
  let _0x5bd929 = 0;
  for (const _0x44cffb of _0x73a5c3) {
    const _0x15e5f9 = _0x229b3c.get(_0x44cffb);
    if (!_0x15e5f9) {
      continue;
    }
    const _0x42508f = Math.max(1, Number(_0x15e5f9.width) || 160) * _0x3fbfb2;
    const _0x50e6b7 = Math.max(1, Number(_0x15e5f9.height) || 120) * _0x3fbfb2;
    _0x598f58 += _0x42508f * _0x50e6b7;
    _0x5bd929 += 1;
  }
  if (_0x5bd929 === 0) {
    return 0;
  }
  const _0x38dcc2 = _0x598f58 / _0x5bd929;
  const _0x128e3 = Math.round(_0x38dcc2 * 1000000000) / 1000000000;
  return smoothstep(1200, 7200, _0x128e3);
}
function interpolate(_0x332482, _0x5ce201, _0x5d1139) {
  return _0x332482 + (_0x5ce201 - _0x332482) * _0x5d1139;
}
function calculateDynamicPadding(_0x262a53, _0x3e53ac) {
  const _0x541d15 = interpolate(420, 96, _0x262a53);
  const _0x3158f5 = _0x262a53 * 720 * (1 - _0x3e53ac) ** 2;
  const _0x4554f0 = Math.max(_0x541d15, interpolate(720, 240, _0x262a53) + interpolate(240, 0, _0x3e53ac) - _0x262a53 * 144 * _0x3e53ac + _0x3158f5);
  return {
    mount: _0x541d15,
    preview: _0x4554f0,
    park: Math.max(interpolate(900, 360, _0x262a53), _0x4554f0 + 120)
  };
}
function collectLiveIds(_0x4bbfa4, ..._0x3325fe) {
  const set = new Set();
  for (const _0x5493ed of _0x3325fe) {
    for (const _0x1e1315 of toIdSet(_0x5493ed)) {
      if (_0x4bbfa4.has(_0x1e1315)) {
        set.add(_0x1e1315);
      }
    }
  }
  return set;
}
function buildSurfaceSignature(_0x43d3fb, _0x4a3a48, _0x447d56) {
  return ["full", ..._0x43d3fb, "proxy", ..._0x4a3a48, "generation-busy", ..._0x447d56].join("");
}
function getNodeDistanceSquared(node, _0x18f8f0, _0x3e8fde, _0xf7427c) {
  const _0x506a6e = Number.isFinite(_0x18f8f0?.zoom) && _0x18f8f0.zoom > 0 ? _0x18f8f0.zoom : 1;
  const _0x1b0095 = Number.isFinite(_0x18f8f0?.x) ? _0x18f8f0.x : 0;
  const _0x5bdd4a = Number.isFinite(_0x18f8f0?.y) ? _0x18f8f0.y : 0;
  const _0x16ee97 = ((Number.isFinite(node?.x) ? node.x : 0) + (Number.isFinite(node?.width) ? node.width : 0) / 2) * _0x506a6e + _0x1b0095;
  const _0x484f51 = ((Number.isFinite(node?.y) ? node.y : 0) + (Number.isFinite(node?.height) ? node.height : 0) / 2) * _0x506a6e + _0x5bdd4a;
  const _0x2220fb = _0x16ee97 - _0x3e8fde / 2;
  const _0x5b872c = _0x484f51 - _0xf7427c / 2;
  return _0x2220fb * _0x2220fb + _0x5b872c * _0x5b872c;
}
export function buildRendererScenePlan({
  nodes = [],
  spatialIndex = null,
  viewport = {
    x: 0,
    y: 0,
    zoom: 1
  },
  containerRect: _0x477e2a,
  mountCandidateIds: _0x1e5fd9,
  previewCandidateIds: _0x4dcb3e,
  parkCandidateIds: _0x4214ab,
  selectedNodeIds: _0x363c80,
  activeNodeIds: _0x180dc0,
  keepAliveNodeIds: _0x287680,
  mountedNodeIds: _0x5fb85d,
  fullEligibleVisibleImageNodeIds: _0x53c847,
  includeParkIds = true,
  deferInitialPlanning = false
} = {}) {
  const {
    width: width,
    height: height
  } = getContainerSize(_0x477e2a);
  const nodeMap = createNodeMap(nodes, spatialIndex);
  const map = new Map();
  const _0x4cac6c = _0xc47f3e => {
    if (map.has(_0xc47f3e)) {
      return map.get(_0xc47f3e);
    }
    const nodeDistanceSquared = getNodeDistanceSquared(nodeMap.get(_0xc47f3e), viewport, width, height);
    map.set(_0xc47f3e, nodeDistanceSquared);
    return nodeDistanceSquared;
  };
  const viewportRangeIds = collectViewportRangeIds({
    nodeById: nodeMap,
    spatialIndex: spatialIndex,
    viewport: viewport,
    width: width,
    height: height,
    padding: 0
  });
  const set = new Set();
  const set2 = new Set();
  const scenePressure = calculateScenePressure(viewportRangeIds.size, nodeMap.size);
  const projectedDetail = calculateProjectedDetail(viewportRangeIds, nodeMap, viewport);
  const dynamicPadding = calculateDynamicPadding(scenePressure, projectedDetail);
  const _0x55c616 = smoothstep(120, 320, nodeMap.size);
  const denseLowZoomRasterStrength = calculateDenseLowZoomRasterStrength(_0x55c616, viewport);
  const _0x299621 = Math.round((48 - scenePressure * 16) * projectedDetail * (1 - denseLowZoomRasterStrength));
  const liveIds = collectLiveIds(nodeMap, _0x5fb85d);
  const liveIds2 = collectLiveIds(nodeMap, _0x363c80, _0x180dc0, _0x287680);
  const _0x1afd9b = [];
  for (const _0x5732ca of viewportRangeIds) {
    if (shouldShowGenerationBusyUi(nodeMap.get(_0x5732ca))) {
      _0x1afd9b.push(_0x5732ca);
    }
  }
  if (spatialIndex && _0x1afd9b.length > 1) {
    _0x1afd9b.sort((_0x177592, _0x3f1dbd) => getSpatialNodeOrder(spatialIndex, _0x177592) - getSpatialNodeOrder(spatialIndex, _0x3f1dbd));
  }
  const set3 = new Set(_0x1afd9b);
  const liveIds3 = collectLiveIds(nodeMap, _0x1e5fd9);
  for (const _0x154536 of liveIds2) {
    set.add(_0x154536);
  }
  if (deferInitialPlanning === true && includeParkIds === false && _0x299621 === 0) {
    const liveIds4 = collectLiveIds(nodeMap, _0x4dcb3e, _0x1e5fd9, viewportRangeIds);
    for (const _0x53768c of liveIds4) {
      if (!set.has(_0x53768c)) {
        set2.add(_0x53768c);
      }
    }
    const set4 = new Set([...liveIds].filter(_0x144812 => !set.has(_0x144812)));
    const set5 = new Set([...set, ...set2]);
    const set6 = new Set([...toIdSet(_0x53c847)].filter(_0x14417b => set.has(_0x14417b)));
    return {
      pressure: scenePressure,
      projectedDetail: projectedDetail,
      padding: dynamicPadding,
      fullSurfaceBudget: _0x299621,
      exactVisibleIds: viewportRangeIds,
      exactVisibleGenerationBusyIds: set3,
      fullSurfaceIds: set,
      proxySurfaceIds: set2,
      parkIds: new Set(),
      fullSurfaceReleaseIds: set4,
      presentationSurfaceIds: set5,
      plannedFullEligibleVisibleImageNodeIds: set6,
      deferredInitialPlanning: true,
      surfaceSignature: buildSurfaceSignature(set, set2, set3)
    };
  }
  const viewportRangeIds2 = collectViewportRangeIds({
    nodeById: nodeMap,
    spatialIndex: spatialIndex,
    viewport: viewport,
    width: width,
    height: height,
    padding: dynamicPadding.mount
  });
  const _0x2ad677 = Math.max(0, _0x299621 - set.size);
  if (_0x2ad677 > 0) {
    const _0x528a30 = [...viewportRangeIds2].filter(_0x4f4e1f => !set.has(_0x4f4e1f)).sort((_0x31c1ec, _0x439f30) => {
      const _0x23ead6 = Number(!viewportRangeIds.has(_0x31c1ec)) - Number(!viewportRangeIds.has(_0x439f30));
      if (_0x23ead6 !== 0) {
        return _0x23ead6;
      }
      const _0x1f8376 = Number(!set3.has(_0x31c1ec)) - Number(!set3.has(_0x439f30));
      if (_0x1f8376 !== 0) {
        return _0x1f8376;
      }
      const _0x4e0ee5 = Number(!liveIds3.has(_0x31c1ec)) - Number(!liveIds3.has(_0x439f30));
      if (_0x4e0ee5 !== 0) {
        return _0x4e0ee5;
      }
      const _0x26eae7 = Number(!liveIds.has(_0x31c1ec)) - Number(!liveIds.has(_0x439f30));
      if (_0x26eae7 !== 0) {
        return _0x26eae7;
      }
      const _0x2e1fd1 = _0x4cac6c(_0x31c1ec) - _0x4cac6c(_0x439f30);
      if (_0x2e1fd1 !== 0) {
        return _0x2e1fd1;
      }
      return getSpatialNodeOrder(spatialIndex, _0x31c1ec) - getSpatialNodeOrder(spatialIndex, _0x439f30);
    });
    for (const _0x2b1803 of _0x528a30.slice(0, _0x2ad677)) {
      set.add(_0x2b1803);
    }
  }
  const liveIds4 = collectLiveIds(nodeMap, _0x4dcb3e);
  const set4 = new Set([...collectViewportRangeIds({
    nodeById: nodeMap,
    spatialIndex: spatialIndex,
    viewport: viewport,
    width: width,
    height: height,
    padding: dynamicPadding.preview
  })].sort((_0x49af4e, _0x276edb) => {
    const _0x60bc3b = Number(!liveIds4.has(_0x49af4e)) - Number(!liveIds4.has(_0x276edb));
    if (_0x60bc3b !== 0) {
      return _0x60bc3b;
    }
    const _0x46dc1 = _0x4cac6c(_0x49af4e) - _0x4cac6c(_0x276edb);
    if (_0x46dc1 !== 0) {
      return _0x46dc1;
    }
    return getSpatialNodeOrder(spatialIndex, _0x49af4e) - getSpatialNodeOrder(spatialIndex, _0x276edb);
  }));
  for (const _0x4663b8 of viewportRangeIds2) {
    set4.add(_0x4663b8);
  }
  for (const _0xa32082 of viewportRangeIds) {
    set4.add(_0xa32082);
  }
  for (const _0x29d639 of set4) {
    if (!set.has(_0x29d639)) {
      set2.add(_0x29d639);
    }
  }
  let set5 = new Set();
  if (includeParkIds !== false) {
    const liveIds5 = collectLiveIds(nodeMap, _0x4214ab);
    const viewportRangeIds3 = collectViewportRangeIds({
      nodeById: nodeMap,
      spatialIndex: spatialIndex,
      viewport: viewport,
      width: width,
      height: height,
      padding: dynamicPadding.park
    });
    set5 = new Set([...nodeMap.keys()].filter(_0x10a340 => !viewportRangeIds3.has(_0x10a340)).sort((_0x435860, _0xdd3b5d) => {
      const _0x5be0b7 = Number(!liveIds5.has(_0x435860)) - Number(!liveIds5.has(_0xdd3b5d));
      if (_0x5be0b7 !== 0) {
        return _0x5be0b7;
      }
      return getSpatialNodeOrder(spatialIndex, _0x435860) - getSpatialNodeOrder(spatialIndex, _0xdd3b5d);
    }));
    for (const _0x6bc7e5 of liveIds) {
      if (!isNodeInsideViewportPadding(nodeMap.get(_0x6bc7e5), viewport, width, height, dynamicPadding.park)) {
        set5.add(_0x6bc7e5);
      }
    }
    for (const _0x4fdc6d of set) {
      set5.delete(_0x4fdc6d);
    }
    for (const _0x57c543 of set2) {
      set5.delete(_0x57c543);
    }
  }
  const set6 = new Set([...liveIds].filter(_0x2bc734 => !set.has(_0x2bc734)));
  const set7 = new Set([...set, ...set2]);
  const set8 = new Set([...toIdSet(_0x53c847)].filter(_0x25b18c => set.has(_0x25b18c)));
  return {
    pressure: scenePressure,
    projectedDetail: projectedDetail,
    padding: dynamicPadding,
    fullSurfaceBudget: _0x299621,
    exactVisibleIds: viewportRangeIds,
    exactVisibleGenerationBusyIds: set3,
    fullSurfaceIds: set,
    proxySurfaceIds: set2,
    parkIds: set5,
    fullSurfaceReleaseIds: set6,
    presentationSurfaceIds: set7,
    plannedFullEligibleVisibleImageNodeIds: set8,
    surfaceSignature: buildSurfaceSignature(set, set2, set3)
  };
}
