import { normalizeWebPreviewFaviconUrl, normalizeWebPreviewUrl } from "./webPreviewUrl.js";
import { t } from "../i18n/index.js";
export const WEB_PREVIEW_MAX_TABS = 8;
export const WEB_PREVIEW_DEFAULT_TAB_TITLE = "新标签页";
let nextGeneratedTabId = 0;
function nowMs(_0x2fb49b = Date.now()) {
  const _0x2b6ee4 = Number(_0x2fb49b);
  if (Number.isFinite(_0x2b6ee4) && _0x2b6ee4 > 0) {
    return _0x2b6ee4;
  } else {
    return Date.now();
  }
}
function normalizeTabId(_0x3fad92) {
  return String(_0x3fad92 || "").trim().slice(0, 120);
}
export function getWebPreviewDefaultTabTitle() {
  return t("webPreview.tabs.defaultTitle");
}
function normalizeTitle(_0x199da8, _0x3df563 = getWebPreviewDefaultTabTitle()) {
  const _0xa49fd4 = String(_0x199da8 || "").replace(/\s+/g, " ").trim();
  return (_0xa49fd4 || _0x3df563 || getWebPreviewDefaultTabTitle()).slice(0, 80);
}
function getHostLabel(_0x2e5b9b) {
  try {
    const url_15f159 = new URL(_0x2e5b9b).hostname.replace(/^www\./i, "");
    return url_15f159 || _0x2e5b9b;
  } catch {
    return _0x2e5b9b;
  }
}
function getOrigin(_0x256066) {
  try {
    return new URL(_0x256066).origin;
  } catch {
    return "";
  }
}
function withOptionalFavicon(_0x5e79e0, _0x15833a) {
  const _0x1d5896 = {
    ..._0x5e79e0
  };
  const webPreviewFaviconUrl = normalizeWebPreviewFaviconUrl(_0x15833a);
  if (webPreviewFaviconUrl) {
    _0x1d5896.faviconUrl = webPreviewFaviconUrl;
  } else {
    delete _0x1d5896.faviconUrl;
  }
  return _0x1d5896;
}
function withPendingPopup(_0x22580f, _0x4a604d) {
  if (_0x4a604d === true) {
    return {
      ..._0x22580f,
      pendingPopup: true
    };
  }
  const _0x2a8a09 = {
    ..._0x22580f
  };
  delete _0x2a8a09.pendingPopup;
  return _0x2a8a09;
}
export function getWebPreviewTabDisplayTitle(_0x31f8db = {}) {
  if (!_0x31f8db?.url) {
    return normalizeTitle(_0x31f8db?.title, getWebPreviewDefaultTabTitle());
  }
  return normalizeTitle(_0x31f8db?.title, getHostLabel(_0x31f8db.url));
}
function createTabId(_0x1b8a41 = new Set(), _0x2b5b03 = Date.now()) {
  const _0x457863 = Math.max(1, Math.floor(Number(_0x2b5b03) || Date.now()));
  let _0x4b8a9d = "";
  do {
    nextGeneratedTabId += 1;
    _0x4b8a9d = "tab-" + _0x457863 + "-" + nextGeneratedTabId;
  } while (_0x1b8a41.has(_0x4b8a9d));
  return _0x4b8a9d;
}
function normalizeTab(_0x312dc6 = {}, _0x3d5039 = 0, _0xb93a21 = new Set()) {
  const webPreviewUrl = normalizeWebPreviewUrl(_0x312dc6.url || _0x312dc6.webUrl) || "";
  const _0x521905 = nowMs(_0x312dc6.createdAt || _0x312dc6.updatedAt || _0x312dc6.lastOpenedAt);
  let tabId = normalizeTabId(_0x312dc6.id);
  if (!tabId || _0xb93a21.has(tabId)) {
    tabId = createTabId(_0xb93a21, _0x521905 + _0x3d5039);
  }
  _0xb93a21.add(tabId);
  return withPendingPopup({
    ...withOptionalFavicon({
      id: tabId,
      title: getWebPreviewTabDisplayTitle({
        title: _0x312dc6.title,
        url: webPreviewUrl
      }),
      url: webPreviewUrl,
      createdAt: _0x521905,
      updatedAt: nowMs(_0x312dc6.updatedAt || _0x521905)
    }, _0x312dc6.faviconUrl)
  }, _0x312dc6.pendingPopup === true && !webPreviewUrl);
}
export function createWebPreviewTab({
  id = "",
  title = "",
  url = "",
  faviconUrl = "",
  pendingPopup = false,
  now: _0x592ba6
} = {}, _0x1a5cfb = new Set()) {
  const webPreviewUrl = normalizeWebPreviewUrl(url) || "";
  const _0x4fdcf9 = nowMs(_0x592ba6);
  let tabId = normalizeTabId(id);
  if (!tabId || _0x1a5cfb.has(tabId)) {
    tabId = createTabId(_0x1a5cfb, _0x4fdcf9);
  }
  _0x1a5cfb.add(tabId);
  return withPendingPopup(withOptionalFavicon({
    id: tabId,
    title: getWebPreviewTabDisplayTitle({
      title: title,
      url: webPreviewUrl
    }),
    url: webPreviewUrl,
    createdAt: _0x4fdcf9,
    updatedAt: _0x4fdcf9
  }, faviconUrl), pendingPopup === true && !webPreviewUrl);
}
export function normalizeWebPreviewTabs(_0x5c2046 = {}) {
  const set = new Set();
  const _0x213581 = Array.isArray(_0x5c2046.webTabs) ? _0x5c2046.webTabs : [];
  let _0x19c8dc = _0x213581.map((_0x14cbde, _0x3ccf15) => normalizeTab(_0x14cbde, _0x3ccf15, set));
  if (_0x19c8dc.length === 0) {
    const webPreviewUrl = normalizeWebPreviewUrl(_0x5c2046.webUrl) || "";
    _0x19c8dc = [createWebPreviewTab({
      id: normalizeTabId(_0x5c2046.activeTabId) || "tab-main",
      title: webPreviewUrl ? _0x5c2046.webTitle || "" : getWebPreviewDefaultTabTitle(),
      url: webPreviewUrl,
      now: _0x5c2046.updatedAt || _0x5c2046.createdAt
    }, set)];
  }
  _0x19c8dc = _0x19c8dc.slice(0, WEB_PREVIEW_MAX_TABS);
  const tabId = normalizeTabId(_0x5c2046.activeTabId);
  const webPreviewUrl = normalizeWebPreviewUrl(_0x5c2046.webUrl) || "";
  const _0xd9815d = webPreviewUrl ? _0x19c8dc.find(_0x571995 => _0x571995.url === webPreviewUrl) : null;
  const _0x447aec = _0x19c8dc.find(_0x2bd09a => _0x2bd09a.id === tabId) || _0xd9815d || _0x19c8dc[0];
  return {
    tabs: _0x19c8dc,
    activeTabId: _0x447aec.id,
    activeTab: _0x447aec,
    webUrl: _0x447aec.url || ""
  };
}
function buildTabsPatch(_0x44c80e, _0x2f00a0) {
  const webPreviewTabs = normalizeWebPreviewTabs({
    webTabs: _0x44c80e,
    activeTabId: _0x2f00a0
  });
  return {
    webTabs: webPreviewTabs.tabs,
    activeTabId: webPreviewTabs.activeTabId,
    webUrl: webPreviewTabs.webUrl
  };
}
export function getWebPreviewActiveTab(_0x130c3d = {}) {
  return normalizeWebPreviewTabs(_0x130c3d).activeTab;
}
export function getWebPreviewActiveTabUrl(_0x2d6a46 = {}) {
  return normalizeWebPreviewTabs(_0x2d6a46).webUrl;
}
export function activateWebPreviewTabData(_0x425eb4 = {}, _0xed6d00) {
  const webPreviewTabs = normalizeWebPreviewTabs(_0x425eb4);
  const _0x495cb2 = webPreviewTabs.tabs.find(_0x1fe39a => _0x1fe39a.id === normalizeTabId(_0xed6d00));
  if (!_0x495cb2) {
    return {
      ok: false,
      error: "missing-tab",
      state: webPreviewTabs,
      patch: buildTabsPatch(webPreviewTabs.tabs, webPreviewTabs.activeTabId)
    };
  }
  return {
    ok: true,
    tabId: _0x495cb2.id,
    state: {
      ...webPreviewTabs,
      activeTabId: _0x495cb2.id,
      activeTab: _0x495cb2,
      webUrl: _0x495cb2.url
    },
    patch: buildTabsPatch(webPreviewTabs.tabs, _0x495cb2.id)
  };
}
export function addWebPreviewTabData(_0x38769a = {}, {
  id = "",
  title = "",
  url = "",
  pendingPopup = false,
  now: _0xff7e0b
} = {}) {
  const webPreviewTabs = normalizeWebPreviewTabs(_0x38769a);
  if (webPreviewTabs.tabs.length >= WEB_PREVIEW_MAX_TABS) {
    return {
      ok: false,
      error: "max-tabs",
      state: webPreviewTabs,
      patch: buildTabsPatch(webPreviewTabs.tabs, webPreviewTabs.activeTabId)
    };
  }
  const set = new Set(webPreviewTabs.tabs.map(_0x5e61b1 => _0x5e61b1.id));
  const webPreviewTab = createWebPreviewTab({
    id: id,
    title: title,
    url: url,
    pendingPopup: pendingPopup,
    now: _0xff7e0b
  }, set);
  const _0x1c777a = [...webPreviewTabs.tabs, webPreviewTab];
  return {
    ok: true,
    tabId: webPreviewTab.id,
    tab: webPreviewTab,
    state: {
      tabs: _0x1c777a,
      activeTabId: webPreviewTab.id,
      activeTab: webPreviewTab,
      webUrl: webPreviewTab.url
    },
    patch: buildTabsPatch(_0x1c777a, webPreviewTab.id)
  };
}
export function closeWebPreviewTabData(_0xbfda45 = {}, _0x48e684) {
  const webPreviewTabs = normalizeWebPreviewTabs(_0xbfda45);
  const tabId = normalizeTabId(_0x48e684) || webPreviewTabs.activeTabId;
  const index = webPreviewTabs.tabs.findIndex(_0x1c6422 => _0x1c6422.id === tabId);
  if (index < 0) {
    return {
      ok: false,
      error: "missing-tab",
      state: webPreviewTabs,
      patch: buildTabsPatch(webPreviewTabs.tabs, webPreviewTabs.activeTabId)
    };
  }
  if (webPreviewTabs.tabs.length <= 1) {
    const webPreviewTab = createWebPreviewTab({}, new Set());
    return {
      ok: true,
      tabId: webPreviewTab.id,
      closedTabId: tabId,
      state: {
        tabs: [webPreviewTab],
        activeTabId: webPreviewTab.id,
        activeTab: webPreviewTab,
        webUrl: ""
      },
      patch: buildTabsPatch([webPreviewTab], webPreviewTab.id)
    };
  }
  const _0x33f0aa = webPreviewTabs.tabs.filter(_0x93bb2f => _0x93bb2f.id !== tabId);
  let activeTabId = webPreviewTabs.activeTabId;
  if (tabId === webPreviewTabs.activeTabId) {
    activeTabId = _0x33f0aa[Math.min(index, _0x33f0aa.length - 1)]?.id || _0x33f0aa[0].id;
  }
  const _0x39ea74 = _0x33f0aa.find(_0x199237 => _0x199237.id === activeTabId) || _0x33f0aa[0];
  return {
    ok: true,
    tabId: _0x39ea74.id,
    closedTabId: tabId,
    state: {
      tabs: _0x33f0aa,
      activeTabId: _0x39ea74.id,
      activeTab: _0x39ea74,
      webUrl: _0x39ea74.url
    },
    patch: buildTabsPatch(_0x33f0aa, _0x39ea74.id)
  };
}
export function updateWebPreviewTabUrlData(_0x30ddf5 = {}, {
  tabId: _0x496ef5,
  url: _0x3386b9,
  title = "",
  now: _0xa83989,
  activate = true
} = {}) {
  const webPreviewUrl = normalizeWebPreviewUrl(_0x3386b9);
  if (!webPreviewUrl) {
    return {
      ok: false,
      error: "invalid-url",
      state: normalizeWebPreviewTabs(_0x30ddf5),
      patch: null
    };
  }
  const webPreviewTabs = normalizeWebPreviewTabs(_0x30ddf5);
  const tabId = normalizeTabId(_0x496ef5) || webPreviewTabs.activeTabId;
  const _0x51e04f = nowMs(_0xa83989);
  let _0x1f7f6f = null;
  const _0x596225 = webPreviewTabs.tabs.map(_0x180921 => {
    if (_0x180921.id !== tabId) {
      return _0x180921;
    }
    const _0x162e58 = !title && _0x180921.url === webPreviewUrl;
    _0x1f7f6f = {
      ..._0x180921,
      url: webPreviewUrl,
      title: getWebPreviewTabDisplayTitle({
        title: _0x162e58 ? _0x180921.title : title,
        url: webPreviewUrl
      }),
      updatedAt: _0x51e04f
    };
    delete _0x1f7f6f.pendingPopup;
    if (getOrigin(_0x180921.url) !== getOrigin(webPreviewUrl)) {
      delete _0x1f7f6f.faviconUrl;
    }
    return _0x1f7f6f;
  });
  if (!_0x1f7f6f) {
    return {
      ok: false,
      error: "missing-tab",
      state: webPreviewTabs,
      patch: buildTabsPatch(webPreviewTabs.tabs, webPreviewTabs.activeTabId)
    };
  }
  const _0x4b9f1a = activate ? _0x1f7f6f.id : webPreviewTabs.activeTabId;
  const _0x341565 = _0x596225.find(_0x27af9e => _0x27af9e.id === _0x4b9f1a) || _0x1f7f6f;
  return {
    ok: true,
    tabId: _0x1f7f6f.id,
    tab: _0x1f7f6f,
    state: {
      tabs: _0x596225,
      activeTabId: _0x341565.id,
      activeTab: _0x341565,
      webUrl: _0x341565.url
    },
    patch: buildTabsPatch(_0x596225, _0x341565.id)
  };
}
export function updateWebPreviewTabFaviconData(_0x2bf8b1 = {}, {
  tabId: _0x227c27,
  faviconUrl: _0x165f55,
  now: _0x556b93
} = {}) {
  const webPreviewFaviconUrl = normalizeWebPreviewFaviconUrl(_0x165f55);
  if (!webPreviewFaviconUrl) {
    return {
      ok: false,
      error: "invalid-favicon-url",
      state: normalizeWebPreviewTabs(_0x2bf8b1),
      patch: null
    };
  }
  const webPreviewTabs = normalizeWebPreviewTabs(_0x2bf8b1);
  const tabId = normalizeTabId(_0x227c27) || webPreviewTabs.activeTabId;
  const _0x1f689b = nowMs(_0x556b93);
  let _0x354303 = null;
  const _0x2661dc = webPreviewTabs.tabs.map(_0x15df7d => {
    if (_0x15df7d.id !== tabId) {
      return _0x15df7d;
    }
    _0x354303 = {
      ..._0x15df7d,
      faviconUrl: webPreviewFaviconUrl,
      updatedAt: _0x1f689b
    };
    return _0x354303;
  });
  if (!_0x354303) {
    return {
      ok: false,
      error: "missing-tab",
      state: webPreviewTabs,
      patch: buildTabsPatch(webPreviewTabs.tabs, webPreviewTabs.activeTabId)
    };
  }
  return {
    ok: true,
    tabId: _0x354303.id,
    tab: _0x354303,
    state: {
      tabs: _0x2661dc,
      activeTabId: webPreviewTabs.activeTabId,
      activeTab: _0x2661dc.find(_0x32a29f => _0x32a29f.id === webPreviewTabs.activeTabId) || _0x354303,
      webUrl: webPreviewTabs.webUrl
    },
    patch: buildTabsPatch(_0x2661dc, webPreviewTabs.activeTabId)
  };
}
