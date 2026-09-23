import { resolveRendererPreviewNodePresentation } from "./rendererFastPreviewLayer.js";
import { createRendererRasterPreviewLayer } from "./rendererRasterPreviewLayer.js";
import { getRendererNodeLabelKind } from "./rendererNodePresentation.js";
import { planRendererRasterProxies } from "./rendererRasterProxyPolicy.js";
import { isRendererFastPreviewMediaReadable, selectRendererMotionAheadMediaIds } from "./rendererFastPreviewAdmission.js";
import { RENDERER_VIRTUALIZATION_CONFIG } from "./rendererVirtualization.js";
const DENSE_RASTER_MEDIA_DEFER_NODE_COUNT = 320;
function toIdSet(_0x16d57f) {
  if (_0x16d57f instanceof Set) {
    return new Set(_0x16d57f);
  }
  if (Array.isArray(_0x16d57f)) {
    return new Set(_0x16d57f);
  }
  return new Set();
}
function defaultSupportsRasterPreview(_0xfc434d) {
  const _0x2fa097 = String(_0xfc434d?.type || "").trim().toLowerCase();
  return !["web-preview", "source-audio", "ai-audio", "audio"].includes(_0x2fa097);
}
function getNode(_0x54614e, _0x3da2c7) {
  if (_0x54614e instanceof Map) {
    return _0x54614e.get(_0x3da2c7) || null;
  }
  return _0x54614e?.[_0x3da2c7] || null;
}
function isVisualMediaNode(_0x271d80) {
  const rendererNodeLabelKind = getRendererNodeLabelKind(_0x271d80?.type);
  if (rendererNodeLabelKind) {
    return rendererNodeLabelKind === "image" || rendererNodeLabelKind === "video";
  }
  const _0x5726d4 = String(_0x271d80?.type || "").trim().toLowerCase();
  return _0x5726d4.includes("image") || _0x5726d4.includes("video") || _0x5726d4.includes("media-clip");
}
function resolveRenderScale(_0x478b67, _0x29b768) {
  const _0x57fb10 = Number(_0x478b67?.zoom);
  const _0x48baef = Number(_0x29b768);
  return (Number.isFinite(_0x57fb10) && _0x57fb10 > 0 ? _0x57fb10 : 1) * (Number.isFinite(_0x48baef) && _0x48baef > 0 ? _0x48baef : 1);
}
function buildRasterVisualStateSignature(_0x3b98a0, _0x4bc4af) {
  return [...toIdSet(_0x3b98a0?.invalidNodeIds)].filter(_0x5957da => _0x4bc4af.has(_0x5957da)).map(String).sort().join("");
}
function buildRasterPresentationIdentity(_0x4469bd, _0x641215 = resolveRendererPreviewNodePresentation) {
  if (!_0x4469bd || typeof _0x4469bd !== "object") {
    return "";
  }
  const _0x5d6029 = _0x641215(_0x4469bd, {
    displayFirst: true
  });
  const geometry = _0x5d6029.geometry || {};
  return [_0x5d6029.kind, _0x5d6029.text, Number.isFinite(Number(geometry.x)) ? Number(geometry.x) : 0, Number.isFinite(Number(geometry.y)) ? Number(geometry.y) : 0, Math.max(1, Number(geometry.width) || 1), Math.max(1, Number(geometry.height) || 1), ..._0x5d6029.sources].join("");
}
function buildRasterPresentationIdentityCacheKey(node) {
  const _0x3ba1d2 = Number(node?._bizRev);
  if (!Number.isFinite(_0x3ba1d2)) {
    return null;
  }
  const _0x4d209f = (_0x106c21, _0x238fc7) => {
    const _0x5e8ffb = Number(_0x106c21);
    if (Number.isFinite(_0x5e8ffb)) {
      return _0x5e8ffb;
    } else {
      return _0x238fc7;
    }
  };
  return [_0x3ba1d2, _0x4d209f(node?.x, 0), _0x4d209f(node?.y, 0), Math.max(1, _0x4d209f(node?.width, 160)), Math.max(1, _0x4d209f(node?.height, 120))].join("");
}
function collectExplicitDomRequiredIds({
  selectedNodeIds: _0x5d334d,
  hoveredNodeIds: _0x5170ed,
  hoverNodeId: _0x68a981,
  dragNodeIds: _0x1b05bb,
  connOverlay: _0x418ad8,
  pickConnectMode: _0x3442e7,
  activeMediaNodeIds: _0x200431,
  domRequiredNodeIds: _0x12df3c
} = {}) {
  const set = new Set();
  for (const _0x1adee6 of [_0x5d334d, _0x5170ed, _0x1b05bb, _0x200431, _0x12df3c]) {
    for (const _0x17f80a of toIdSet(_0x1adee6)) {
      set.add(_0x17f80a);
    }
  }
  for (const _0x4eb530 of [_0x68a981, _0x418ad8?.srcId, _0x418ad8?.hoverId, _0x3442e7?.active ? _0x3442e7.sourceNodeId : null, _0x3442e7?.active ? _0x3442e7.srcId : null, _0x3442e7?.active ? _0x3442e7.hoverNodeId : null, _0x3442e7?.active ? _0x3442e7.hoverId : null]) {
    if (_0x4eb530 != null && _0x4eb530 !== "") {
      set.add(_0x4eb530);
    }
  }
  for (const _0x1a33f2 of [_0x418ad8?.activeNodeIds, _0x3442e7?.active ? _0x3442e7.activeNodeIds : null]) {
    for (const _0x3d8ce5 of toIdSet(_0x1a33f2)) {
      set.add(_0x3d8ce5);
    }
  }
  return set;
}
export function resolveRendererRasterPreviewSources(_0x1b2bd5) {
  return resolveRendererPreviewNodePresentation(_0x1b2bd5, {
    displayFirst: false
  }).sources;
}
export function createRendererRasterPreviewCoordinator({
  layer = null,
  createLayer = createRendererRasterPreviewLayer,
  isRasterSupportedNode = defaultSupportsRasterPreview,
  isDomMediaPresented = null,
  onMediaPresented = null,
  onRasterMediaClaimed = null,
  onRasterHandoffFrame = null,
  resolvePresentation = resolveRendererPreviewNodePresentation
} = {}) {
  const _0x1e0b39 = () => createLayer({
    resolveMediaSources: resolveRendererRasterPreviewSources,
    onMediaPresented: _0x240859
  });
  let _0x90c1dc = layer || _0x1e0b39();
  let set = new Set();
  let set2 = new Set();
  let set3 = new Set();
  let set4 = new Set();
  let map = new Map();
  const map2 = new Map();
  let _0x50c10d = "";
  let _0x21f7e8 = false;
  let _0x47be10 = false;
  let _0x16cfdf = null;
  let _0x177685 = {
    active: false
  };
  let _0x24de3a = null;
  function _0x240859(_0x254047) {
    const _0x5eaba8 = _0x24de3a;
    const _0xe02c59 = _0x5eaba8 ? (_0x254047?.nodeIds || []).filter(_0x1c9e4f => _0x5eaba8.identities.has(_0x1c9e4f) && _0x5eaba8.identities.get(_0x1c9e4f) === buildRasterPresentationIdentity(getNode(_0x5eaba8.nodes, _0x1c9e4f), resolvePresentation)) : [];
    if (_0xe02c59.length) {
      for (const _0x3bf40c of _0xe02c59) {
        set4.add(_0x3bf40c);
        set.add(_0x3bf40c);
        set2.delete(_0x3bf40c);
      }
      onRasterMediaClaimed?.(_0xe02c59);
    }
    onMediaPresented?.(_0x254047);
  }
  function _0xe40e69(_0xcd49bb, _0x3b72cd) {
    const rasterPresentationIdentityCacheKey = buildRasterPresentationIdentityCacheKey(_0x3b72cd);
    const _0x1dbd9d = map2.get(_0xcd49bb);
    if (rasterPresentationIdentityCacheKey !== null && _0x1dbd9d?.cacheKey === rasterPresentationIdentityCacheKey) {
      return _0x1dbd9d.identity;
    }
    const rasterPresentationIdentity = buildRasterPresentationIdentity(_0x3b72cd, resolvePresentation);
    if (rasterPresentationIdentityCacheKey === null) {
      map2.delete(_0xcd49bb);
    } else {
      map2.set(_0xcd49bb, {
        cacheKey: rasterPresentationIdentityCacheKey,
        identity: rasterPresentationIdentity
      });
    }
    return rasterPresentationIdentity;
  }
  function _0x14a198({
    canvasEl: _0x2af3a1,
    nodes: _0x1cce44,
    scenePlan: _0x4d68f7,
    selectedNodeIds: _0x583ac0,
    hoveredNodeIds: _0x607e7d,
    hoverNodeId: _0x26dbf4,
    dragNodeIds: _0x2a56b7,
    connOverlay: _0x18709b,
    pickConnectMode: _0x380dfe,
    activeMediaNodeIds: _0x526889,
    domRequiredNodeIds: _0x6fc69,
    viewport: _0x206209,
    containerWidth: _0x45815b,
    containerHeight: _0x1c74f9,
    viewportBusy = false,
    mediaLoadingBusy = viewportBusy,
    freezeRasterSurface = false,
    lockRasterParticipation = false,
    deferInitialPlanning = false,
    releaseFullSurface: _0x531c91,
    devicePixelRatio = typeof window !== "undefined" ? window.devicePixelRatio : 1
  } = {}) {
    _0x24de3a = null;
    _0x21f7e8 = mediaLoadingBusy === true;
    const _0x4d2d14 = _0x16cfdf && _0x206209?.zoom === _0x16cfdf.zoom ? {
      active: true,
      dx: (_0x16cfdf.x - _0x206209.x) / _0x206209.zoom,
      dy: (_0x16cfdf.y - _0x206209.y) / _0x206209.zoom
    } : {
      active: false
    };
    if (!_0x4d2d14.dx && !_0x4d2d14.dy) {
      _0x4d2d14.active = false;
    }
    if (_0x4d2d14.active || !viewportBusy || _0x206209?.zoom !== _0x16cfdf?.zoom) {
      _0x177685 = _0x4d2d14;
    }
    _0x16cfdf = _0x206209 ? {
      ..._0x206209
    } : null;
    const _0x4f0b16 = toIdSet(_0x4d68f7?.fullSurfaceIds);
    const _0x5ac25f = toIdSet(_0x4d68f7?.proxySurfaceIds);
    const _0x4b9e45 = toIdSet(_0x4d68f7?.fullSurfaceReleaseIds);
    const _0x7664a1 = toIdSet(_0x4d68f7?.exactVisibleIds);
    const _0x334698 = _0x21f7e8 && _0x5ac25f.size >= DENSE_RASTER_MEDIA_DEFER_NODE_COUNT && set3.size === 0;
    if (set3.size === 0 && (deferInitialPlanning === true || _0x334698)) {
      const set5 = new Set();
      const set6 = new Set([..._0x7664a1].filter(_0x3332be => !_0x4f0b16.has(_0x3332be)));
      const set7 = new Set([..._0x4f0b16, ...set6]);
      const set8 = new Set([...set7].filter(_0x30d656 => _0x7664a1.has(_0x30d656)));
      const set9 = new Set([..._0x4b9e45].filter(_0x5f1255 => !_0x7664a1.has(_0x5f1255) || !isVisualMediaNode(getNode(_0x1cce44, _0x5f1255))));
      if (typeof _0x531c91 === "function") {
        for (const _0x44b2c7 of set9) {
          _0x531c91(_0x44b2c7);
        }
      }
      set = set5;
      set2 = new Set(set8);
      const _0x4b0399 = "deferred-initial:" + _0x4f0b16.size + ":" + set6.size;
      const _0x48e454 = {
        active: false,
        rasterIds: set5,
        domProxyIds: set6,
        reason: "deferred-initial-raster-planning",
        signature: _0x4b0399,
        coverageSignature: _0x4b0399,
        stats: {
          scenePressure: Number(_0x4d68f7?.pressure) || 0,
          proxyPressure: 0,
          activationSignal: 0,
          activationFloor: 0,
          rasterShare: 0,
          proxyCount: _0x5ac25f.size,
          rasterCandidateCount: 0,
          rasterCount: 0,
          domProxyCount: set6.size,
          interactiveDomCount: 0,
          unsupportedDomCount: 0,
          projectedDomCount: 0,
          exactVisibleCount: _0x7664a1.size,
          exactVisibleCoveredCount: _0x7664a1.size,
          exactVisibleMissingCount: 0
        }
      };
      return {
        active: false,
        rasterIds: set5,
        domProxyIds: set6,
        domPreviewCandidateIds: set7,
        domPreviewMediaSourceOwnerIds: set8,
        releasableFullSurfaceIds: set9,
        policy: _0x48e454,
        layerStats: {
          active: false,
          supported: true,
          deferred: true,
          drawnNodeIds: [],
          drawnMediaNodeIds: []
        },
        freezeActive: false,
        signature: _0x4b0399
      };
    }
    const set5 = new Set([..._0x5ac25f].filter(_0x3fac0d => {
      const node = getNode(_0x1cce44, _0x3fac0d);
      if (!isRasterSupportedNode(node, _0x3fac0d)) {
        return false;
      }
      return !_0x334698 || !_0x7664a1.has(_0x3fac0d) || !isVisualMediaNode(node);
    }));
    const _0x382967 = planRendererRasterProxies({
      nodes: _0x1cce44,
      fullSurfaceIds: _0x4f0b16,
      proxySurfaceIds: _0x5ac25f,
      exactVisibleIds: _0x4d68f7?.exactVisibleIds,
      rasterSupportedNodeIds: set5,
      previousRasterIds: set,
      selectedNodeIds: _0x583ac0,
      hoveredNodeIds: _0x607e7d,
      hoverNodeId: _0x26dbf4,
      dragNodeIds: _0x2a56b7,
      connOverlay: _0x18709b,
      pickConnectMode: _0x380dfe,
      activeMediaNodeIds: _0x526889,
      domRequiredNodeIds: _0x6fc69,
      viewport: _0x206209,
      scenePressure: _0x4d68f7?.pressure
    });
    const explicitDomRequiredIds = collectExplicitDomRequiredIds({
      selectedNodeIds: _0x583ac0,
      hoveredNodeIds: _0x607e7d,
      hoverNodeId: _0x26dbf4,
      dragNodeIds: _0x2a56b7,
      connOverlay: _0x18709b,
      pickConnectMode: _0x380dfe,
      activeMediaNodeIds: _0x526889,
      domRequiredNodeIds: _0x6fc69
    });
    const set6 = new Set();
    const set7 = new Set();
    if (typeof _0x90c1dc.captureNodeFrame === "function" && typeof onRasterHandoffFrame === "function") {
      for (const _0x152ea1 of set4) {
        if (!explicitDomRequiredIds.has(_0x152ea1) || !_0x7664a1.has(_0x152ea1)) {
          continue;
        }
        const node = getNode(_0x1cce44, _0x152ea1);
        if (!node || map.get(_0x152ea1) !== _0xe40e69(_0x152ea1, node)) {
          continue;
        }
        let _0x2f9fa2 = false;
        try {
          _0x2f9fa2 = isDomMediaPresented?.(_0x152ea1, node) === true;
        } catch {}
        if (_0x2f9fa2) {
          continue;
        }
        set6.add(_0x152ea1);
        const _0x509244 = _0x90c1dc.captureNodeFrame(_0x152ea1);
        if (!_0x509244) {
          continue;
        }
        try {
          onRasterHandoffFrame(_0x152ea1, _0x509244);
          set7.add(_0x152ea1);
        } catch {}
      }
    }
    const set8 = new Set([...set4].filter(_0x230f23 => {
      const _0x3694f5 = explicitDomRequiredIds.has(_0x230f23);
      if (typeof isDomMediaPresented !== "function" || _0x382967.rasterIds.has(_0x230f23) || !_0x7664a1.has(_0x230f23) || _0x3694f5 && !set6.has(_0x230f23) || set7.has(_0x230f23)) {
        return false;
      }
      const node = getNode(_0x1cce44, _0x230f23);
      if (!node || !isVisualMediaNode(node)) {
        return false;
      }
      if (map.get(_0x230f23) !== _0xe40e69(_0x230f23, node)) {
        return false;
      }
      try {
        return isDomMediaPresented?.(_0x230f23, node) !== true;
      } catch {
        return true;
      }
    }));
    const _0x24d0be = lockRasterParticipation === true && freezeRasterSurface === true && viewportBusy === true;
    const _0x305e3b = _0x24d0be && set3.size === 0 ? new Set() : _0x382967.rasterIds;
    const set9 = new Set([..._0x305e3b, ...set8]);
    const _0x3de1aa = [..._0x305e3b].filter(_0x304885 => _0x7664a1.has(_0x304885));
    const _0xd03955 = [...set3].some(_0x57a634 => !set9.has(_0x57a634));
    const rasterVisualStateSignature = buildRasterVisualStateSignature(_0x18709b, _0x382967.rasterIds);
    const _0x323769 = rasterVisualStateSignature !== _0x50c10d;
    const _0x385f0f = [...set3].some(_0x31b7b7 => {
      const node = getNode(_0x1cce44, _0x31b7b7);
      return !node || map.get(_0x31b7b7) !== _0xe40e69(_0x31b7b7, node);
    });
    const _0xa06ff0 = [...set3].some(_0x1dbae2 => explicitDomRequiredIds.has(_0x1dbae2));
    const _0x2cfc44 = freezeRasterSurface === true && viewportBusy && set3.size > 0 && (_0x305e3b.size > 0 || _0x24d0be) && !_0x323769 && !_0x385f0f && !_0xa06ff0;
    const _0x4faae5 = _0x323769 || _0x385f0f || _0xa06ff0 || !_0x2cfc44 && _0xd03955;
    const _0x3d51de = _0x2cfc44 ? set3 : set9;
    _0x24de3a = {
      nodes: _0x1cce44,
      identities: new Map([..._0x3d51de].filter(_0x4afc0d => !explicitDomRequiredIds.has(_0x4afc0d) && _0x305e3b.has(_0x4afc0d)).map(_0x2aaacf => [_0x2aaacf, _0xe40e69(_0x2aaacf, getNode(_0x1cce44, _0x2aaacf))]))
    };
    const _0x450834 = _0x90c1dc.sync(_0x2af3a1, _0x1cce44, _0x3d51de, {
      forceRender: _0x4faae5,
      reuseWhileBusy: _0x2cfc44 || viewportBusy && !_0x4faae5 && _0x3de1aa.every(_0x504c4e => set.has(_0x504c4e)),
      renderScale: resolveRenderScale(_0x206209, devicePixelRatio),
      mediaLoadNodeIds: _0x7664a1,
      viewport: _0x206209,
      viewportBusy: viewportBusy,
      mediaLoadingBusy: _0x21f7e8 || _0x47be10,
      invalidNodeIds: _0x18709b?.invalidNodeIds,
      sourceNodeId: _0x18709b?.srcId,
      hoverNodeId: _0x18709b?.hoverId || (_0x380dfe?.active ? _0x380dfe.hoverNodeId : null)
    });
    const _0x2e7b21 = _0x450834?.supported === true && _0x450834?.active === true ? toIdSet(_0x450834.drawnNodeIds) : new Set();
    const _0x2a092e = _0x450834?.supported === true && _0x450834?.active === true ? toIdSet(_0x450834.drawnMediaNodeIds) : new Set();
    set3 = _0x2e7b21;
    set4 = _0x2a092e;
    map = new Map([..._0x2e7b21].map(_0x33919d => [_0x33919d, _0xe40e69(_0x33919d, getNode(_0x1cce44, _0x33919d))]));
    for (const _0x143804 of map2.keys()) {
      if (!_0x2e7b21.has(_0x143804)) {
        map2.delete(_0x143804);
      }
    }
    _0x50c10d = rasterVisualStateSignature;
    const set10 = new Set([...(_0x2cfc44 ? _0x2e7b21 : _0x305e3b)].filter(_0x558101 => _0x2e7b21.has(_0x558101) && (!isVisualMediaNode(getNode(_0x1cce44, _0x558101)) || _0x2a092e.has(_0x558101) || _0x2cfc44 && _0x206209?.zoom <= RENDERER_VIRTUALIZATION_CONFIG.veryDenseLowZoomThreshold && !isRendererFastPreviewMediaReadable(getNode(_0x1cce44, _0x558101), {
      viewport: _0x206209
    }) && !set2.has(_0x558101)) && getNode(_0x1cce44, _0x558101) && !explicitDomRequiredIds.has(_0x558101)));
    const set11 = new Set(_0x382967.domProxyIds);
    const _0x38d318 = viewportBusy ? selectRendererMotionAheadMediaIds([..._0x382967.rasterIds].filter(_0x537c9d => !set10.has(_0x537c9d) && isVisualMediaNode(getNode(_0x1cce44, _0x537c9d))).map(_0x906fea => ({
      nodeId: _0x906fea,
      geometry: getNode(_0x1cce44, _0x906fea)
    })), {
      viewport: _0x206209,
      previewMotion: _0x177685,
      containerWidth: _0x45815b,
      containerHeight: _0x1c74f9
    }) : new Set();
    for (const _0x514206 of _0x382967.rasterIds) {
      if (!set10.has(_0x514206) && (_0x450834?.active !== true || _0x7664a1.has(_0x514206) || _0x38d318.has(_0x514206))) {
        set11.add(_0x514206);
      }
    }
    set = set10;
    const set12 = new Set([..._0x4f0b16, ...set11]);
    for (const _0x4bfeb0 of set10) {
      set12.delete(_0x4bfeb0);
      set11.delete(_0x4bfeb0);
    }
    const set13 = new Set(_0x2cfc44 ? [..._0x382967.rasterIds].filter(_0x2338d4 => !set10.has(_0x2338d4)) : []);
    const set14 = new Set([...set12].filter(_0x353c93 => _0x7664a1.has(_0x353c93) && !set13.has(_0x353c93) || _0x38d318.has(_0x353c93)));
    if (_0x2cfc44) {
      for (const _0x353806 of set2) {
        if (set12.has(_0x353806) && _0x7664a1.has(_0x353806) && !_0x2a092e.has(_0x353806)) {
          set14.add(_0x353806);
        }
      }
    }
    if (_0x24d0be) {
      for (const _0x44ba07 of set2) {
        if (_0x2a092e.has(_0x44ba07) || !getNode(_0x1cce44, _0x44ba07)) {
          continue;
        }
        set12.add(_0x44ba07);
        set11.add(_0x44ba07);
        set14.add(_0x44ba07);
      }
    }
    set2 = new Set(set14);
    const set15 = new Set([..._0x4b9e45].filter(_0x681e82 => !_0x7664a1.has(_0x681e82) || !isVisualMediaNode(getNode(_0x1cce44, _0x681e82)) || set10.has(_0x681e82)));
    if (typeof _0x531c91 === "function") {
      for (const _0x4303a7 of set15) {
        _0x531c91(_0x4303a7);
      }
    }
    return {
      active: set10.size > 0,
      rasterIds: set10,
      domProxyIds: set11,
      domPreviewCandidateIds: set12,
      domPreviewMediaSourceOwnerIds: set14,
      releasableFullSurfaceIds: set15,
      policy: _0x382967,
      layerStats: _0x450834,
      freezeActive: _0x2cfc44,
      signature: _0x382967.signature + "|claimed:" + [...set10].join("") + "|handoff:" + [...set8].join("")
    };
  }
  function _0x154adf() {
    _0x24de3a = null;
    set = new Set();
    set2 = new Set();
    set3 = new Set();
    set4 = new Set();
    map = new Map();
    map2.clear();
    _0x50c10d = "";
    _0x21f7e8 = false;
    _0x47be10 = false;
    _0x16cfdf = null;
    _0x177685 = {
      active: false
    };
    _0x90c1dc.destroy?.();
    if (!layer) {
      _0x90c1dc = _0x1e0b39();
    }
  }
  function _0x5df7b3(_0x184d83) {
    _0x47be10 = _0x184d83 === true;
    return _0x90c1dc.setMediaLoadingBusy?.(_0x21f7e8 || _0x47be10) || null;
  }
  function _0x26a56c(_0xbfffc6) {
    const _0x21f0c2 = String(_0xbfffc6 || "").trim();
    if (!_0x21f0c2) {
      return false;
    }
    const _0x5c9f68 = set3.has(_0x21f0c2) || set4.has(_0x21f0c2) || set.has(_0x21f0c2);
    if (typeof _0x90c1dc.excludeNode !== "function") {
      return false;
    }
    const _0x2d3e50 = _0x90c1dc.excludeNode(_0x21f0c2) === true;
    if (!_0x2d3e50 && !_0x5c9f68) {
      return false;
    }
    set3.delete(_0x21f0c2);
    set4.delete(_0x21f0c2);
    map.delete(_0x21f0c2);
    map2.delete(_0x21f0c2);
    set.delete(_0x21f0c2);
    return true;
  }
  function _0x3d4e39(_0x4075cf) {
    const _0x619ec6 = String(_0x4075cf || "").trim();
    if (!_0x619ec6 || !set3.has(_0x619ec6)) {
      return null;
    }
    return _0x90c1dc.captureNodeFrame?.(_0x619ec6) || null;
  }
  return {
    sync: _0x14a198,
    reset: _0x154adf,
    captureNodeFrame: _0x3d4e39,
    excludeNode: _0x26a56c,
    setMediaLoadingBusy: _0x5df7b3,
    getStats: () => _0x90c1dc.getStats?.() || null
  };
}
