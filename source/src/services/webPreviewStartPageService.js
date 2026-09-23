import { normalizeWebPreviewUrl } from "../modules/webPreviewUrl.js";
export const WEB_PREVIEW_START_PAGE_STORAGE_KEY = "ai_canvas_web_preview_start_page_v1";
export const WEB_PREVIEW_START_PAGE_SCHEMA_VERSION = 1;
export const WEB_PREVIEW_START_PAGE_MAX_HISTORY = 50;
export const WEB_PREVIEW_START_PAGE_MAX_TILES = 8;
function getStorage(_0x35a79a) {
  if (_0x35a79a) {
    return _0x35a79a;
  }
  return globalThis.localStorage || globalThis.window?.localStorage || null;
}
function nowMs(_0x2d6af5 = Date.now()) {
  const _0x1e0e28 = Number(_0x2d6af5);
  if (Number.isFinite(_0x1e0e28) && _0x1e0e28 > 0) {
    return _0x1e0e28;
  } else {
    return Date.now();
  }
}
function readRawState(_0x1f0f08) {
  try {
    const _0x386712 = getStorage(_0x1f0f08)?.getItem?.(WEB_PREVIEW_START_PAGE_STORAGE_KEY);
    if (_0x386712) {
      return JSON.parse(_0x386712);
    } else {
      return null;
    }
  } catch {
    return null;
  }
}
function writeRawState(_0x4ab8a8, _0x43acc1) {
  try {
    getStorage(_0x43acc1)?.setItem?.(WEB_PREVIEW_START_PAGE_STORAGE_KEY, JSON.stringify(_0x4ab8a8));
    return true;
  } catch {
    return false;
  }
}
function createEmptyState() {
  return {
    schemaVersion: WEB_PREVIEW_START_PAGE_SCHEMA_VERSION,
    shortcuts: [],
    history: [],
    hiddenHistoryUrls: []
  };
}
function normalizeTitle(_0x456184, _0x2a0558 = "") {
  const _0x33fd8e = String(_0x456184 || "").replace(/\s+/g, " ").trim();
  return (_0x33fd8e || _0x2a0558 || "").slice(0, 80);
}
function getHostLabel(_0x211b12) {
  try {
    const url_5d9c5f = new URL(_0x211b12).hostname.replace(/^www\./i, "");
    return url_5d9c5f || _0x211b12;
  } catch {
    return _0x211b12;
  }
}
export function getWebPreviewDisplayTitle({
  title: _0x4a9f69,
  url: _0x5d73ab
} = {}) {
  const webPreviewUrl = normalizeWebPreviewUrl(_0x5d73ab);
  const _0x179bf5 = webPreviewUrl ? getHostLabel(webPreviewUrl) : "";
  return normalizeTitle(_0x4a9f69, _0x179bf5);
}
export function getWebPreviewTileIconLabel({
  title: _0x5a5f1c,
  url: _0x3b4329
} = {}) {
  const webPreviewDisplayTitle = getWebPreviewDisplayTitle({
    title: _0x5a5f1c,
    url: _0x3b4329
  });
  const _0x4674c8 = [...webPreviewDisplayTitle].find(_0x16a00e => /[\p{L}\p{N}]/u.test(_0x16a00e));
  return (_0x4674c8 || "+").toUpperCase();
}
function normalizeHiddenUrls(_0x54fced) {
  const _0x2ac223 = Array.isArray(_0x54fced) ? _0x54fced : [];
  const set = new Set();
  const _0x169129 = [];
  for (const _0x1e91fd of _0x2ac223) {
    const webPreviewUrl = normalizeWebPreviewUrl(_0x1e91fd);
    if (!webPreviewUrl || set.has(webPreviewUrl)) {
      continue;
    }
    set.add(webPreviewUrl);
    _0x169129.push(webPreviewUrl);
  }
  return _0x169129;
}
function normalizeShortcut(_0x3eaceb, _0x193401) {
  const webPreviewUrl = normalizeWebPreviewUrl(_0x3eaceb?.url);
  if (!webPreviewUrl) {
    return null;
  }
  const _0x383479 = nowMs(_0x3eaceb?.createdAt || _0x3eaceb?.updatedAt || _0x3eaceb?.lastOpenedAt);
  return {
    id: normalizeTitle(_0x3eaceb?.id, "shortcut-" + _0x383479 + "-" + _0x193401).slice(0, 120),
    title: getWebPreviewDisplayTitle({
      title: _0x3eaceb?.title,
      url: webPreviewUrl
    }),
    url: webPreviewUrl,
    pinned: _0x3eaceb?.pinned !== false,
    createdAt: _0x383479,
    updatedAt: nowMs(_0x3eaceb?.updatedAt || _0x383479),
    lastOpenedAt: Number(_0x3eaceb?.lastOpenedAt || 0) || 0,
    order: Number.isFinite(Number(_0x3eaceb?.order)) ? Number(_0x3eaceb.order) : _0x193401
  };
}
function normalizeHistoryItem(_0x3387aa) {
  const webPreviewUrl = normalizeWebPreviewUrl(_0x3387aa?.url);
  if (!webPreviewUrl) {
    return null;
  }
  return {
    url: webPreviewUrl,
    title: getWebPreviewDisplayTitle({
      title: _0x3387aa?.title,
      url: webPreviewUrl
    }),
    lastVisitedAt: nowMs(_0x3387aa?.lastVisitedAt),
    visitCount: Math.max(1, Number.parseInt(_0x3387aa?.visitCount, 10) || 1)
  };
}
function normalizeState(_0xf225dd) {
  const _0x53ccb4 = _0xf225dd && typeof _0xf225dd === "object" ? _0xf225dd : createEmptyState();
  const map = new Map();
  const _0x333e16 = [];
  for (const [_0x3e75c5, _0x461895] of (Array.isArray(_0x53ccb4.shortcuts) ? _0x53ccb4.shortcuts : []).entries()) {
    const shortcut = normalizeShortcut(_0x461895, _0x3e75c5);
    if (!shortcut) {
      continue;
    }
    const _0x2cfb4e = map.get(shortcut.url);
    if (_0x2cfb4e) {
      _0x2cfb4e.title = shortcut.title || _0x2cfb4e.title;
      _0x2cfb4e.pinned = _0x2cfb4e.pinned || shortcut.pinned;
      _0x2cfb4e.updatedAt = Math.max(_0x2cfb4e.updatedAt, shortcut.updatedAt);
      _0x2cfb4e.lastOpenedAt = Math.max(_0x2cfb4e.lastOpenedAt, shortcut.lastOpenedAt);
      _0x2cfb4e.order = Math.min(_0x2cfb4e.order, shortcut.order);
      continue;
    }
    map.set(shortcut.url, shortcut);
    _0x333e16.push(shortcut);
  }
  const map2 = new Map();
  for (const _0x58571b of Array.isArray(_0x53ccb4.history) ? _0x53ccb4.history : []) {
    const historyItem = normalizeHistoryItem(_0x58571b);
    if (!historyItem) {
      continue;
    }
    const _0x207ef8 = map2.get(historyItem.url);
    if (_0x207ef8) {
      _0x207ef8.title = historyItem.title || _0x207ef8.title;
      _0x207ef8.lastVisitedAt = Math.max(_0x207ef8.lastVisitedAt, historyItem.lastVisitedAt);
      _0x207ef8.visitCount += historyItem.visitCount;
    } else {
      map2.set(historyItem.url, historyItem);
    }
  }
  const _0x15f0f7 = [...map2.values()].sort((_0x229df2, _0x4b2aae) => _0x4b2aae.lastVisitedAt - _0x229df2.lastVisitedAt).slice(0, WEB_PREVIEW_START_PAGE_MAX_HISTORY);
  return {
    schemaVersion: WEB_PREVIEW_START_PAGE_SCHEMA_VERSION,
    shortcuts: _0x333e16,
    history: _0x15f0f7,
    hiddenHistoryUrls: normalizeHiddenUrls(_0x53ccb4.hiddenHistoryUrls)
  };
}
function readState(_0xf4c40e) {
  return normalizeState(readRawState(_0xf4c40e));
}
function persistState(_0x11625e, _0x8a6282) {
  const state = normalizeState(_0x11625e);
  writeRawState(state, _0x8a6282);
  return state;
}
function getNextOrder(_0x365409) {
  return _0x365409.reduce((_0x266187, _0x31eb1c) => Math.max(_0x266187, _0x31eb1c.order || 0), 0) + 1;
}
function createShortcutId(_0x13db20, _0x30d930) {
  const _0x669343 = getHostLabel(_0x13db20).replace(/[^a-zA-Z0-9_-]/g, "-").slice(0, 40);
  return "web-" + (_0x669343 || "site") + "-" + _0x30d930;
}
function removeHiddenUrl(_0xac9a15, _0x2919e2) {
  _0xac9a15.hiddenHistoryUrls = _0xac9a15.hiddenHistoryUrls.filter(_0x2ad2e9 => _0x2ad2e9 !== _0x2919e2);
}
function addHiddenUrl(_0x310ae9, _0x3842b5) {
  if (!_0x310ae9.hiddenHistoryUrls.includes(_0x3842b5)) {
    _0x310ae9.hiddenHistoryUrls.push(_0x3842b5);
  }
}
export function getWebPreviewStartPageState({
  storage: _0x1d0418
} = {}) {
  return readState(_0x1d0418);
}
export function getWebPreviewStartPageTiles({
  storage: _0x3f7fb2,
  limit = WEB_PREVIEW_START_PAGE_MAX_TILES
} = {}) {
  const state = readState(_0x3f7fb2);
  const _0x4a60e9 = Math.max(0, Number.parseInt(limit, 10) || WEB_PREVIEW_START_PAGE_MAX_TILES);
  const _0x130624 = state.shortcuts.filter(_0x828d74 => _0x828d74.pinned === true).sort((_0x554880, _0x29d88e) => (_0x554880.order || 0) - (_0x29d88e.order || 0) || _0x554880.createdAt - _0x29d88e.createdAt);
  const set = new Set(_0x130624.map(_0x3b144b => _0x3b144b.url));
  const set2 = new Set(state.hiddenHistoryUrls);
  const _0x22c8c1 = _0x130624.map(_0x499eea => ({
    kind: "shortcut",
    id: _0x499eea.id,
    title: _0x499eea.title,
    url: _0x499eea.url,
    pinned: true,
    iconLabel: getWebPreviewTileIconLabel(_0x499eea)
  }));
  const _0x317817 = state.history.filter(_0x361176 => !set.has(_0x361176.url) && !set2.has(_0x361176.url)).map(_0x3811de => ({
    kind: "history",
    title: _0x3811de.title,
    url: _0x3811de.url,
    pinned: false,
    iconLabel: getWebPreviewTileIconLabel(_0x3811de)
  }));
  return [..._0x22c8c1, ..._0x317817].slice(0, _0x4a60e9);
}
export function recordWebPreviewVisit({
  url: _0x16f51b,
  title: _0x11b329,
  now: _0x141ee0,
  storage: _0x992c4
} = {}) {
  const webPreviewUrl = normalizeWebPreviewUrl(_0x16f51b);
  if (!webPreviewUrl) {
    return {
      ok: false,
      error: "invalid-url",
      state: readState(_0x992c4)
    };
  }
  const state = readState(_0x992c4);
  const _0x14032b = nowMs(_0x141ee0);
  const webPreviewDisplayTitle = getWebPreviewDisplayTitle({
    title: _0x11b329,
    url: webPreviewUrl
  });
  const _0x274e8d = state.history.find(_0x8247d3 => _0x8247d3.url === webPreviewUrl);
  if (_0x274e8d) {
    _0x274e8d.title = webPreviewDisplayTitle || _0x274e8d.title;
    _0x274e8d.lastVisitedAt = _0x14032b;
    _0x274e8d.visitCount += 1;
  } else {
    state.history.push({
      url: webPreviewUrl,
      title: webPreviewDisplayTitle,
      lastVisitedAt: _0x14032b,
      visitCount: 1
    });
  }
  for (const _0x17a543 of state.shortcuts) {
    if (_0x17a543.url === webPreviewUrl) {
      _0x17a543.lastOpenedAt = _0x14032b;
      _0x17a543.updatedAt = Math.max(_0x17a543.updatedAt, _0x14032b);
      if (!_0x17a543.title && webPreviewDisplayTitle) {
        _0x17a543.title = webPreviewDisplayTitle;
      }
    }
  }
  removeHiddenUrl(state, webPreviewUrl);
  state.history.sort((_0x3912ef, _0x860a6a) => _0x860a6a.lastVisitedAt - _0x3912ef.lastVisitedAt);
  state.history = state.history.slice(0, WEB_PREVIEW_START_PAGE_MAX_HISTORY);
  return {
    ok: true,
    state: persistState(state, _0x992c4),
    url: webPreviewUrl
  };
}
export function addWebPreviewShortcut({
  title: _0x4a10da,
  url: _0x527cb2,
  now: _0x3d19c7,
  storage: _0x3e7679,
  id: _0x302966
} = {}) {
  const webPreviewUrl = normalizeWebPreviewUrl(_0x527cb2);
  if (!webPreviewUrl) {
    return {
      ok: false,
      error: "invalid-url",
      state: readState(_0x3e7679)
    };
  }
  const state = readState(_0x3e7679);
  const _0x52ff5a = nowMs(_0x3d19c7);
  const webPreviewDisplayTitle = getWebPreviewDisplayTitle({
    title: _0x4a10da,
    url: webPreviewUrl
  });
  let _0x3df9e4 = state.shortcuts.find(_0xc484c8 => _0xc484c8.url === webPreviewUrl);
  if (_0x3df9e4) {
    _0x3df9e4.title = webPreviewDisplayTitle;
    _0x3df9e4.pinned = true;
    _0x3df9e4.updatedAt = _0x52ff5a;
    _0x3df9e4.order = Number.isFinite(Number(_0x3df9e4.order)) ? _0x3df9e4.order : getNextOrder(state.shortcuts);
  } else {
    _0x3df9e4 = {
      id: normalizeTitle(_0x302966, createShortcutId(webPreviewUrl, _0x52ff5a)).slice(0, 120),
      title: webPreviewDisplayTitle,
      url: webPreviewUrl,
      pinned: true,
      createdAt: _0x52ff5a,
      updatedAt: _0x52ff5a,
      lastOpenedAt: 0,
      order: getNextOrder(state.shortcuts)
    };
    state.shortcuts.push(_0x3df9e4);
  }
  removeHiddenUrl(state, webPreviewUrl);
  return {
    ok: true,
    shortcut: _0x3df9e4,
    state: persistState(state, _0x3e7679)
  };
}
export function renameWebPreviewShortcut({
  id: _0x4c7402,
  title: _0x4d9f30,
  now: _0x54dc10,
  storage: _0x2e3edb
} = {}) {
  const state = readState(_0x2e3edb);
  const _0x3ea185 = state.shortcuts.find(_0x5e95ac => _0x5e95ac.id === String(_0x4c7402 || ""));
  if (!_0x3ea185) {
    return {
      ok: false,
      error: "missing-shortcut",
      state: state
    };
  }
  _0x3ea185.title = getWebPreviewDisplayTitle({
    title: _0x4d9f30,
    url: _0x3ea185.url
  });
  _0x3ea185.updatedAt = nowMs(_0x54dc10);
  return {
    ok: true,
    shortcut: _0x3ea185,
    state: persistState(state, _0x2e3edb)
  };
}
export function deleteWebPreviewShortcut({
  id: _0x18cdcd,
  url: _0x7c18ae,
  storage: _0x1599f4
} = {}) {
  const state = readState(_0x1599f4);
  const webPreviewUrl = normalizeWebPreviewUrl(_0x7c18ae);
  const index = state.shortcuts.findIndex(_0x4fd4ef => _0x4fd4ef.id === String(_0x18cdcd || "") || webPreviewUrl && _0x4fd4ef.url === webPreviewUrl);
  if (index < 0) {
    return {
      ok: false,
      error: "missing-shortcut",
      state: state
    };
  }
  const [_0x43cac1] = state.shortcuts.splice(index, 1);
  addHiddenUrl(state, _0x43cac1.url);
  return {
    ok: true,
    shortcut: _0x43cac1,
    state: persistState(state, _0x1599f4)
  };
}
export function unpinWebPreviewShortcut({
  id: _0x3f5468,
  storage: _0x2889a5,
  now: _0x52e83a
} = {}) {
  const state = readState(_0x2889a5);
  const _0x5b8d68 = state.shortcuts.find(_0x5c64cd => _0x5c64cd.id === String(_0x3f5468 || ""));
  if (!_0x5b8d68) {
    return {
      ok: false,
      error: "missing-shortcut",
      state: state
    };
  }
  _0x5b8d68.pinned = false;
  _0x5b8d68.updatedAt = nowMs(_0x52e83a);
  return {
    ok: true,
    shortcut: _0x5b8d68,
    state: persistState(state, _0x2889a5)
  };
}
export function pinWebPreviewUrl({
  url: _0x2f8aff,
  title: _0x1c2942,
  now: _0x53e099,
  storage: _0x2a3def
} = {}) {
  return addWebPreviewShortcut({
    url: _0x2f8aff,
    title: _0x1c2942,
    now: _0x53e099,
    storage: _0x2a3def
  });
}
export function deleteWebPreviewHistoryUrl({
  url: _0x46fe61,
  storage: _0x373853
} = {}) {
  const webPreviewUrl = normalizeWebPreviewUrl(_0x46fe61);
  const state = readState(_0x373853);
  if (!webPreviewUrl) {
    return {
      ok: false,
      error: "invalid-url",
      state: state
    };
  }
  state.history = state.history.filter(_0x5509f9 => _0x5509f9.url !== webPreviewUrl);
  addHiddenUrl(state, webPreviewUrl);
  return {
    ok: true,
    state: persistState(state, _0x373853),
    url: webPreviewUrl
  };
}
