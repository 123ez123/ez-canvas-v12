const MAX_EVENT_QUEUE_SIZE = 160;
const MIN_VIEWPORT_WIDTH = 320;
const MIN_VIEWPORT_HEIGHT = 180;
const MAX_VIEWPORT_WIDTH = 1920;
const MAX_VIEWPORT_HEIGHT = 1200;
const SNAPSHOT_QUALITY = 72;
const SCREENCAST_QUALITY = 58;
const SCREENCAST_MAX_WIDTH = 1280;
const SCREENCAST_MAX_HEIGHT = 800;
const SCREENCAST_MIN_FRAME_INTERVAL_MS = 24;
const EVENT_WAIT_MIN_MS = 50;
const EVENT_WAIT_MAX_MS = 5000;
function clampNumber(_0x1fcfa7, _0x5e840a, _0x249c7e, _0x1c99b6) {
  const _0x539880 = Number(_0x1fcfa7);
  if (!Number.isFinite(_0x539880)) {
    return _0x1c99b6;
  }
  return Math.max(_0x5e840a, Math.min(_0x249c7e, Math.round(_0x539880)));
}
function normalizeNodeId(_0x1913a2) {
  return String(_0x1913a2 || "").trim();
}
function normalizeTabId(_0x30905c) {
  return String(_0x30905c || "").trim() || "default";
}
function normalizeHttpUrl(_0x342298) {
  try {
    const uRL = new URL(String(_0x342298 || "").trim());
    if (uRL.protocol !== "http:" && uRL.protocol !== "https:") {
      return "";
    }
    return uRL.href;
  } catch {
    return "";
  }
}
function toEntryKey(_0x48d769, _0x429027) {
  return normalizeNodeId(_0x48d769) + "\0" + normalizeTabId(_0x429027);
}
function normalizeViewport(_0x3a8f5e = {}) {
  const _0x13b187 = Math.max(0.05, Number(_0x3a8f5e?.zoomFactor) || 1);
  const _0x56e1bd = _0x3a8f5e?.bounds && typeof _0x3a8f5e.bounds === "object" ? _0x3a8f5e.bounds : {};
  const _0x376118 = clampNumber(_0x56e1bd.width, 1, MAX_VIEWPORT_WIDTH, 960);
  const _0x2b1ad7 = clampNumber(_0x56e1bd.height, 1, MAX_VIEWPORT_HEIGHT, 600);
  return {
    width: clampNumber(_0x376118 / _0x13b187, MIN_VIEWPORT_WIDTH, MAX_VIEWPORT_WIDTH, 960),
    height: clampNumber(_0x2b1ad7 / _0x13b187, MIN_VIEWPORT_HEIGHT, MAX_VIEWPORT_HEIGHT, 600),
    visualWidth: _0x376118,
    visualHeight: _0x2b1ad7,
    zoomFactor: _0x13b187
  };
}
function createReferenceSnapshotExpression() {
  return "(() => ({\n    pageUrl: String(location.href || \"\"),\n    pageTitle: String(document.title || \"\"),\n    selectedText: String(globalThis.getSelection?.()?.toString?.() || \"\").slice(0, 5000),\n  }))()";
}
function normalizeInputModifiers(_0x5e53c5 = {}) {
  return (_0x5e53c5.altKey ? 1 : 0) | (_0x5e53c5.ctrlKey ? 2 : 0) | (_0x5e53c5.metaKey ? 4 : 0) | (_0x5e53c5.shiftKey ? 8 : 0);
}
function normalizeMouseButton(_0x4690cd) {
  if (_0x4690cd === 0 || _0x4690cd === "left") {
    return "left";
  }
  if (_0x4690cd === 1 || _0x4690cd === "middle") {
    return "middle";
  }
  if (_0x4690cd === 2 || _0x4690cd === "right") {
    return "right";
  }
  if (_0x4690cd === 3 || _0x4690cd === "back") {
    return "back";
  }
  if (_0x4690cd === 4 || _0x4690cd === "forward") {
    return "forward";
  }
  return "none";
}
export function createChromeShellWebPreviewManager({
  client: _0x4aadaf,
  logEvent = null,
  now = () => Date.now(),
  setTimeoutFn = setTimeout,
  clearTimeoutFn = clearTimeout
} = {}) {
  if (!_0x4aadaf || typeof _0x4aadaf.send !== "function") {
    throw new TypeError("Chrome CDP client is required");
  }
  const map = new Map();
  const map2 = new Map();
  const _0x4d8583 = [];
  const set = new Set();
  let _0x5bba14 = 0;
  let _0x580755 = false;
  function _0x361633() {
    return _0x4d8583.splice(0, _0x4d8583.length);
  }
  function _0x145416() {
    if (_0x4d8583.length === 0 || set.size === 0) {
      return;
    }
    const value = set.values().next().value;
    set.delete(value);
    if (value.timer) {
      clearTimeoutFn(value.timer);
    }
    value.resolve(_0x361633());
  }
  function _0x3f3aea(_0x4fccbe, _0x198fdf = {}, _0x70ad4a = "") {
    const nodeId = normalizeNodeId(_0x4fccbe);
    const tabId = normalizeTabId(_0x70ad4a);
    if (_0x198fdf?.type === "snapshot") {
      for (let _0x7ad030 = _0x4d8583.length - 1; _0x7ad030 >= 0; _0x7ad030 -= 1) {
        const _0x53fdcf = _0x4d8583[_0x7ad030];
        if (_0x53fdcf?.type === "snapshot" && _0x53fdcf.nodeId === nodeId && _0x53fdcf.tabId === tabId) {
          _0x4d8583.splice(_0x7ad030, 1);
        }
      }
    }
    _0x4d8583.push({
      nodeId: nodeId,
      tabId: tabId,
      ..._0x198fdf,
      sequence: ++_0x5bba14,
      createdAt: now()
    });
    while (_0x4d8583.length > MAX_EVENT_QUEUE_SIZE) {
      _0x4d8583.shift();
    }
    _0x145416();
  }
  function _0x3e1e5c(_0x8d3de9, _0x3eb69b, _0xb0f8ef, _0x165919 = null) {
    logEvent?.({
      type: _0x8d3de9,
      level: "warn",
      source: "main",
      message: _0x3eb69b,
      error: _0xb0f8ef,
      context: _0x165919 ? {
        nodeId: _0x165919.nodeId,
        tabId: _0x165919.tabId,
        url: _0x165919.url || _0x165919.requestedUrl || ""
      } : {}
    });
  }
  async function _0x3a3afa() {
    return _0x4aadaf.send("Target.createTarget", {
      url: "about:blank",
      background: true,
      focus: false
    });
  }
  async function _0x2c6e08(_0x270e60, node) {
    if (!_0x270e60?.sessionId) {
      return false;
    }
    const _0x1a2eb1 = _0x270e60.viewportWidth !== node.width || _0x270e60.viewportHeight !== node.height;
    _0x270e60.visualWidth = node.visualWidth;
    _0x270e60.visualHeight = node.visualHeight;
    _0x270e60.zoomFactor = node.zoomFactor;
    if (!_0x1a2eb1) {
      return false;
    }
    _0x270e60.viewportWidth = node.width;
    _0x270e60.viewportHeight = node.height;
    await _0x4aadaf.send("Emulation.setDeviceMetricsOverride", {
      width: node.width,
      height: node.height,
      deviceScaleFactor: 1,
      mobile: false
    }, _0x270e60.sessionId);
    return true;
  }
  async function _0x1688df(_0x392d88) {
    if (!_0x392d88?.sessionId) {
      return {
        canGoBack: false,
        canGoForward: false
      };
    }
    try {
      const _0x448084 = await _0x4aadaf.send("Page.getNavigationHistory", {}, _0x392d88.sessionId);
      const _0x1d0367 = Array.isArray(_0x448084?.entries) ? _0x448084.entries : [];
      const _0x1e5250 = Math.max(0, Number(_0x448084?.currentIndex) || 0);
      return {
        canGoBack: _0x1e5250 > 0,
        canGoForward: _0x1e5250 < _0x1d0367.length - 1
      };
    } catch {
      return {
        canGoBack: false,
        canGoForward: false
      };
    }
  }
  async function _0x218241(_0x1907be) {
    const _0x31946a = await _0x1688df(_0x1907be);
    if (_0x1907be.disposing || map.get(_0x1907be.key) !== _0x1907be) {
      return _0x31946a;
    }
    _0x3f3aea(_0x1907be.nodeId, {
      type: "navigation-state",
      ..._0x31946a
    }, _0x1907be.tabId);
    return _0x31946a;
  }
  async function _0x5ccdf7(_0x136871) {
    if (_0x580755 || _0x136871?.disposing || !_0x136871?.sessionId || _0x136871.active !== true || _0x136871.screencastActive || _0x136871.capturePending) {
      if (_0x136871?.capturePending) {
        _0x136871.captureQueued = true;
      }
      return false;
    }
    _0x136871.capturePending = true;
    try {
      let _0x136f21;
      let _0x2c3698 = "image/webp";
      try {
        _0x136f21 = await _0x4aadaf.send("Page.captureScreenshot", {
          format: "webp",
          quality: SNAPSHOT_QUALITY,
          fromSurface: true,
          optimizeForSpeed: true
        }, _0x136871.sessionId);
      } catch {
        _0x2c3698 = "image/jpeg";
        _0x136f21 = await _0x4aadaf.send("Page.captureScreenshot", {
          format: "jpeg",
          quality: SNAPSHOT_QUALITY,
          fromSurface: true,
          optimizeForSpeed: true
        }, _0x136871.sessionId);
      }
      const _0x12fce8 = String(_0x136f21?.data || "").trim();
      if (!_0x12fce8 || _0x136871.disposing || _0x136871.screencastActive || map.get(_0x136871.key) !== _0x136871) {
        return false;
      }
      _0x3f3aea(_0x136871.nodeId, {
        type: "snapshot",
        surfaceMode: "remote-snapshot",
        dataUrl: "data:" + _0x2c3698 + ";base64," + _0x12fce8,
        freezeToken: "ready",
        width: _0x136871.visualWidth || _0x136871.viewportWidth || 0,
        height: _0x136871.visualHeight || _0x136871.viewportHeight || 0,
        zoomFactor: _0x136871.zoomFactor || 1
      }, _0x136871.tabId);
      return true;
    } catch (error_574edc) {
      _0x3e1e5c("chrome_web_preview.snapshot_failed", "Chrome browser node snapshot failed", error_574edc, _0x136871);
      return false;
    } finally {
      _0x136871.capturePending = false;
      if (_0x136871.captureQueued) {
        _0x136871.captureQueued = false;
        _0x5ccdf7(_0x136871);
      }
    }
  }
  function _0x3d1224(_0x14a296, _0x2a3b9b = 90) {
    if (!_0x14a296 || _0x14a296.disposing) {
      return;
    }
    if (_0x14a296.screencastActive) {
      return;
    }
    if (_0x14a296.inputCaptureTimer) {
      clearTimeoutFn(_0x14a296.inputCaptureTimer);
    }
    _0x14a296.inputCaptureTimer = setTimeoutFn(() => {
      _0x14a296.inputCaptureTimer = null;
      _0x5ccdf7(_0x14a296);
    }, Math.max(0, Number(_0x2a3b9b) || 0));
  }
  function _0x1e15df(_0x1bb825) {
    return Boolean(_0x1bb825 && !_0x1bb825.disposing && !_0x1bb825.screencastUnavailable && _0x1bb825.active === true && _0x1bb825.visible === true && _0x1bb825.selected === true);
  }
  function _0x320363(_0x71fbc0) {
    return {
      format: "jpeg",
      quality: SCREENCAST_QUALITY,
      maxWidth: Math.min(SCREENCAST_MAX_WIDTH, Math.max(1, _0x71fbc0.viewportWidth || 1)),
      maxHeight: Math.min(SCREENCAST_MAX_HEIGHT, Math.max(1, _0x71fbc0.viewportHeight || 1)),
      everyNthFrame: 1
    };
  }
  async function _0x4c5e34(_0x16dd7d, {
    restart = false
  } = {}) {
    if (!_0x16dd7d || _0x16dd7d.disposing || !_0x16dd7d.sessionId) {
      return false;
    }
    _0x16dd7d.screencastDesired = _0x1e15df(_0x16dd7d);
    if (restart && _0x16dd7d.screencastActive) {
      _0x16dd7d.screencastRestartRequested = true;
    }
    if (_0x16dd7d.screencastReconcilePromise) {
      return _0x16dd7d.screencastReconcilePromise;
    }
    _0x16dd7d.screencastReconcilePromise = (async () => {
      while (!_0x16dd7d.disposing) {
        const _0xe5554 = _0x1e15df(_0x16dd7d);
        const screencastActive = _0x16dd7d.screencastActive && (!_0xe5554 || _0x16dd7d.screencastRestartRequested);
        if (screencastActive) {
          _0x16dd7d.screencastRestartRequested = false;
          if (_0x16dd7d.screencastFrameTimer) {
            clearTimeoutFn(_0x16dd7d.screencastFrameTimer);
          }
          _0x16dd7d.screencastFrameTimer = null;
          _0x16dd7d.pendingScreencastFrame = null;
          try {
            await _0x4aadaf.send("Page.stopScreencast", {}, _0x16dd7d.sessionId);
          } catch (error_2be2d7) {
            _0x3e1e5c("chrome_web_preview.screencast_stop_failed", "Chrome browser node live stream stop failed", error_2be2d7, _0x16dd7d);
          }
          _0x16dd7d.screencastActive = false;
          continue;
        }
        if (_0xe5554 && !_0x16dd7d.screencastActive) {
          try {
            await _0x4aadaf.send("Target.activateTarget", {
              targetId: _0x16dd7d.targetId
            });
            await _0x4aadaf.send("Page.startScreencast", _0x320363(_0x16dd7d), _0x16dd7d.sessionId);
            _0x16dd7d.screencastActive = true;
            _0x16dd7d.lastScreencastEmitAt = 0;
          } catch (error_59d277) {
            _0x16dd7d.screencastUnavailable = true;
            _0x16dd7d.screencastDesired = false;
            _0x3e1e5c("chrome_web_preview.screencast_start_failed", "Chrome browser node live stream start failed; using snapshots", error_59d277, _0x16dd7d);
          }
          continue;
        }
        break;
      }
      return _0x16dd7d.screencastActive;
    })().finally(() => {
      _0x16dd7d.screencastReconcilePromise = null;
    });
    return _0x16dd7d.screencastReconcilePromise;
  }
  function _0x5afaca(_0x1eb0a1, _0x3df49b) {
    if (!_0x3df49b || !_0x1eb0a1?.screencastActive || !_0x1eb0a1.active || !_0x1eb0a1.visible || _0x1eb0a1.disposing) {
      return false;
    }
    _0x1eb0a1.lastScreencastEmitAt = now();
    _0x3f3aea(_0x1eb0a1.nodeId, {
      type: "snapshot",
      surfaceMode: "remote-snapshot",
      streaming: true,
      dataUrl: "data:image/jpeg;base64," + _0x3df49b,
      freezeToken: "live",
      width: _0x1eb0a1.visualWidth || _0x1eb0a1.viewportWidth || 0,
      height: _0x1eb0a1.visualHeight || _0x1eb0a1.viewportHeight || 0,
      zoomFactor: _0x1eb0a1.zoomFactor || 1
    }, _0x1eb0a1.tabId);
    return true;
  }
  function _0x19acfa(_0x4b9e97, _0x2f6285) {
    const _0x1eab8c = now() - _0x4b9e97.lastScreencastEmitAt;
    if (_0x4b9e97.lastScreencastEmitAt === 0 || _0x1eab8c >= SCREENCAST_MIN_FRAME_INTERVAL_MS) {
      if (_0x4b9e97.screencastFrameTimer) {
        clearTimeoutFn(_0x4b9e97.screencastFrameTimer);
      }
      _0x4b9e97.screencastFrameTimer = null;
      _0x4b9e97.pendingScreencastFrame = null;
      return _0x5afaca(_0x4b9e97, _0x2f6285);
    }
    _0x4b9e97.pendingScreencastFrame = _0x2f6285;
    if (_0x4b9e97.screencastFrameTimer) {
      return false;
    }
    _0x4b9e97.screencastFrameTimer = setTimeoutFn(() => {
      _0x4b9e97.screencastFrameTimer = null;
      const pendingScreencastFrame = _0x4b9e97.pendingScreencastFrame;
      _0x4b9e97.pendingScreencastFrame = null;
      _0x5afaca(_0x4b9e97, pendingScreencastFrame);
    }, Math.max(0, SCREENCAST_MIN_FRAME_INTERVAL_MS - _0x1eab8c));
    return false;
  }
  async function _0x289795(_0x43f70c, _0x32a4df) {
    if (!_0x43f70c?.sessionId || !_0x32a4df || _0x43f70c.url === _0x32a4df) {
      return false;
    }
    _0x43f70c.url = _0x32a4df;
    _0x43f70c.requestedUrl = _0x32a4df;
    _0x3f3aea(_0x43f70c.nodeId, {
      type: "loading",
      url: _0x32a4df,
      holdSnapshot: false
    }, _0x43f70c.tabId);
    const _0x121ca6 = await _0x4aadaf.send("Page.navigate", {
      url: _0x32a4df
    }, _0x43f70c.sessionId);
    if (_0x121ca6?.errorText) {
      _0x3f3aea(_0x43f70c.nodeId, {
        type: "failed",
        url: _0x32a4df,
        message: String(_0x121ca6.errorText)
      }, _0x43f70c.tabId);
      return false;
    }
    return true;
  }
  async function _0xa94d5a(_0x129a58, _0x9a240b) {
    const _0x1e02aa = await _0x3a3afa();
    _0x129a58.targetId = String(_0x1e02aa?.targetId || "");
    if (!_0x129a58.targetId) {
      throw new Error("Chrome did not create a browser target");
    }
    const _0x38c8ba = await _0x4aadaf.send("Target.attachToTarget", {
      targetId: _0x129a58.targetId,
      flatten: true
    });
    _0x129a58.sessionId = String(_0x38c8ba?.sessionId || "");
    if (!_0x129a58.sessionId) {
      throw new Error("Chrome did not attach to the browser target");
    }
    map2.set(_0x129a58.sessionId, _0x129a58);
    await _0x4aadaf.send("Page.enable", {}, _0x129a58.sessionId);
    await _0x4aadaf.send("Runtime.enable", {}, _0x129a58.sessionId);
    await _0x2c6e08(_0x129a58, normalizeViewport(_0x9a240b));
    _0x129a58.ready = true;
    if (_0x129a58.disposing) {
      return;
    }
    await _0x289795(_0x129a58, normalizeHttpUrl(_0x9a240b?.webUrl));
  }
  function _0x55ee8e(_0x57fec6) {
    const nodeId = normalizeNodeId(_0x57fec6?.nodeId);
    const tabId = normalizeTabId(_0x57fec6?.tabId);
    const _0x102c1c = {
      key: toEntryKey(nodeId, tabId),
      nodeId: nodeId,
      tabId: tabId,
      targetId: "",
      sessionId: "",
      requestedUrl: "",
      url: "",
      ready: false,
      disposing: false,
      active: _0x57fec6?.active === true,
      visible: _0x57fec6?.visible === true,
      selected: _0x57fec6?.selected === true,
      capturePending: false,
      captureQueued: false,
      inputCaptureTimer: null,
      screencastActive: false,
      screencastDesired: false,
      screencastUnavailable: false,
      screencastRestartRequested: false,
      screencastReconcilePromise: null,
      lastScreencastEmitAt: 0,
      screencastFrameTimer: null,
      pendingScreencastFrame: null,
      viewportWidth: 0,
      viewportHeight: 0,
      visualWidth: 0,
      visualHeight: 0,
      zoomFactor: 1,
      readyPromise: null
    };
    map.set(_0x102c1c.key, _0x102c1c);
    _0x102c1c.readyPromise = _0xa94d5a(_0x102c1c, _0x57fec6).catch(_0x516aa1 => {
      _0x3e1e5c("chrome_web_preview.create_failed", "Chrome browser node target creation failed", _0x516aa1, _0x102c1c);
      _0x3f3aea(_0x102c1c.nodeId, {
        type: "failed",
        message: String(_0x516aa1?.message || _0x516aa1 || "Browser target failed")
      }, _0x102c1c.tabId);
      throw _0x516aa1;
    });
    return _0x102c1c;
  }
  async function _0x1150b8(_0x2e2858) {
    const nodeId = normalizeNodeId(_0x2e2858?.nodeId);
    const tabId = normalizeTabId(_0x2e2858?.tabId);
    const _0x1756d4 = toEntryKey(nodeId, tabId);
    const httpUrl = normalizeHttpUrl(_0x2e2858?.webUrl);
    if (!nodeId || !httpUrl) {
      return null;
    }
    const _0x96a02 = map.get(_0x1756d4) || _0x55ee8e(_0x2e2858);
    const _0x3c1d99 = _0x96a02.active !== true && _0x2e2858?.active === true;
    const _0x559750 = _0x96a02.selected !== true && _0x2e2858?.selected === true;
    _0x96a02.active = _0x2e2858?.active === true;
    _0x96a02.visible = _0x2e2858?.visible === true;
    _0x96a02.selected = _0x2e2858?.selected === true;
    try {
      await _0x96a02.readyPromise;
      if (_0x96a02.disposing) {
        return null;
      }
      const _0x2549f5 = await _0x2c6e08(_0x96a02, normalizeViewport(_0x2e2858));
      const _0x1a6693 = await _0x289795(_0x96a02, httpUrl);
      await _0x4c5e34(_0x96a02, {
        restart: _0x2549f5
      });
      if (_0x96a02.active && !_0x96a02.screencastActive && !_0x1a6693 && (_0x3c1d99 || _0x559750 || _0x2549f5)) {
        _0x5ccdf7(_0x96a02);
      }
      return _0x96a02;
    } catch {
      return null;
    }
  }
  async function _0x271cda(_0x9e348d) {
    if (!_0x9e348d || _0x9e348d.disposing) {
      return false;
    }
    _0x9e348d.disposing = true;
    map.delete(_0x9e348d.key);
    if (_0x9e348d.inputCaptureTimer) {
      clearTimeoutFn(_0x9e348d.inputCaptureTimer);
    }
    _0x9e348d.inputCaptureTimer = null;
    if (_0x9e348d.screencastFrameTimer) {
      clearTimeoutFn(_0x9e348d.screencastFrameTimer);
    }
    _0x9e348d.screencastFrameTimer = null;
    _0x9e348d.pendingScreencastFrame = null;
    if (_0x9e348d.sessionId) {
      map2.delete(_0x9e348d.sessionId);
    }
    try {
      await _0x9e348d.readyPromise;
    } catch {}
    if (_0x9e348d.screencastActive && _0x9e348d.sessionId) {
      try {
        await _0x4aadaf.send("Page.stopScreencast", {}, _0x9e348d.sessionId);
      } catch {}
      _0x9e348d.screencastActive = false;
    }
    if (_0x9e348d.sessionId) {
      map2.delete(_0x9e348d.sessionId);
    }
    if (_0x9e348d.targetId) {
      try {
        await _0x4aadaf.send("Target.closeTarget", {
          targetId: _0x9e348d.targetId
        });
      } catch {}
    }
    return true;
  }
  async function _0x39fb14(_0x5db1e4 = {}) {
    const _0x539a3a = map2.get(String(_0x5db1e4?.sessionId || ""));
    if (!_0x539a3a || _0x539a3a.disposing) {
      return;
    }
    const params = _0x5db1e4?.params || {};
    if (_0x5db1e4.method === "Page.frameStartedLoading") {
      if (_0x539a3a.requestedUrl) {
        _0x3f3aea(_0x539a3a.nodeId, {
          type: "loading",
          url: _0x539a3a.requestedUrl,
          holdSnapshot: false
        }, _0x539a3a.tabId);
      }
      return;
    }
    if (_0x5db1e4.method === "Page.frameNavigated") {
      const frame = params?.frame || {};
      const httpUrl = normalizeHttpUrl(frame?.url);
      if (!frame?.parentId && httpUrl) {
        _0x539a3a.url = httpUrl;
        _0x539a3a.requestedUrl = httpUrl;
        _0x3f3aea(_0x539a3a.nodeId, {
          type: "navigated",
          url: httpUrl
        }, _0x539a3a.tabId);
      }
      return;
    }
    if (_0x5db1e4.method === "Page.loadEventFired") {
      _0x3f3aea(_0x539a3a.nodeId, {
        type: "loaded"
      }, _0x539a3a.tabId);
      await Promise.all([_0x218241(_0x539a3a), _0x539a3a.screencastActive ? Promise.resolve(true) : _0x5ccdf7(_0x539a3a)]);
      return;
    }
    if (_0x5db1e4.method === "Page.screencastFrame") {
      const _0x195baf = Number(params?.sessionId);
      if (Number.isFinite(_0x195baf)) {
        _0x4aadaf.send("Page.screencastFrameAck", {
          sessionId: _0x195baf
        }, _0x539a3a.sessionId).catch(() => {});
      }
      _0x19acfa(_0x539a3a, String(params?.data || "").trim());
      return;
    }
    if (_0x5db1e4.method === "Inspector.targetCrashed") {
      _0x3f3aea(_0x539a3a.nodeId, {
        type: "failed",
        message: "浏览器页面进程已退出"
      }, _0x539a3a.tabId);
    }
  }
  const _0x3b437d = typeof _0x4aadaf.onEvent === "function" ? _0x4aadaf.onEvent(_0x174379 => {
    _0x39fb14(_0x174379);
  }) : () => {};
  async function _0x50e238(_0x3ce3b6 = {}) {
    const nodeId = normalizeNodeId(_0x3ce3b6?.nodeId);
    const tabId = normalizeTabId(_0x3ce3b6?.tabId);
    const _0x319631 = String(_0x3ce3b6?.action || "").trim();
    if (!nodeId) {
      return {
        ok: false,
        error: "missing-node"
      };
    }
    const _0x4626af = map.get(toEntryKey(nodeId, tabId));
    if (!_0x4626af) {
      return {
        ok: false,
        error: "missing-view"
      };
    }
    try {
      await _0x4626af.readyPromise;
      if (!_0x4626af.sessionId || _0x4626af.disposing) {
        return {
          ok: false,
          error: "missing-view"
        };
      }
      if (_0x319631 === "reload") {
        _0x3f3aea(nodeId, {
          type: "loading",
          url: _0x4626af.url,
          holdSnapshot: false
        }, tabId);
        await _0x4aadaf.send("Page.reload", {
          ignoreCache: true
        }, _0x4626af.sessionId);
      } else if (_0x319631 === "back" || _0x319631 === "forward") {
        const _0x4ac6f0 = await _0x4aadaf.send("Page.getNavigationHistory", {}, _0x4626af.sessionId);
        const _0x573b9f = Array.isArray(_0x4ac6f0?.entries) ? _0x4ac6f0.entries : [];
        const _0x2eda90 = Math.max(0, Number(_0x4ac6f0?.currentIndex) || 0);
        const _0x42750f = _0x319631 === "back" ? _0x2eda90 - 1 : _0x2eda90 + 1;
        const _0x18b8ad = _0x573b9f[_0x42750f];
        if (_0x18b8ad?.id == null) {
          const _0x5079bb = await _0x1688df(_0x4626af);
          _0x3f3aea(nodeId, {
            type: "blocked",
            message: _0x319631 === "back" ? "没有上一页" : "没有下一页"
          }, tabId);
          return {
            ok: false,
            error: "no-history",
            ..._0x5079bb
          };
        }
        await _0x4aadaf.send("Page.navigateToHistoryEntry", {
          entryId: _0x18b8ad.id
        }, _0x4626af.sessionId);
      } else if (_0x319631 === "dispatch-input") {
        const event_5c9d29 = _0x3ce3b6?.input && typeof _0x3ce3b6.input === "object" ? _0x3ce3b6.input : {};
        const inputModifiers = normalizeInputModifiers(event_5c9d29);
        if (event_5c9d29.kind === "mouse") {
          const _0x43b6d3 = String(event_5c9d29.type || "");
          if (!["mousePressed", "mouseReleased", "mouseMoved", "mouseWheel"].includes(_0x43b6d3)) {
            return {
              ok: false,
              error: "unsupported-input"
            };
          }
          const _0x13c3cc = Math.max(0, Math.min(1, Number(event_5c9d29.xRatio) || 0));
          const _0xcd7fc8 = Math.max(0, Math.min(1, Number(event_5c9d29.yRatio) || 0));
          await _0x4aadaf.send("Input.dispatchMouseEvent", {
            type: _0x43b6d3,
            x: _0x13c3cc * Math.max(1, _0x4626af.viewportWidth || 1),
            y: _0xcd7fc8 * Math.max(1, _0x4626af.viewportHeight || 1),
            modifiers: inputModifiers,
            button: normalizeMouseButton(event_5c9d29.button),
            buttons: Math.max(0, Number(event_5c9d29.buttons) || 0),
            clickCount: Math.max(0, Number(event_5c9d29.clickCount) || 0),
            ...(_0x43b6d3 === "mouseWheel" ? {
              deltaX: Number(event_5c9d29.deltaX) || 0,
              deltaY: Number(event_5c9d29.deltaY) || 0
            } : {})
          }, _0x4626af.sessionId);
          if (_0x43b6d3 !== "mousePressed") {
            _0x3d1224(_0x4626af);
          }
        } else if (event_5c9d29.kind === "key") {
          const _0x32a726 = event_5c9d29.type === "keyUp" ? "keyUp" : "keyDown";
          await _0x4aadaf.send("Input.dispatchKeyEvent", {
            type: _0x32a726,
            modifiers: inputModifiers,
            key: String(event_5c9d29.key || ""),
            code: String(event_5c9d29.code || ""),
            text: _0x32a726 === "keyDown" ? String(event_5c9d29.text || "") : "",
            unmodifiedText: _0x32a726 === "keyDown" ? String(event_5c9d29.text || "") : "",
            windowsVirtualKeyCode: Math.max(0, Number(event_5c9d29.keyCode) || 0),
            nativeVirtualKeyCode: Math.max(0, Number(event_5c9d29.keyCode) || 0),
            autoRepeat: event_5c9d29.repeat === true
          }, _0x4626af.sessionId);
          if (_0x32a726 === "keyUp") {
            _0x3d1224(_0x4626af);
          }
        } else if (event_5c9d29.kind === "text") {
          await _0x4aadaf.send("Input.insertText", {
            text: String(event_5c9d29.text || "")
          }, _0x4626af.sessionId);
          _0x3d1224(_0x4626af);
        } else {
          return {
            ok: false,
            error: "unsupported-input"
          };
        }
        return {
          ok: true,
          action: _0x319631,
          tabId: tabId
        };
      } else if (_0x319631 === "capture-reference") {
        const [_0x3ec9ae, _0x164641, _0x3bf301] = await Promise.all([_0x4aadaf.send("Runtime.evaluate", {
          expression: createReferenceSnapshotExpression(),
          returnByValue: true,
          awaitPromise: true
        }, _0x4626af.sessionId), _0x4aadaf.send("Page.captureScreenshot", {
          format: "webp",
          quality: SNAPSHOT_QUALITY,
          fromSurface: true,
          optimizeForSpeed: true
        }, _0x4626af.sessionId), _0x1688df(_0x4626af)]);
        const value = _0x3ec9ae?.result?.value || {};
        return {
          ok: true,
          action: _0x319631,
          tabId: tabId,
          pageUrl: String(value?.pageUrl || _0x4626af.url || _0x4626af.requestedUrl || ""),
          pageTitle: String(value?.pageTitle || ""),
          selectedText: String(value?.selectedText || "").slice(0, 5000),
          screenshotDataUrl: _0x164641?.data ? "data:image/webp;base64," + _0x164641.data : "",
          capturedAt: new Date(now()).toISOString(),
          ..._0x3bf301
        };
      } else {
        return {
          ok: false,
          error: "unsupported-action"
        };
      }
      return {
        ok: true,
        action: _0x319631,
        tabId: tabId,
        ...(await _0x218241(_0x4626af))
      };
    } catch (error_30baa4) {
      _0x3e1e5c("chrome_web_preview.control_failed", "Chrome browser node control failed", error_30baa4, _0x4626af);
      return {
        ok: false,
        error: String(error_30baa4?.message || error_30baa4 || "control-failed")
      };
    }
  }
  return {
    async syncViews(_0x34e8c0 = {}) {
      if (_0x580755) {
        return {
          ok: false,
          error: "disposed"
        };
      }
      const _0x445bb6 = Array.isArray(_0x34e8c0?.views) ? _0x34e8c0.views : [];
      const set2 = new Set();
      const _0x369a19 = [];
      for (const _0xdcc737 of _0x445bb6) {
        const nodeId = normalizeNodeId(_0xdcc737?.nodeId);
        const tabId = normalizeTabId(_0xdcc737?.tabId);
        const httpUrl = normalizeHttpUrl(_0xdcc737?.webUrl);
        if (!nodeId || !httpUrl) {
          continue;
        }
        set2.add(toEntryKey(nodeId, tabId));
        _0x369a19.push(_0x1150b8(_0xdcc737));
      }
      await Promise.all(_0x369a19);
      await Promise.all([...map.values()].filter(_0x54e3c8 => !set2.has(_0x54e3c8.key)).map(_0x6975b4 => _0x271cda(_0x6975b4)));
      return {
        ok: true,
        count: map.size,
        visibleCount: [...map.values()].filter(_0x3b4db1 => _0x3b4db1.visible).length
      };
    },
    async disposeViews(_0x24ffe3 = {}) {
      const set2 = new Set(Array.isArray(_0x24ffe3?.nodeIds) ? _0x24ffe3.nodeIds.map(normalizeNodeId).filter(Boolean) : []);
      const set3 = new Set(Array.isArray(_0x24ffe3?.tabIds) ? _0x24ffe3.tabIds.map(normalizeTabId).filter(Boolean) : []);
      const _0x30f100 = [...map.values()].filter(_0x19ab86 => {
        if (set2.size > 0 && !set2.has(_0x19ab86.nodeId)) {
          return false;
        }
        if (set3.size > 0 && !set3.has(_0x19ab86.tabId)) {
          return false;
        }
        return set2.size > 0 || set3.size > 0 || _0x24ffe3?.all === true;
      });
      const _0x55f592 = await Promise.all(_0x30f100.map(_0x271cda));
      return {
        ok: true,
        disposed: _0x55f592.filter(Boolean).length
      };
    },
    controlView: _0x50e238,
    consumeEvents() {
      return _0x361633();
    },
    waitForEvents(_0x27bf82 = {}) {
      if (_0x580755) {
        return Promise.resolve([]);
      }
      if (_0x4d8583.length > 0) {
        return Promise.resolve(_0x361633());
      }
      const _0x5c66a6 = clampNumber(_0x27bf82?.waitMs, EVENT_WAIT_MIN_MS, EVENT_WAIT_MAX_MS, 1000);
      return new Promise(_0x4004f7 => {
        const _0x100a83 = {
          resolve: _0x4004f7,
          timer: null
        };
        _0x100a83.timer = setTimeoutFn(() => {
          set.delete(_0x100a83);
          _0x4004f7([]);
        }, _0x5c66a6);
        set.add(_0x100a83);
      });
    },
    async dispose() {
      if (_0x580755) {
        return;
      }
      _0x580755 = true;
      _0x3b437d?.();
      await Promise.all([...map.values()].map(_0x271cda));
      map2.clear();
      _0x4d8583.length = 0;
      for (const _0x58ca74 of set) {
        if (_0x58ca74.timer) {
          clearTimeoutFn(_0x58ca74.timer);
        }
        _0x58ca74.resolve([]);
      }
      set.clear();
      _0x4aadaf.close?.();
    },
    _getEntry(_0x20cf0b, _0x2e484d) {
      return map.get(toEntryKey(_0x20cf0b, _0x2e484d)) || null;
    }
  };
}
export const __chromeShellWebPreviewManagerForTest = {
  normalizeHttpUrl: normalizeHttpUrl,
  normalizeInputModifiers: normalizeInputModifiers,
  normalizeMouseButton: normalizeMouseButton,
  normalizeViewport: normalizeViewport,
  toEntryKey: toEntryKey
};
