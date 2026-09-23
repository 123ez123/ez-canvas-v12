import { clearCanvasNearbyVideoWarmup, syncCanvasNearbyVideoWarmup } from "./canvasMediaWarmup.js";
import { isNodeInsideViewportPadding } from "./rendererVirtualization.js";
import { buildCanvasVideoProxyPromotionPatch } from "../services/canvasMediaLocalService.js";
import { cancelVideoProxyMigrationTask, getLegacyProjectImportVideoProxyMigration, requestVisibleVideoProxyMigration, subscribeVideoProxyMigrationUpdates } from "../services/mediaTaskService.js";
import { screenToWorld } from "./math.js";
import { isViewportPanPreviewActive } from "./viewportPanPreview.js";
const DEFAULT_DEBOUNCE_MS = 160;
const LOW_ZOOM_VIDEO_WARMUP_THRESHOLD = 0.45;
const DEFAULT_PROXY_MIGRATION_BATCH_SIZE = 4;
const MAX_PROXY_MIGRATION_BATCH_SIZE = 8;
const MAX_PENDING_PROXY_MIGRATION_UPDATE_COUNT = 120 + MAX_PROXY_MIGRATION_BATCH_SIZE;
const PROXY_MIGRATION_TERMINAL_STATUSES = new Set(["complete", "failed", "cancelled"]);
function normalizeViewport(_0x278fa3) {
  return {
    x: Number.isFinite(Number(_0x278fa3?.x)) ? Number(_0x278fa3.x) : 0,
    y: Number.isFinite(Number(_0x278fa3?.y)) ? Number(_0x278fa3.y) : 0,
    zoom: Number.isFinite(Number(_0x278fa3?.zoom)) && Number(_0x278fa3.zoom) > 0 ? Number(_0x278fa3.zoom) : 1
  };
}
function readStoreSnapshot(_0x426cb3) {
  return _0x426cb3?.getStateRaw?.() || _0x426cb3?.getState?.() || {};
}
function getContainerSize(_0x4ab58d) {
  return {
    width: Math.max(1, Number(_0x4ab58d?.clientWidth) || 1600),
    height: Math.max(1, Number(_0x4ab58d?.clientHeight) || 900)
  };
}
function normalizeProxyMigrationBatchSize(_0x5f3a34) {
  const _0x47402d = Math.trunc(Number(_0x5f3a34));
  if (!Number.isFinite(_0x47402d) || _0x47402d < 1) {
    return DEFAULT_PROXY_MIGRATION_BATCH_SIZE;
  }
  return Math.min(MAX_PROXY_MIGRATION_BATCH_SIZE, _0x47402d);
}
function sortProxyMigrationNodeIdsByPriority({
  nodeIds: _0xc0e810,
  nodes: _0x2f489c,
  selectedNodeIds: _0x4b1062,
  viewport: _0x453a04,
  containerEl: _0x4dcc79
}) {
  const set = new Set(_0x4b1062 || []);
  const {
    width: width,
    height: height
  } = getContainerSize(_0x4dcc79);
  const _0x32fe53 = screenToWorld(width / 2, height / 2, normalizeViewport(_0x453a04));
  return (_0xc0e810 || []).map((_0x2c6b23, _0x2088fa) => {
    const _0x592a18 = _0x2f489c?.[_0x2c6b23] || {};
    const _0x5e241a = Number(_0x592a18.x || 0) + Number(_0x592a18.width || 0) / 2;
    const _0x3bb396 = Number(_0x592a18.y || 0) + Number(_0x592a18.height || 0) / 2;
    const _0x1cfa26 = _0x5e241a - _0x32fe53.x;
    const _0x4da89c = _0x3bb396 - _0x32fe53.y;
    return {
      nodeId: _0x2c6b23,
      index: _0x2088fa,
      selected: set.has(_0x2c6b23),
      distanceSq: _0x1cfa26 * _0x1cfa26 + _0x4da89c * _0x4da89c
    };
  }).sort((_0x5dc00c, _0x30b878) => {
    if (_0x5dc00c.selected !== _0x30b878.selected) {
      if (_0x5dc00c.selected) {
        return -1;
      } else {
        return 1;
      }
    }
    return _0x5dc00c.distanceSq - _0x30b878.distanceSq || _0x5dc00c.index - _0x30b878.index;
  }).map(_0xad95be => _0xad95be.nodeId);
}
export function collectVisibleLegacySourceVideoNodeIds({
  nodes: _0x1a9461,
  viewport: _0x5dad07,
  containerEl: _0x2af1ab,
  isLegacySourceVideo = getLegacyProjectImportVideoProxyMigration,
  buildProxyPromotionPatch = buildCanvasVideoProxyPromotionPatch
} = {}) {
  const viewport = normalizeViewport(_0x5dad07);
  if (viewport.zoom > LOW_ZOOM_VIDEO_WARMUP_THRESHOLD) {
    return [];
  }
  const {
    width: width,
    height: height
  } = getContainerSize(_0x2af1ab);
  const _0x2736c3 = Array.isArray(_0x1a9461) ? _0x1a9461 : Object.values(_0x1a9461 || {});
  const _0x5190fc = [];
  for (const _0xfa4cbb of _0x2736c3) {
    const _0x3a7c9b = String(_0xfa4cbb?.type || "").trim().toLowerCase() === "source-video" && !!buildProxyPromotionPatch(_0xfa4cbb);
    if (!_0xfa4cbb?.id || !isLegacySourceVideo(_0xfa4cbb) && !_0x3a7c9b) {
      continue;
    }
    if (!isNodeInsideViewportPadding(_0xfa4cbb, viewport, width, height, 0)) {
      continue;
    }
    _0x5190fc.push(String(_0xfa4cbb.id));
  }
  return _0x5190fc;
}
function buildCanvasViewportVideoWarmupScopeSignature(_0x29bb32 = {}) {
  const viewport = normalizeViewport(_0x29bb32.viewport);
  const _0x5dd70f = Number.isFinite(Number(_0x29bb32._nodeGeometryRev)) ? Number(_0x29bb32._nodeGeometryRev) : 0;
  const _0x1079ab = Array.isArray(_0x29bb32.selectedNodeIds) ? _0x29bb32.selectedNodeIds.map(_0x80bd0e => String(_0x80bd0e || "")) : [];
  return [viewport.x, viewport.y, viewport.zoom, _0x5dd70f, JSON.stringify(_0x1079ab)].join(":");
}
export function buildCanvasViewportVideoWarmupSignature(_0x11d2e2 = {}) {
  const _0x52a0b9 = Number.isFinite(Number(_0x11d2e2._sourceVideoRev)) ? Number(_0x11d2e2._sourceVideoRev) : 0;
  return buildCanvasViewportVideoWarmupScopeSignature(_0x11d2e2) + ":" + _0x52a0b9;
}
export function createCanvasViewportVideoWarmupController({
  store: _0x4e0969,
  containerEl: _0x1613b5,
  debounceMs = DEFAULT_DEBOUNCE_MS,
  syncWarmup = syncCanvasNearbyVideoWarmup,
  clearWarmup = clearCanvasNearbyVideoWarmup,
  requestProxyMigration = requestVisibleVideoProxyMigration,
  isLegacySourceVideo = getLegacyProjectImportVideoProxyMigration,
  buildProxyPromotionPatch = buildCanvasVideoProxyPromotionPatch,
  resolveProxyMigrationBatchSize = () => DEFAULT_PROXY_MIGRATION_BATCH_SIZE,
  proxyMigrationBatchIntervalMs = debounceMs,
  isViewportInteractionActive = isViewportPanPreviewActive,
  subscribeProxyMigrationUpdates = subscribeVideoProxyMigrationUpdates,
  cancelProxyMigrationTask = cancelVideoProxyMigrationTask,
  setTimer = setTimeout,
  clearTimer = clearTimeout
} = {}) {
  if (!_0x4e0969 || typeof syncWarmup !== "function" || typeof clearWarmup !== "function") {
    return () => {};
  }
  const _0x155661 = Math.max(120, Math.min(200, Number(debounceMs) || DEFAULT_DEBOUNCE_MS));
  const _0x5be4e5 = Math.max(120, Math.min(200, Number(proxyMigrationBatchIntervalMs) || _0x155661));
  let _0x49d06f = null;
  let _0x161fde = null;
  let _0x36416d = [];
  let _0x441b36 = "";
  let _0x1b5335 = null;
  const map = new Map();
  const map2 = new Map();
  let _0x1658d4 = false;
  let _0x30171d = true;
  let _0x3f08f7 = "";
  let _0x2214f2 = "";
  let _0x64da6e = null;
  let set = new Set();
  const _0xba4368 = () => {
    if (_0x49d06f === null) {
      return false;
    }
    clearTimer(_0x49d06f);
    _0x49d06f = null;
    return true;
  };
  const _0x3f5a70 = () => {
    _0x36416d = [];
    _0x441b36 = "";
    _0x1b5335 = null;
    if (_0x161fde === null) {
      return false;
    }
    clearTimer(_0x161fde);
    _0x161fde = null;
    return true;
  };
  const _0x197509 = _0x4e775d => {
    for (const [_0x31991e, _0x1d38e4] of map2) {
      if (_0x1d38e4.entry === _0x4e775d) {
        map2.delete(_0x31991e);
      }
    }
  };
  const _0x8e03d0 = _0x5f0fa8 => {
    if (!_0x5f0fa8 || map.get(_0x5f0fa8.nodeId) !== _0x5f0fa8) {
      return false;
    }
    map.delete(_0x5f0fa8.nodeId);
    _0x197509(_0x5f0fa8);
    return true;
  };
  const _0x3c8a82 = (_0x136ae3 = {}) => {
    const _0x132119 = String(_0x136ae3?.taskId || _0x136ae3?.id || "").trim();
    if (_0x132119) {
      for (const _0x468da9 of map.values()) {
        if (_0x468da9.taskId === _0x132119) {
          return _0x468da9;
        }
      }
      return null;
    }
    const _0x5e3aee = String(_0x136ae3?.nodeId || "").trim();
    const _0x32a966 = _0x5e3aee ? map.get(_0x5e3aee) || null : null;
    if (_0x32a966?.taskId) {
      return _0x32a966;
    } else {
      return null;
    }
  };
  const _0x1ebb3e = (_0x168143 = {}) => {
    const _0x25c938 = String(_0x168143?.taskId || _0x168143?.id || "").trim();
    const _0x353cff = String(_0x168143?.nodeId || "").trim();
    const _0x23d83a = _0x353cff ? map.get(_0x353cff) || null : null;
    const _0x22062b = _0x23d83a?.status === "submitting" && !_0x23d83a.taskId ? _0x23d83a : null;
    const _0x584e9c = String(_0x168143?.status || "").trim().toLowerCase();
    if (!_0x25c938 || !_0x22062b) {
      const _0x745f30 = !!_0x25c938 && PROXY_MIGRATION_TERMINAL_STATUSES.has(_0x584e9c) && Array.from(map.values()).some(_0x2c469e => _0x2c469e?.status === "submitting" && !_0x2c469e?.taskId);
      if (!_0x745f30) {
        return false;
      }
    }
    if (!map2.has(_0x25c938)) {
      while (map2.size >= MAX_PENDING_PROXY_MIGRATION_UPDATE_COUNT) {
        const value = map2.keys().next().value;
        map2.delete(value);
      }
    } else {
      map2.delete(_0x25c938);
    }
    map2.set(_0x25c938, {
      entry: _0x22062b,
      event: _0x168143
    });
    return true;
  };
  const _0x3b4f48 = (_0x3bb726, _0x1f91a1) => {
    let _0x32ea21 = null;
    for (const [_0x287260, _0x1be9c3] of map2) {
      const _0x1ed8ea = _0x1be9c3.entry === _0x3bb726;
      const _0x44c863 = !_0x1be9c3.entry && _0x287260 === _0x1f91a1;
      if (_0x287260 === _0x1f91a1 && (_0x1ed8ea || _0x44c863)) {
        _0x32ea21 = _0x1be9c3.event;
      }
      if (_0x1ed8ea || _0x44c863) {
        map2.delete(_0x287260);
      }
    }
    return _0x32ea21;
  };
  const _0x70d193 = response_25755a => {
    if (!response_25755a || response_25755a.cancelRequested || response_25755a.status !== "waiting" || !response_25755a.taskId) {
      return false;
    }
    response_25755a.cancelRequested = true;
    try {
      Promise.resolve(cancelProxyMigrationTask(response_25755a.taskId)).then(_0x4d1cd5 => {
        if (map.get(response_25755a.nodeId) !== response_25755a) {
          return;
        }
        const _0x4eff6d = String(_0x4d1cd5?.task?.status || _0x4d1cd5?.status || "").trim().toLowerCase();
        if (_0x4eff6d) {
          response_25755a.status = _0x4eff6d;
        }
        if (PROXY_MIGRATION_TERMINAL_STATUSES.has(_0x4eff6d)) {
          if (_0x8e03d0(response_25755a)) {
            _0x457851();
          }
          return;
        }
        if (_0x4d1cd5?.skipped === true || _0x4d1cd5?.ok === false) {
          response_25755a.cancelRequested = false;
        }
      }).catch(_0x675c02 => {
        response_25755a.cancelRequested = false;
        console.warn("[canvasViewportVideoWarmup] proxy migration cancel failed:", _0x675c02);
      });
    } catch (error_2c14ca) {
      response_25755a.cancelRequested = false;
      console.warn("[canvasViewportVideoWarmup] proxy migration cancel failed:", error_2c14ca);
    }
    return true;
  };
  const _0x4253f5 = _0x1105ba => _0x64da6e === _0x2214f2 && !set.has(_0x1105ba.nodeId);
  const _0x10210c = () => {
    for (const _0x2e6fad of map.values()) {
      if (!_0x4253f5(_0x2e6fad)) {
        continue;
      }
      _0x70d193(_0x2e6fad);
    }
  };
  const _0x50a219 = (_0x459c3a, _0x5e7e19, _0x1b49eb) => {
    const response_2aa1ab = {
      nodeId: _0x459c3a,
      taskId: "",
      status: "submitting",
      signature: _0x5e7e19,
      viewport: _0x1b49eb,
      cancelRequested: false
    };
    map.set(_0x459c3a, response_2aa1ab);
    try {
      Promise.resolve(requestProxyMigration(_0x459c3a)).then(response_cc8a21 => {
        if (map.get(_0x459c3a) !== response_2aa1ab) {
          return;
        }
        if (!response_cc8a21 || typeof response_cc8a21 !== "object") {
          _0x8e03d0(response_2aa1ab);
          _0x457851();
          return;
        }
        response_2aa1ab.taskId = String(response_cc8a21.taskId || response_cc8a21.id || "").trim();
        response_2aa1ab.status = String(response_cc8a21.status || "waiting").trim().toLowerCase();
        const _0x2793fd = _0x3b4f48(response_2aa1ab, response_2aa1ab.taskId);
        if (_0x2793fd) {
          _0x5573e0(response_2aa1ab, _0x2793fd);
          if (map.get(_0x459c3a) !== response_2aa1ab) {
            return;
          }
        }
        if (_0x4253f5(response_2aa1ab)) {
          _0x70d193(response_2aa1ab);
        }
        if (PROXY_MIGRATION_TERMINAL_STATUSES.has(response_2aa1ab.status)) {
          _0x8e03d0(response_2aa1ab);
          _0x457851();
        }
      }).catch(_0x4ddf56 => {
        if (_0x8e03d0(response_2aa1ab)) {
          _0x457851();
        }
        console.warn("[canvasViewportVideoWarmup] proxy migration request failed:", _0x4ddf56);
      });
    } catch (error_32fd9f) {
      if (_0x8e03d0(response_2aa1ab)) {
        _0x457851();
      }
      console.warn("[canvasViewportVideoWarmup] proxy migration request failed:", error_32fd9f);
    }
  };
  const _0x383909 = _0x1d71f2 => {
    try {
      return isViewportInteractionActive({
        viewport: _0x1d71f2,
        containerEl: _0x1613b5
      }) === true;
    } catch {
      return false;
    }
  };
  const _0x120095 = (_0x5325f1, _0x41945e) => {
    if (_0x1658d4 || !_0x30171d || _0x441b36 !== _0x5325f1 || _0x2214f2 !== _0x5325f1) {
      return;
    }
    if (_0x383909(_0x41945e)) {
      if (_0x161fde === null) {
        _0x161fde = setTimer(() => {
          _0x161fde = null;
          _0x120095(_0x5325f1, _0x41945e);
        }, _0x5be4e5);
        _0x161fde?.unref?.();
      }
      return;
    }
    let _0x40b9cf = DEFAULT_PROXY_MIGRATION_BATCH_SIZE;
    try {
      _0x40b9cf = resolveProxyMigrationBatchSize({
        queuedCount: _0x36416d.length,
        viewport: _0x41945e,
        containerEl: _0x1613b5
      });
    } catch {}
    const proxyMigrationBatchSize = normalizeProxyMigrationBatchSize(_0x40b9cf);
    const _0x434812 = Math.max(0, proxyMigrationBatchSize - map.size);
    if (_0x434812 === 0) {
      return;
    }
    const _0x4a8b37 = _0x36416d.splice(0, _0x434812);
    for (const _0x7e0746 of _0x4a8b37) {
      _0x50a219(_0x7e0746, _0x5325f1, _0x41945e);
    }
    if (_0x36416d.length === 0) {
      _0x441b36 = "";
      _0x1b5335 = null;
      return;
    }
  };
  const _0x457851 = () => {
    if (!_0x441b36 || !_0x1b5335) {
      return;
    }
    _0x120095(_0x441b36, _0x1b5335);
  };
  const _0x5573e0 = (response_4704e3, response_220f50 = {}) => {
    const _0x18d4b6 = String(response_220f50.status || "").trim().toLowerCase();
    if (_0x18d4b6) {
      response_4704e3.status = _0x18d4b6;
    }
    const _0x1e1c56 = String(response_220f50.taskId || response_220f50.id || "").trim();
    if (_0x1e1c56) {
      response_4704e3.taskId = _0x1e1c56;
    }
    if (_0x4253f5(response_4704e3)) {
      _0x70d193(response_4704e3);
    }
    if (!PROXY_MIGRATION_TERMINAL_STATUSES.has(_0x18d4b6)) {
      return;
    }
    if (!_0x8e03d0(response_4704e3)) {
      return;
    }
    _0x457851();
  };
  const _0x5359ad = subscribeProxyMigrationUpdates((_0x2b872c = {}) => {
    const _0x4f04eb = _0x3c8a82(_0x2b872c);
    if (!_0x4f04eb) {
      _0x1ebb3e(_0x2b872c);
      return;
    }
    _0x5573e0(_0x4f04eb, _0x2b872c);
  });
  const _0x2d7f86 = _0x1a4d03 => {
    if (_0x1658d4 || !_0x30171d) {
      return;
    }
    const viewport = normalizeViewport(_0x1a4d03?.viewport);
    const _0x1245f5 = viewport.zoom <= LOW_ZOOM_VIDEO_WARMUP_THRESHOLD;
    if (!_0x1245f5) {
      _0xba4368();
      _0x3f5a70();
      _0x3f08f7 = "";
      _0x2214f2 = "";
      _0x64da6e = "";
      set = new Set();
      _0x10210c();
      return;
    }
    const canvasViewportVideoWarmupSignature = buildCanvasViewportVideoWarmupSignature(_0x1a4d03);
    if (canvasViewportVideoWarmupSignature === _0x3f08f7) {
      return;
    }
    const canvasViewportVideoWarmupScopeSignature = buildCanvasViewportVideoWarmupScopeSignature(_0x1a4d03);
    const _0x1625ad = canvasViewportVideoWarmupScopeSignature !== _0x2214f2;
    _0x3f08f7 = canvasViewportVideoWarmupSignature;
    _0x2214f2 = canvasViewportVideoWarmupScopeSignature;
    _0xba4368();
    if (_0x1625ad) {
      _0x3f5a70();
    }
    const _0x298651 = () => {
      _0x49d06f = null;
      if (_0x1658d4 || !_0x30171d) {
        return;
      }
      const storeSnapshot = readStoreSnapshot(_0x4e0969);
      const viewport2 = normalizeViewport(storeSnapshot.viewport);
      if (viewport2.zoom > LOW_ZOOM_VIDEO_WARMUP_THRESHOLD) {
        _0x3f08f7 = "";
        return;
      }
      if (buildCanvasViewportVideoWarmupSignature(storeSnapshot) !== canvasViewportVideoWarmupSignature) {
        return;
      }
      if (_0x383909(viewport2)) {
        _0x49d06f = setTimer(_0x298651, _0x155661);
        _0x49d06f?.unref?.();
        return;
      }
      const visibleLegacySourceVideoNodeIds = collectVisibleLegacySourceVideoNodeIds({
        nodes: storeSnapshot.nodes,
        viewport: storeSnapshot.viewport,
        containerEl: _0x1613b5,
        isLegacySourceVideo: isLegacySourceVideo,
        buildProxyPromotionPatch: buildProxyPromotionPatch
      });
      _0x64da6e = canvasViewportVideoWarmupScopeSignature;
      set = new Set(visibleLegacySourceVideoNodeIds);
      _0x10210c();
      const set2 = new Set(storeSnapshot.selectedNodeIds || []);
      const _0x4028b7 = {};
      const _0xc768b0 = [];
      for (const _0xd746a5 of visibleLegacySourceVideoNodeIds) {
        const proxyPromotionPatch = buildProxyPromotionPatch(storeSnapshot.nodes?.[_0xd746a5]);
        if (proxyPromotionPatch) {
          if (!set2.has(_0xd746a5)) {
            _0x4028b7[_0xd746a5] = proxyPromotionPatch;
          }
          continue;
        }
        _0xc768b0.push(_0xd746a5);
      }
      const _0x4bc02f = Object.keys(_0x4028b7);
      if (_0x4bc02f.length > 0) {
        if (typeof _0x4e0969.updateNodesData === "function") {
          _0x4e0969.updateNodesData(_0x4028b7);
        } else {
          for (const _0x3ed3d0 of _0x4bc02f) {
            _0x4e0969.updateNodeData?.(_0x3ed3d0, _0x4028b7[_0x3ed3d0]);
          }
        }
      }
      const storeSnapshot2 = readStoreSnapshot(_0x4e0969);
      syncWarmup({
        canvas: {
          nodes: storeSnapshot2.nodes || {},
          viewport: storeSnapshot2.viewport,
          selectedNodeIds: storeSnapshot2.selectedNodeIds
        },
        containerEl: _0x1613b5
      });
      _0x36416d = sortProxyMigrationNodeIdsByPriority({
        nodeIds: _0xc768b0,
        nodes: storeSnapshot2.nodes,
        selectedNodeIds: storeSnapshot2.selectedNodeIds,
        viewport: storeSnapshot2.viewport,
        containerEl: _0x1613b5
      }).filter(_0x3c58ef => !map.has(_0x3c58ef));
      _0x441b36 = canvasViewportVideoWarmupScopeSignature;
      _0x1b5335 = viewport2;
      _0x120095(canvasViewportVideoWarmupScopeSignature, viewport2);
    };
    _0x49d06f = setTimer(_0x298651, _0x155661);
    _0x49d06f?.unref?.();
  };
  let _0x37e4d8 = () => {};
  if (typeof _0x4e0969.subscribeSelector === "function") {
    _0x37e4d8 = _0x4e0969.subscribeSelector(_0x19ddfc => ({
      viewport: _0x19ddfc.viewport,
      selectedNodeIds: _0x19ddfc.selectedNodeIds,
      _sourceVideoRev: _0x19ddfc._sourceVideoRev,
      _nodeGeometryRev: _0x19ddfc._nodeGeometryRev
    }), () => _0x2d7f86(readStoreSnapshot(_0x4e0969)), {
      isEqual: (_0x326a3a, _0x2600a0) => _0x326a3a?.viewport === _0x2600a0?.viewport && _0x326a3a?.selectedNodeIds === _0x2600a0?.selectedNodeIds && _0x326a3a?._sourceVideoRev === _0x2600a0?._sourceVideoRev && _0x326a3a?._nodeGeometryRev === _0x2600a0?._nodeGeometryRev
    });
  } else if (typeof _0x4e0969.subscribeRaw === "function") {
    _0x37e4d8 = _0x4e0969.subscribeRaw(_0x2d7f86);
  } else {
    _0x2d7f86(readStoreSnapshot(_0x4e0969));
  }
  const _0x486b40 = () => {
    if (_0x1658d4) {
      return;
    }
    _0x1658d4 = true;
    _0xba4368();
    _0x3f5a70();
    map.clear();
    map2.clear();
    _0x5359ad?.();
    _0x37e4d8?.();
    clearWarmup();
  };
  _0x486b40.setPresentationActive = _0x498f0d => {
    if (_0x1658d4 || _0x30171d === (_0x498f0d === true)) {
      return;
    }
    _0x30171d = _0x498f0d === true;
    _0xba4368();
    _0x3f5a70();
    _0x3f08f7 = "";
    if (_0x30171d) {
      _0x2d7f86(readStoreSnapshot(_0x4e0969));
    } else {
      clearWarmup();
    }
  };
  return _0x486b40;
}
