import { applyUpdateFromServer, checkLocalUpdatePreviewFromServer, checkUpdateFromServer, pingUpdateCheckFromServer } from "../../api/updateApi.js";
import { getLocale, t } from "../i18n/index.js";
import { desktopBridge } from "../services/desktopBridge.js";
import { createLatestStartupVisualTaskQueue, isStartupVisualComplete, waitForStartupVisualComplete } from "../services/startupVisualReadiness.js";
import { AUTO_UPDATE_PRIMARY_ACTIONS, ensureDesktopUpdateAvailable, resolveAutoUpdatePrimaryAction } from "./autoUpdatePolicy.js";
const CHECK_INTERVAL = 3600000;
const _NS = "http://www.w3.org/2000/svg";
let _dismissedSignature = "";
let _activeBannerInfo = null;
let _desktopUpdateInfo = null;
let _desktopUpdateUnsubscribe = null;
let _desktopUpdaterActive = false;
let _desktopInstallAfterDownload = false;
let _desktopBannerRequestSequence = 0;
const _startupBannerQueue = createLatestStartupVisualTaskQueue();
const _startupAutomaticToastQueue = createLatestStartupVisualTaskQueue();
function autoUpdateText(_0xbf3c9c, _0x1c7c9c = {}) {
  return t("autoUpdate." + _0xbf3c9c, _0x1c7c9c);
}
function _getUpdateSignature(_0x22c41d) {
  if (!_0x22c41d || typeof _0x22c41d !== "object") {
    return "";
  }
  return [_0x22c41d.previewOnly ? "preview" : "update", _0x22c41d.localVersion || "", _0x22c41d.remoteVersion || "", _0x22c41d.downloadUrl || "", _0x22c41d.previewVideoUrl || "", _0x22c41d.notes || ""].join("|");
}
function _removeBanner() {
  _startupBannerQueue.clear();
  const elementById = document.getElementById("update-banner");
  const elementById2 = document.getElementById("update-banner-backdrop");
  elementById?.classList?.remove?.("open");
  elementById2?.classList?.remove?.("open");
  elementById?.remove?.();
  elementById2?.remove?.();
  _activeBannerInfo = null;
  document.removeEventListener("keydown", _handleBannerKeydown);
}
function _dismissBanner(_0x6e7db7) {
  _removeBanner();
  _dismissedSignature = _getUpdateSignature(_0x6e7db7);
}
function _handleBannerKeydown(event) {
  if (event.key !== "Escape" || !document.getElementById("update-banner")) {
    return;
  }
  event.preventDefault();
  if (typeof _activeBannerInfo?.closeAction === "function") {
    _activeBannerInfo.closeAction(_activeBannerInfo);
    return;
  }
  _removeBanner();
}
function _createSvgIcon(_0x5a57ee, _0x417dd1 = {}) {
  const elementNS = document.createElementNS(_NS, "svg");
  if (_0x417dd1.spin) {
    elementNS.classList.add("spin");
  }
  elementNS.setAttribute("viewBox", "0 0 24 24");
  elementNS.setAttribute("fill", "none");
  elementNS.setAttribute("stroke", "currentColor");
  elementNS.setAttribute("stroke-width", "2.2");
  elementNS.setAttribute("stroke-linecap", "round");
  elementNS.setAttribute("stroke-linejoin", "round");
  const elementNS2 = document.createElementNS(_NS, "path");
  elementNS2.setAttribute("d", _0x5a57ee);
  elementNS.appendChild(elementNS2);
  return elementNS;
}
function _createSpinSvg(_0x4de6cc) {
  const element_ba02a4 = _createSvgIcon("M21 12a9 9 0 1 1-6.219-8.56", {
    spin: _0x4de6cc
  });
  const elementNS = document.createElementNS(_NS, "polyline");
  elementNS.setAttribute("points", "16 3 21 3 21 8");
  element_ba02a4.appendChild(elementNS);
  return element_ba02a4;
}
function _createDownloadSvg() {
  const elementNS = document.createElementNS(_NS, "svg");
  elementNS.setAttribute("viewBox", "0 0 24 24");
  elementNS.setAttribute("fill", "none");
  elementNS.setAttribute("stroke", "currentColor");
  elementNS.setAttribute("stroke-width", "2.2");
  elementNS.setAttribute("stroke-linecap", "round");
  elementNS.setAttribute("stroke-linejoin", "round");
  ["M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4", "M7 10l5 5 5-5", "M12 15V3"].forEach(_0x1f13b9 => {
    const elementNS2 = document.createElementNS(_NS, "path");
    elementNS2.setAttribute("d", _0x1f13b9);
    elementNS.appendChild(elementNS2);
  });
  return elementNS;
}
function _createUpdateSvg() {
  const elementNS = document.createElementNS(_NS, "svg");
  elementNS.setAttribute("viewBox", "0 0 24 24");
  elementNS.setAttribute("fill", "none");
  elementNS.setAttribute("stroke", "currentColor");
  elementNS.setAttribute("stroke-width", "2.2");
  elementNS.setAttribute("stroke-linecap", "round");
  elementNS.setAttribute("stroke-linejoin", "round");
  ["M12 16V4", "M7 9l5-5 5 5", "M4 17v2a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2v-2"].forEach(_0x23f55c => {
    const elementNS2 = document.createElementNS(_NS, "path");
    elementNS2.setAttribute("d", _0x23f55c);
    elementNS.appendChild(elementNS2);
  });
  return elementNS;
}
function _setBtnContent(element_232c49, _0x24dc73, _0x31a5a4) {
  if (!element_232c49) {
    return;
  }
  element_232c49.replaceChildren();
  element_232c49.appendChild(_0x24dc73 ? _createSpinSvg(true) : _createDownloadSvg());
  element_232c49.appendChild(document.createTextNode(" " + _0x31a5a4));
}
function _formatPercent(_0x4ff08c) {
  const _0x2b8ac6 = Math.max(0, Math.min(100, Number(_0x4ff08c || 0)));
  return Math.round(_0x2b8ac6) + "%";
}
function _formatBannerVersion(_0xd0c4dc) {
  return String(_0xd0c4dc || "").trim().replace(/^[vV](?=\d)/, "");
}
function _formatPubDate(_0xec48f6) {
  if (!_0xec48f6) {
    return "";
  }
  const date = new Date(_0xec48f6);
  if (Number.isNaN(date.getTime())) {
    return String(_0xec48f6);
  }
  return date.toLocaleString(getLocale(), {
    year: "numeric",
    month: "2-digit",
    day: "2-digit",
    hour: "2-digit",
    minute: "2-digit"
  });
}
function _decodeHtmlText(_0x260343) {
  const _0x5538be = String(_0x260343 || "");
  if (!_0x5538be) {
    return "";
  }
  const element = document.createElement("textarea");
  element.innerHTML = _0x5538be;
  return element.value;
}
function _htmlNotesToText(_0x3604cb) {
  let _0x2a7bfa = String(_0x3604cb || "").trim();
  if (!/<\/?[a-z][\s\S]*>/i.test(_0x2a7bfa)) {
    return _0x2a7bfa;
  }
  _0x2a7bfa = _0x2a7bfa.replace(/<br\s*\/?>/gi, "\n").replace(/<\/(?:p|div|h[1-6]|li|ul|ol|section|article|blockquote)>/gi, "\n").replace(/<li[^>]*>/gi, "- ").replace(/<[^>]+>/g, "");
  return _decodeHtmlText(_0x2a7bfa);
}
function _buildNotesText(_0x1d4665) {
  const _0x348786 = _htmlNotesToText(_0x1d4665).split(/\r?\n/).map(_0xdcceb7 => _0xdcceb7.trim()).filter(Boolean);
  if (!_0x348786.length) {
    return autoUpdateText("notes.empty");
  }
  return _0x348786.join("\n");
}
function _cleanNotesHeading(_0x4d02ed) {
  return String(_0x4d02ed || "").replace(/^[\s#*>\-•]+/, "").replace(/^[🎉✨🐛🔧✅⚠️📌]+\s*/u, "").replace(/[：:]\s*$/, "").trim();
}
function _isVersionTitleLine(_0x2c1790) {
  return /^(?:🎉\s*)?v?\d+(?:\.\d+){1,3}\s*版本更新/u.test(String(_0x2c1790 || "").trim().toLowerCase());
}
function _isReleaseFooterLine(_0x13d5f1) {
  const _0x57d9bd = String(_0x13d5f1 || "").trim();
  if (!_0x57d9bd) {
    return false;
  }
  return /^感谢各位/u.test(_0x57d9bd) || /^(?:EZ Canvas|SHUO Canvas|AI-CanvasPro)[！!]/u.test(_0x57d9bd) || /^windows版本.*下载链接[：:]/iu.test(_0x57d9bd) || /^注[：:]/u.test(_0x57d9bd) || /^BUG问题/u.test(_0x57d9bd) || /^https?:\/\//i.test(_0x57d9bd) || /反馈文档[：:]/u.test(_0x57d9bd);
}
function _isReleaseMetaLine(_0x5959b9) {
  return /^\[[a-zA-Z][a-zA-Z0-9_-]*\]\s*:/u.test(String(_0x5959b9 || "").trim());
}
function _parseUpdateNotes(_0x31608b) {
  const _0x384294 = _buildNotesText(_0x31608b).split(/\r?\n/).map(_0x27fed4 => _0x27fed4.trim()).filter(Boolean).filter(_0x16ae87 => !_isVersionTitleLine(_0x16ae87)).filter(_0x2c56bc => !_isReleaseMetaLine(_0x2c56bc));
  const _0x430faf = [];
  const _0x4d809f = [];
  const _0x397cfd = [];
  let _0x517bc8 = null;
  let _0x413f7b = false;
  const _0x953299 = (_0x574cd9 = autoUpdateText("notes.defaultSectionTitle")) => {
    if (!_0x517bc8) {
      _0x517bc8 = {
        title: _0x574cd9,
        items: [],
        paragraphs: []
      };
      _0x4d809f.push(_0x517bc8);
    }
    return _0x517bc8;
  };
  _0x384294.forEach(_0x332741 => {
    if (_0x413f7b || _isReleaseFooterLine(_0x332741)) {
      _0x413f7b = true;
      _0x397cfd.push(_0x332741);
      return;
    }
    const _0x200450 = /^[-*•]\s+/.test(_0x332741);
    const _0x304505 = _0x332741.replace(/^[-*•]\s+/, "").trim();
    const _0x4838d4 = _cleanNotesHeading(_0x332741);
    const _0x39239c = !_0x200450 && /[：:]$/.test(_0x332741) && /新增|修复|优化|更新|说明|注意|已知|内容/u.test(_0x4838d4);
    if (_0x39239c && _0x4838d4) {
      _0x517bc8 = {
        title: _0x4838d4,
        items: [],
        paragraphs: []
      };
      _0x4d809f.push(_0x517bc8);
      return;
    }
    if (!_0x517bc8 && !_0x200450) {
      _0x430faf.push(_0x332741);
      return;
    }
    const _0x587902 = _0x953299();
    if (_0x200450 && _0x304505) {
      _0x587902.items.push(_0x304505);
      return;
    }
    _0x587902.paragraphs.push(_0x332741);
  });
  return {
    intro: _0x430faf,
    sections: _0x4d809f.length ? _0x4d809f : [{
      title: autoUpdateText("notes.defaultSectionTitle"),
      items: [autoUpdateText("notes.empty")],
      paragraphs: []
    }],
    footer: _0x397cfd
  };
}
export const __autoUpdateNotesForTest = Object.freeze({
  parse: _parseUpdateNotes
});
function _appendTextWithLinks(element_329d12, _0x39e8aa) {
  const _0x366acf = String(_0x39e8aa || "");
  const _0x28e4e2 = /(https?:\/\/[^\s]+)/gi;
  let _0x2cbd45 = 0;
  let _0x587249 = _0x28e4e2.exec(_0x366acf);
  while (_0x587249) {
    if (_0x587249.index > _0x2cbd45) {
      element_329d12.appendChild(document.createTextNode(_0x366acf.slice(_0x2cbd45, _0x587249.index)));
    }
    const _0x151561 = _0x587249[0].replace(/[),.;，。；）]+$/u, "");
    const _0x4931b2 = _0x587249[0].slice(_0x151561.length);
    const element = document.createElement("a");
    element.className = "update-banner-note-link";
    element.href = _0x151561;
    element.dataset.externalUrl = _0x151561;
    element.textContent = _0x151561;
    element_329d12.appendChild(element);
    if (_0x4931b2) {
      element_329d12.appendChild(document.createTextNode(_0x4931b2));
    }
    _0x2cbd45 = _0x587249.index + _0x587249[0].length;
    _0x587249 = _0x28e4e2.exec(_0x366acf);
  }
  if (_0x2cbd45 < _0x366acf.length) {
    element_329d12.appendChild(document.createTextNode(_0x366acf.slice(_0x2cbd45)));
  }
}
function _createNotesPanel(_0x5e0548) {
  const _0x200098 = _parseUpdateNotes(_0x5e0548);
  const element = document.createElement("div");
  element.className = "update-banner-notes";
  element.id = "update-banner-notes";
  const element2 = document.createElement("div");
  element2.className = "update-banner-section-title";
  element2.textContent = autoUpdateText("notes.defaultSectionTitle");
  const element3 = document.createElement("div");
  element3.className = "update-banner-notes-scroll";
  if (_0x200098.intro.length) {
    const element4 = document.createElement("div");
    element4.className = "update-banner-note-intro";
    _0x200098.intro.forEach(_0x1431ba => {
      const element5 = document.createElement("p");
      element5.className = "update-banner-note-paragraph";
      _appendTextWithLinks(element5, _0x1431ba);
      element4.appendChild(element5);
    });
    element3.appendChild(element4);
  }
  _0x200098.sections.forEach(_0x248fe4 => {
    const element4 = document.createElement("section");
    element4.className = "update-banner-note-section";
    const element5 = document.createElement("div");
    element5.className = "update-banner-note-heading";
    element5.textContent = _0x248fe4.title;
    element4.appendChild(element5);
    _0x248fe4.paragraphs.forEach(_0x2f85a7 => {
      const element6 = document.createElement("p");
      element6.className = "update-banner-note-paragraph";
      _appendTextWithLinks(element6, _0x2f85a7);
      element4.appendChild(element6);
    });
    if (_0x248fe4.items.length) {
      const element6 = document.createElement("ul");
      element6.className = "update-banner-note-list";
      _0x248fe4.items.forEach(_0x5dcaa0 => {
        const element7 = document.createElement("li");
        _appendTextWithLinks(element7, _0x5dcaa0);
        element6.appendChild(element7);
      });
      element4.appendChild(element6);
    }
    element3.appendChild(element4);
  });
  if (_0x200098.footer.length) {
    const element4 = document.createElement("section");
    element4.className = "update-banner-note-footer";
    const element5 = document.createElement("div");
    element5.className = "update-banner-note-footer-title";
    element5.textContent = autoUpdateText("notes.releaseFooterTitle");
    element4.appendChild(element5);
    _0x200098.footer.forEach(_0x995631 => {
      const element6 = document.createElement("p");
      element6.className = "update-banner-note-paragraph";
      _appendTextWithLinks(element6, _0x995631);
      element4.appendChild(element6);
    });
    element3.appendChild(element4);
  }
  element.appendChild(element2);
  element.appendChild(element3);
  return element;
}
function _normalizeHttpUrl(_0x44a3a2) {
  const _0x1eb7fb = String(_0x44a3a2 || "").trim();
  if (!_0x1eb7fb) {
    return "";
  }
  const _0x14fdce = _0x1eb7fb.startsWith("//") ? "https:" + _0x1eb7fb : _0x1eb7fb;
  if (!/^https?:\/\//i.test(_0x14fdce)) {
    return "";
  }
  try {
    const uRL = new URL(_0x14fdce);
    if (uRL.protocol !== "http:" && uRL.protocol !== "https:") {
      return "";
    }
    return uRL.toString();
  } catch (error_21d148) {
    return "";
  }
}
function _isDirectVideoUrl(_0x295a05) {
  try {
    return /\.(mp4|webm|ogg|m4v|mov)$/i.test(new URL(_0x295a05).pathname);
  } catch (error_3ec0fc) {
    return false;
  }
}
function _isBilibiliHost(_0x576930) {
  const _0x35d8bb = String(_0x576930 || "").toLowerCase();
  return _0x35d8bb === "bilibili.com" || _0x35d8bb.endsWith(".bilibili.com");
}
function _buildBilibiliPlayerUrl(_0x4f0e3b) {
  try {
    const uRL = new URL(_0x4f0e3b);
    if (!_isBilibiliHost(uRL.hostname)) {
      return "";
    }
    if (uRL.hostname.toLowerCase() === "player.bilibili.com") {
      uRL.searchParams.set("autoplay", "0");
      return uRL.toString();
    }
    const _0x4a0e82 = uRL.pathname.match(/\/video\/(BV[a-zA-Z0-9]+)/);
    const _0xbfe26d = uRL.pathname.match(/\/video\/av(\d+)/i);
    if (!_0x4a0e82 && !_0xbfe26d) {
      return "";
    }
    const uRL2 = new URL("https://player.bilibili.com/player.html");
    if (_0x4a0e82) {
      uRL2.searchParams.set("bvid", _0x4a0e82[1]);
    } else {
      uRL2.searchParams.set("aid", _0xbfe26d[1]);
    }
    uRL2.searchParams.set("page", uRL.searchParams.get("p") || "1");
    uRL2.searchParams.set("autoplay", "0");
    return uRL2.toString();
  } catch (error_5699f4) {
    return "";
  }
}
function _createPreviewVideo(_0x1061d9) {
  const _0x320183 = _normalizeHttpUrl(_0x1061d9?.previewVideoUrl || _0x1061d9?.preview_video_url);
  if (!_0x320183) {
    return null;
  }
  const element = document.createElement("div");
  element.className = "update-banner-video-wrap";
  const element2 = document.createElement("div");
  element2.className = "update-banner-video-shell";
  if (_isDirectVideoUrl(_0x320183)) {
    const element3 = document.createElement("video");
    element3.className = "update-banner-video";
    element3.controls = true;
    element3.playsInline = true;
    element3.preload = "metadata";
    element3.src = _0x320183;
    element2.appendChild(element3);
    element.appendChild(element2);
    return element;
  }
  const element3 = document.createElement("iframe");
  element3.className = "update-banner-video-frame";
  element3.src = _buildBilibiliPlayerUrl(_0x320183) || _0x320183;
  element3.loading = "lazy";
  element3.allow = "autoplay; fullscreen; picture-in-picture";
  element3.allowFullscreen = true;
  element3.referrerPolicy = "no-referrer-when-downgrade";
  element2.appendChild(element3);
  element.appendChild(element2);
  return element;
}
function _createTutorialVideoList(_0xbe8104) {
  const _0x4abda1 = Array.isArray(_0xbe8104) ? _0xbe8104 : [];
  const _0x1b5488 = _0x4abda1.map(_0x1bf603 => ({
    title: String(_0x1bf603?.title || "").trim(),
    url: String(_0x1bf603?.url || "").trim()
  })).filter(_0x84d60b => _0x84d60b.title && _normalizeHttpUrl(_0x84d60b.url));
  if (!_0x1b5488.length) {
    return null;
  }
  const element = document.createElement("div");
  element.className = "update-banner-video-list";
  _0x1b5488.forEach(_0x13ffa0 => {
    const element2 = document.createElement("section");
    element2.className = "update-banner-video-item";
    const element3 = document.createElement("div");
    element3.className = "update-banner-video-item-title";
    element3.textContent = _0x13ffa0.title;
    const _0xad24dd = _createPreviewVideo({
      previewVideoUrl: _0x13ffa0.url
    });
    element2.appendChild(element3);
    if (_0xad24dd) {
      element2.appendChild(_0xad24dd);
    }
    element.appendChild(element2);
  });
  return element;
}
function _createTutorialLinkList(_0xc66f6a) {
  const _0x197548 = Array.isArray(_0xc66f6a) ? _0xc66f6a : [];
  const _0x33fab1 = _0x197548.map(_0x895a50 => ({
    title: String(_0x895a50?.title || "").trim(),
    url: _normalizeHttpUrl(_0x895a50?.url)
  })).filter(_0x10e9f7 => _0x10e9f7.title && _0x10e9f7.url);
  if (!_0x33fab1.length) {
    return null;
  }
  const element = document.createElement("div");
  element.className = "update-banner-tutorial-links";
  _0x33fab1.forEach(_0xa0fe18 => {
    const element2 = document.createElement("div");
    element2.className = "update-banner-tutorial-link";
    const element3 = document.createElement("span");
    element3.className = "update-banner-tutorial-link-label";
    element3.textContent = autoUpdateText("tutorial.linkLabel", {
      title: _0xa0fe18.title
    });
    const element4 = document.createElement("a");
    element4.className = "update-banner-note-link";
    element4.href = _0xa0fe18.url;
    element4.dataset.externalUrl = _0xa0fe18.url;
    element4.textContent = _0xa0fe18.url;
    element2.appendChild(element3);
    element2.appendChild(element4);
    element.appendChild(element2);
  });
  return element;
}
function _isDesktopProgramUpdateAvailable(_0x38f77a = {}) {
  return _0x38f77a.desktopUpdaterUnavailable !== true && desktopBridge.app.isAvailable();
}
function _setProgramUpdateFallback(_0x5a4ca3, _0x543820) {
  const elementById = document.getElementById("update-banner-btn");
  const elementById2 = document.getElementById("update-banner-sub");
  if (elementById2 && _0x543820) {
    elementById2.hidden = false;
    elementById2.textContent = _0x543820;
    elementById2.classList.add("is-error");
  }
  elementById?.classList?.remove?.("is-download");
  if (!elementById) {
    return;
  }
  const _0x728e07 = _isDesktopProgramUpdateAvailable(_0x5a4ca3);
  _setBtnContent(elementById, false, _0x728e07 ? autoUpdateText("buttons.downloadInstall") : autoUpdateText("buttons.programUpdateUnavailable"));
  elementById.disabled = !_0x728e07;
  elementById.onclick = _0x728e07 ? () => _downloadDesktopUpdate(elementById, {
    ensureAvailable: true
  }) : null;
}
function _setUpdateProgress(_0x4363fd, _0x5b6eff = "") {
  const elementById = document.getElementById("update-banner-progress");
  const elementById2 = document.getElementById("update-banner-progress-bar");
  const elementById3 = document.getElementById("update-banner-progress-text");
  if (!elementById || !elementById2 || !elementById3) {
    return;
  }
  const _0x4406ef = _formatPercent(_0x4363fd);
  elementById.hidden = false;
  elementById2.style.width = _0x4406ef;
  elementById3.textContent = _0x5b6eff || autoUpdateText("progress.downloading", {
    percent: _0x4406ef
  });
}
function _setDesktopDownloadInPlace(_0x4025f8 = {}, {
  retrying = false
} = {}) {
  const elementById = document.getElementById("update-banner");
  if (!elementById) {
    return false;
  }
  const elementById2 = document.getElementById("update-banner-sub");
  const elementById3 = document.getElementById("update-banner-btn");
  const elementById4 = document.getElementById("update-banner-close");
  const elementById5 = document.getElementById("update-banner-cancel");
  const _0x187371 = Number(_0x4025f8.retryCount || 0);
  const _0x2c293c = retrying ? autoUpdateText("progress.retrying", {
    count: _0x187371
  }) : autoUpdateText("progress.downloading", {
    percent: "0%"
  });
  if (elementById2) {
    elementById2.hidden = false;
    elementById2.classList.remove("is-error");
    elementById2.textContent = retrying ? autoUpdateText("status.autoRetry") : autoUpdateText("status.downloadingAutoInstall");
  }
  _setUpdateProgress(0, _0x2c293c);
  _setBtnContent(elementById3, true, retrying ? autoUpdateText("buttons.retrying") : autoUpdateText("buttons.downloading"));
  if (elementById3) {
    elementById3.disabled = true;
  }
  if (elementById5) {
    elementById5.onclick = _cancelDesktopUpdateDownload;
  }
  if (elementById4) {
    elementById4.disabled = false;
    elementById4.onclick = _cancelDesktopUpdateDownload;
  }
  _activeBannerInfo = {
    ...(_activeBannerInfo || {}),
    closeAction: _cancelDesktopUpdateDownload
  };
  return true;
}
function _showBanner(_0x1dff50, _0x5e2aba = {}) {
  if (_startupBannerQueue.defer(() => _showBanner(_0x1dff50, _0x5e2aba))) {
    return;
  }
  if (_0x5e2aba.replace) {
    _removeBanner();
  }
  if (!_0x5e2aba.ignoreDismissed && _dismissedSignature === _getUpdateSignature(_0x1dff50)) {
    return;
  }
  if (document.getElementById("update-banner")) {
    return;
  }
  const _0x52e9f1 = _0x1dff50.hasUpdate !== false;
  const _0x6c1b93 = _formatBannerVersion(_0x1dff50.remoteVersion || autoUpdateText("versions.newVersion"));
  const _0x589248 = _formatBannerVersion(_0x1dff50.localVersion || autoUpdateText("versions.currentVersion"));
  const _0xaf91a0 = _formatPubDate(_0x1dff50.pubDate);
  const _0x7b2464 = Boolean(_0x1dff50.previewOnly);
  const element = document.createElement("div");
  element.id = "update-banner";
  element.className = "update-banner";
  const element2 = document.createElement("div");
  element2.id = "update-banner-backdrop";
  element2.className = "update-banner-backdrop";
  element2.setAttribute("aria-hidden", "true");
  const element3 = document.createElement("div");
  element3.className = "update-banner-header";
  const element4 = document.createElement("span");
  element4.className = "update-banner-icon";
  element4.setAttribute("aria-hidden", "true");
  element4.appendChild(_createUpdateSvg());
  const element5 = document.createElement("div");
  element5.className = "update-banner-header-title";
  if (_0x1dff50.titleText) {
    element5.textContent = _0x1dff50.titleText;
  } else {
    const element6 = document.createElement("span");
    element6.textContent = autoUpdateText("banner.versionUpdateTitle", {
      version: _0x6c1b93
    });
    element5.appendChild(element6);
    if (_0x589248) {
      const element7 = document.createElement("span");
      element7.className = "update-banner-header-current";
      element7.textContent = autoUpdateText("banner.currentVersionSuffix", {
        version: _0x589248
      });
      element5.appendChild(element7);
    }
  }
  const element6 = document.createElement("button");
  element6.type = "button";
  element6.className = "update-banner-close";
  element6.id = "update-banner-close";
  element6.setAttribute("aria-label", autoUpdateText("banner.closeAria"));
  element6.title = autoUpdateText("buttons.close");
  element6.textContent = "×";
  element3.appendChild(element4);
  element3.appendChild(element5);
  element3.appendChild(element6);
  const element7 = document.createElement("div");
  element7.className = "update-banner-text";
  const element8 = document.createElement("div");
  element8.className = "update-banner-sub";
  element8.id = "update-banner-sub";
  const _0x534662 = _0x7b2464 ? "" : _0xaf91a0 ? autoUpdateText("banner.subtitleWithDate", {
    localVersion: _0x589248,
    pubDate: _0xaf91a0
  }) : _0x52e9f1 ? "" : autoUpdateText("banner.subtitleNoUpdate", {
    localVersion: _0x589248,
    remoteVersion: _0x6c1b93
  });
  const subtitleText = _0x1dff50.subtitleText || _0x534662;
  element8.textContent = subtitleText;
  element8.hidden = !subtitleText;
  const element9 = document.createElement("div");
  element9.className = "update-banner-progress";
  element9.id = "update-banner-progress";
  element9.hidden = !_0x1dff50.showProgress;
  const element10 = document.createElement("div");
  element10.className = "update-banner-progress-track";
  const element11 = document.createElement("div");
  element11.className = "update-banner-progress-bar";
  element11.id = "update-banner-progress-bar";
  element11.style.width = _formatPercent(_0x1dff50.progressPercent);
  const element12 = document.createElement("div");
  element12.className = "update-banner-progress-text";
  element12.id = "update-banner-progress-text";
  element12.textContent = _0x1dff50.progressText || autoUpdateText("progress.downloading", {
    percent: _formatPercent(_0x1dff50.progressPercent)
  });
  element10.appendChild(element11);
  element9.appendChild(element10);
  element9.appendChild(element12);
  const _0x2ba8b8 = _createNotesPanel(_0x1dff50.notes);
  const _0x4c4d41 = _createPreviewVideo(_0x1dff50);
  const _0x5e2935 = _createTutorialLinkList(_0x1dff50.tutorialLinks);
  const _0x10ae07 = _createTutorialVideoList(_0x1dff50.tutorialVideos);
  if (_0x5e2935) {
    element7.appendChild(_0x5e2935);
  }
  if (!_0x1dff50.hideSubtitle) {
    element7.appendChild(element8);
  }
  element7.appendChild(element9);
  if (_0x4c4d41) {
    element7.appendChild(_0x4c4d41);
  }
  if (_0x10ae07) {
    element7.appendChild(_0x10ae07);
  }
  if (!_0x1dff50.hideNotes) {
    element7.appendChild(_0x2ba8b8);
  }
  const element13 = document.createElement("div");
  element13.className = "update-banner-actions";
  if ((_0x52e9f1 || _0x7b2464) && !_0x1dff50.hideCancelButton) {
    const element14 = document.createElement("button");
    element14.type = "button";
    element14.className = "update-banner-btn update-banner-btn-secondary";
    element14.id = "update-banner-cancel";
    element14.textContent = _0x1dff50.cancelText || (_0x7b2464 ? autoUpdateText("buttons.close") : autoUpdateText("buttons.cancel"));
    element14.onclick = () => {
      if (typeof _0x1dff50.cancelAction === "function") {
        _0x1dff50.cancelAction(_0x1dff50);
        return;
      }
      _removeBanner();
    };
    element13.appendChild(element14);
  }
  if (!_0x7b2464 && _0x52e9f1 && !_0x1dff50.disableSkip) {
    const element14 = document.createElement("button");
    element14.type = "button";
    element14.className = "update-banner-btn update-banner-btn-secondary";
    element14.textContent = autoUpdateText("buttons.skipVersion");
    element14.onclick = () => _dismissBanner(_0x1dff50);
    element13.appendChild(element14);
  }
  const element14 = document.createElement("button");
  element14.type = "button";
  element14.className = "update-banner-btn";
  element14.id = "update-banner-btn";
  const autoUpdatePrimaryAction = resolveAutoUpdatePrimaryAction(_0x1dff50, {
    desktopUpdaterAvailable: _isDesktopProgramUpdateAvailable(_0x1dff50)
  });
  if (_0x7b2464) {
    element14.classList.add("is-primary");
    _setBtnContent(element14, false, _0x1dff50.previewCloseText || autoUpdateText("buttons.gotIt"));
    element14.onclick = () => _removeBanner();
  } else if (autoUpdatePrimaryAction === AUTO_UPDATE_PRIMARY_ACTIONS.INSTALL_DESKTOP) {
    element14.classList.add("is-primary");
    _setBtnContent(element14, false, autoUpdateText("buttons.restartInstall"));
    element14.onclick = () => _installDownloadedDesktopUpdate(element14);
  } else if (autoUpdatePrimaryAction === AUTO_UPDATE_PRIMARY_ACTIONS.RETRY_DESKTOP) {
    element14.classList.add("is-primary");
    _setBtnContent(element14, false, autoUpdateText("buttons.retryDownloadInstall"));
    element14.onclick = () => _downloadDesktopUpdate(element14);
  } else if (autoUpdatePrimaryAction === AUTO_UPDATE_PRIMARY_ACTIONS.DOWNLOAD_DESKTOP) {
    element14.classList.add("is-primary");
    _setBtnContent(element14, false, autoUpdateText("buttons.downloadInstall"));
    element14.onclick = () => _downloadDesktopUpdate(element14, {
      ensureAvailable: !_0x1dff50.startDesktopDownload
    });
  } else if (autoUpdatePrimaryAction === AUTO_UPDATE_PRIMARY_ACTIONS.HOT_APPLY) {
    element14.classList.add("is-primary");
    _setBtnContent(element14, false, autoUpdateText("buttons.updateNow"));
    element14.onclick = () => _doApply(_0x1dff50);
  } else if (autoUpdatePrimaryAction === AUTO_UPDATE_PRIMARY_ACTIONS.CLOSE) {
    element14.classList.add("is-primary");
    _setBtnContent(element14, false, autoUpdateText("buttons.gotIt"));
    element14.onclick = () => _removeBanner();
  } else {
    _setBtnContent(element14, false, autoUpdateText("buttons.programUpdateUnavailable"));
    element14.disabled = true;
  }
  element13.appendChild(element14);
  element.appendChild(element3);
  element.appendChild(element7);
  element.appendChild(element13);
  document.body.appendChild(element2);
  document.body.appendChild(element);
  element2.classList.add("open");
  element.classList.add("open");
  _activeBannerInfo = _0x1dff50;
  document.addEventListener("keydown", _handleBannerKeydown);
  element6.onclick = () => {
    if (typeof _0x1dff50.closeAction === "function") {
      _0x1dff50.closeAction(_0x1dff50);
      return;
    }
    _removeBanner();
  };
}
async function _cancelDesktopUpdateDownload() {
  const app = desktopBridge.app;
  _desktopInstallAfterDownload = false;
  _removeBanner();
  if (!app.isAvailable()) {
    return;
  }
  try {
    const _0x586c9c = await app.cancelUpdateDownload();
    if (_0x586c9c?.ok === false) {
      window.showToast?.(autoUpdateText("toasts.cancelDownloadFailed"), "error");
      return;
    }
    if (_0x586c9c?.cancelled !== false) {
      window.showToast?.(autoUpdateText("toasts.downloadCancelled"));
    }
  } catch (error_3c573a) {
    window.showToast?.(autoUpdateText("toasts.cancelDownloadFailed"), "error");
  }
}
async function _downloadDesktopUpdate(_0x3a9d16, {
  ensureAvailable = false
} = {}) {
  const app = desktopBridge.app;
  if (!app.isAvailable()) {
    return;
  }
  _setBtnContent(_0x3a9d16, true, autoUpdateText("buttons.preparingDownload"));
  _0x3a9d16.disabled = true;
  _desktopInstallAfterDownload = true;
  try {
    if (ensureAvailable) {
      const desktopUpdateAvailable = await ensureDesktopUpdateAvailable(app);
      if (desktopUpdateAvailable?.state === "downloaded") {
        await _installDownloadedDesktopUpdate(_0x3a9d16);
        return;
      }
    }
    const _0x5a19b8 = await app.downloadUpdate();
    if (_0x5a19b8?.ok === false && !_0x5a19b8?.cancelled) {
      throw new Error("desktop update download failed");
    }
  } catch (error_3acec8) {
    _desktopInstallAfterDownload = false;
    _0x3a9d16.disabled = false;
    _setBtnContent(_0x3a9d16, false, autoUpdateText("buttons.downloadInstall"));
    window.showToast?.(autoUpdateText("toasts.programUpdateFailed"), "error");
  }
}
async function _installDownloadedDesktopUpdate(_0x39afe7) {
  const app = desktopBridge.app;
  if (!app.isAvailable()) {
    return;
  }
  _setBtnContent(_0x39afe7, true, autoUpdateText("buttons.restarting"));
  if (_0x39afe7) {
    _0x39afe7.disabled = true;
  }
  try {
    await app.installDownloadedUpdate();
  } catch (error_1e3a91) {
    if (_0x39afe7) {
      _0x39afe7.disabled = false;
    }
    _setBtnContent(_0x39afe7, false, autoUpdateText("buttons.restartInstall"));
    window.showToast?.(autoUpdateText("toasts.restartInstallFailed"));
  }
}
async function _doApply(_0x5906ca) {
  if (_0x5906ca?.previewOnly) {
    window.showToast?.(autoUpdateText("toasts.previewOnly"));
    return;
  }
  if (!_0x5906ca?.canHotApply) {
    _setProgramUpdateFallback(_0x5906ca, autoUpdateText("errors.programUpdateRequired"));
    return;
  }
  const elementById = document.getElementById("update-banner-btn");
  const elementById2 = document.getElementById("update-banner-sub");
  elementById2?.classList?.remove?.("is-error");
  elementById?.classList?.remove?.("is-download");
  _setBtnContent(elementById, true, autoUpdateText("buttons.updating"));
  if (elementById) {
    elementById.disabled = true;
  }
  try {
    const updateFromServer = await applyUpdateFromServer();
    if (updateFromServer.success) {
      _setBtnContent(elementById, true, autoUpdateText("buttons.restartingWait"));
      const _0xafdc36 = Date.now() + 30000;
      const _0x44f0b8 = async () => {
        if (Date.now() > _0xafdc36) {
          location.reload();
          return;
        }
        try {
          const _0x1129b8 = await pingUpdateCheckFromServer();
          if (_0x1129b8) {
            location.reload();
            return;
          }
        } catch (error_4a6e91) {}
        setTimeout(_0x44f0b8, 800);
      };
      setTimeout(_0x44f0b8, 2000);
      return;
    }
    _setProgramUpdateFallback(_0x5906ca, autoUpdateText("errors.hotApplyFailed", {
      error: updateFromServer.error || autoUpdateText("errors.unknownProgramUpdate")
    }));
  } catch (error_1de8a8) {
    _setProgramUpdateFallback(_0x5906ca, autoUpdateText("errors.networkProgramUpdate"));
  }
}
async function _checkUpdate() {
  if (desktopBridge.isElectron || _desktopUpdaterActive) {
    return;
  }
  try {
    const _0x2480a8 = await checkUpdateFromServer();
    if (_0x2480a8?.hasUpdate) {
      _showBanner(_0x2480a8);
    }
  } catch (error_33c155) {}
}
function _normalizeDesktopUpdateInfo(_0x5c00b5) {
  const _0x5dcf1f = _0x5c00b5 && typeof _0x5c00b5 === "object" ? _0x5c00b5 : {};
  return {
    version: String(_0x5dcf1f.version || "").trim(),
    releaseDate: _0x5dcf1f.releaseDate || "",
    releaseNotes: String(_0x5dcf1f.releaseNotes || "").trim(),
    previewVideoUrl: String(_0x5dcf1f.previewVideoUrl || _0x5dcf1f.preview_video_url || "").trim()
  };
}
function _formatDesktopRemoteVersion(_0xd9a678) {
  const _0x52bfbc = String(_0xd9a678 || "").trim();
  if (!_0x52bfbc || _0x52bfbc === autoUpdateText("versions.newVersion")) {
    return autoUpdateText("versions.newVersion");
  }
  if (_0x52bfbc.startsWith("V")) {
    return _0x52bfbc;
  } else {
    return "V" + _0x52bfbc;
  }
}
function _getPageLocalVersion() {
  const _0x495027 = document.querySelector("meta[name=\"app-version\"]")?.getAttribute("content");
  return String(_0x495027 || "").trim();
}
function _isRemoteVersionNewer(_0x91265d, _0x352ff5, _0x28931b = false) {
  const _0x3ca5e8 = _0x3dd4a1 => String(_0x3dd4a1 || "").replace(/^[vV]/, "").match(/\d+/g)?.map(Number) || [];
  const _0x4c9175 = _0x3ca5e8(_0x91265d);
  const _0x5a2326 = _0x3ca5e8(_0x352ff5);
  if (!_0x4c9175.length || !_0x5a2326.length) {
    return Boolean(_0x28931b);
  }
  const _0x1e9907 = Math.max(_0x4c9175.length, _0x5a2326.length);
  for (let _0x40e5f7 = 0; _0x40e5f7 < _0x1e9907; _0x40e5f7 += 1) {
    const _0x11f32c = _0x4c9175[_0x40e5f7] || 0;
    const _0x20f443 = _0x5a2326[_0x40e5f7] || 0;
    if (_0x20f443 !== _0x11f32c) {
      return _0x20f443 > _0x11f32c;
    }
  }
  return false;
}
async function _getDesktopLocalVersion() {
  try {
    const appVersion = await desktopBridge.app.getAppVersion();
    if (appVersion) {
      return "V" + appVersion;
    } else {
      return autoUpdateText("versions.unknownVersion");
    }
  } catch (error_46999f) {
    return autoUpdateText("versions.unknownVersion");
  }
}
async function _showManualUpdateResult(_0x2099a5 = {}, _0x381e30 = "") {
  const _0x113b83 = _0x2099a5 && typeof _0x2099a5 === "object" ? _0x2099a5 : {};
  const _0x17f900 = _normalizeDesktopUpdateInfo(_0x113b83);
  const localVersion = _getPageLocalVersion() || _0x113b83.localVersion || (await _getDesktopLocalVersion());
  const remoteVersion = _0x113b83.remoteVersion || (_0x17f900.version ? _formatDesktopRemoteVersion(_0x17f900.version) : autoUpdateText("versions.unknownVersion"));
  _showBanner({
    ..._0x113b83,
    hasUpdate: false,
    previewOnly: false,
    localVersion: localVersion,
    remoteVersion: remoteVersion,
    pubDate: _0x113b83.pubDate || _0x17f900.releaseDate || "",
    subtitleText: _0x381e30 || _0x113b83.subtitleText || autoUpdateText("toasts.alreadyLatest"),
    notes: _0x113b83.notes || _0x17f900.releaseNotes || "",
    canHotApply: false
  }, {
    replace: true,
    ignoreDismissed: true
  });
}
async function _showDesktopUpdateBanner(_0x1dad62, _0x2884aa = {}) {
  const _0x150489 = ++_desktopBannerRequestSequence;
  const _0x5cada6 = _normalizeDesktopUpdateInfo(_0x2884aa.info || _desktopUpdateInfo);
  if (_0x5cada6.version) {
    _desktopUpdateInfo = _0x5cada6;
  }
  const version = _0x5cada6.version || autoUpdateText("versions.newVersion");
  const _0x441fc4 = await _getDesktopLocalVersion();
  if (_0x150489 !== _desktopBannerRequestSequence) {
    return;
  }
  const _0x3ae87b = _formatDesktopRemoteVersion(version);
  const releaseNotes = _0x5cada6.releaseNotes || autoUpdateText("desktop.downloadedNotes");
  const _0x4fa493 = _0x1dad62 === "downloaded";
  const _0x32cafb = _0x1dad62 === "downloading";
  const _0x45573e = _0x1dad62 === "retrying";
  const _0x5edf94 = Number(_0x2884aa.percent || 0);
  const _0x5a8085 = _0x45573e ? autoUpdateText("progress.retrying", {
    count: Number(_0x2884aa.retryCount || 0)
  }) : autoUpdateText("progress.downloading", {
    percent: _formatPercent(_0x5edf94)
  });
  _showBanner({
    hasUpdate: true,
    localVersion: _0x441fc4,
    remoteVersion: _0x3ae87b,
    pubDate: _0x5cada6.releaseDate || "",
    subtitleText: _0x4fa493 ? autoUpdateText("desktop.subtitleDownloaded", {
      localVersion: _0x441fc4,
      remoteVersion: _0x3ae87b
    }) : _0x32cafb || _0x45573e ? autoUpdateText("desktop.subtitleDownloading", {
      localVersion: _0x441fc4,
      remoteVersion: _0x3ae87b
    }) : autoUpdateText("desktop.subtitleAvailable", {
      localVersion: _0x441fc4,
      remoteVersion: _0x3ae87b
    }),
    notes: releaseNotes,
    previewVideoUrl: _0x4fa493 ? "" : _0x5cada6.previewVideoUrl,
    canHotApply: false,
    startDesktopDownload: !_0x4fa493 && !_0x32cafb && !_0x45573e,
    installDownloadedUpdate: _0x4fa493,
    showProgress: _0x32cafb || _0x45573e,
    hideNotes: _0x4fa493,
    progressPercent: _0x5edf94,
    progressText: _0x5a8085,
    cancelText: _0x4fa493 ? autoUpdateText("buttons.later") : autoUpdateText("buttons.cancel"),
    cancelAction: _0x32cafb || _0x45573e ? _cancelDesktopUpdateDownload : null,
    closeAction: _0x32cafb || _0x45573e ? _cancelDesktopUpdateDownload : null,
    disableSkip: true,
    hideSubtitle: false
  }, {
    replace: true,
    ignoreDismissed: true
  });
}
async function _showDesktopDownloadFailedBanner(_0x3cefe9 = {}) {
  const _0x5778c6 = ++_desktopBannerRequestSequence;
  const _0x2d475e = _normalizeDesktopUpdateInfo(_0x3cefe9.info || _desktopUpdateInfo);
  if (_0x2d475e.version) {
    _desktopUpdateInfo = _0x2d475e;
  }
  const version = _0x2d475e.version || autoUpdateText("versions.newVersion");
  const _0x2c1e16 = await _getDesktopLocalVersion();
  if (_0x5778c6 !== _desktopBannerRequestSequence) {
    return;
  }
  const _0x53c902 = _formatDesktopRemoteVersion(version);
  const _0x5d328e = Number(_0x3cefe9.retryCount || 0);
  const _0x4c7b92 = Number(_0x3cefe9.maxRetries || 0);
  const _0x3849dd = autoUpdateText("desktop.downloadFailedMessage");
  _showBanner({
    hasUpdate: true,
    localVersion: _0x2c1e16,
    remoteVersion: _0x53c902,
    pubDate: _0x2d475e.releaseDate || "",
    subtitleText: _0x4c7b92 ? autoUpdateText("desktop.downloadFailedWithRetries", {
      message: _0x3849dd,
      retryCount: _0x5d328e,
      maxRetries: _0x4c7b92
    }) : _0x3849dd,
    notes: _0x2d475e.releaseNotes || autoUpdateText("desktop.downloadFailedNotes"),
    previewVideoUrl: "",
    canHotApply: false,
    retryDesktopDownload: true,
    showProgress: false,
    hideNotes: true,
    cancelText: autoUpdateText("buttons.later"),
    disableSkip: true,
    hideSubtitle: false
  }, {
    replace: true,
    ignoreDismissed: true
  });
}
function _desktopEventFromState(_0x34bca1 = {}) {
  if (_0x34bca1.latestEvent) {
    return _0x34bca1.latestEvent;
  }
  if (!_0x34bca1.state || _0x34bca1.state === "idle") {
    return null;
  }
  const _0x38d7fc = {
    checking: "checking",
    available: "available",
    downloading: "download-started",
    downloaded: "downloaded",
    error: "download-failed",
    installing: "installing"
  };
  const _0x5d2c62 = _0x38d7fc[_0x34bca1.state];
  if (!_0x5d2c62) {
    return null;
  }
  return {
    type: _0x5d2c62,
    state: _0x34bca1.state,
    info: _0x34bca1.latestInfo || null,
    retryCount: _0x34bca1.retryCount || 0,
    maxRetries: _0x34bca1.maxRetries || 0
  };
}
function _handleDesktopUpdaterEvent(_0x88a41a) {
  if (!_0x88a41a || typeof _0x88a41a !== "object") {
    return;
  }
  if (_0x88a41a.type === "checking") {
    _desktopBannerRequestSequence += 1;
    _startupBannerQueue.clear();
    _desktopUpdaterActive = true;
    return;
  }
  if (_0x88a41a.type === "available") {
    _desktopUpdaterActive = true;
    _startupAutomaticToastQueue.clear();
    _showDesktopUpdateBanner("available", _0x88a41a);
    return;
  }
  if (_0x88a41a.type === "download-started") {
    _desktopBannerRequestSequence += 1;
    _desktopUpdaterActive = true;
    if (_setDesktopDownloadInPlace(_0x88a41a)) {
      return;
    }
    _showDesktopUpdateBanner("downloading", _0x88a41a);
    return;
  }
  if (_0x88a41a.type === "download-retry") {
    _desktopBannerRequestSequence += 1;
    _desktopUpdaterActive = true;
    if (_setDesktopDownloadInPlace(_0x88a41a, {
      retrying: true
    })) {
      return;
    }
    _showDesktopUpdateBanner("retrying", _0x88a41a);
    return;
  }
  if (_0x88a41a.type === "download-progress") {
    _desktopBannerRequestSequence += 1;
    _desktopUpdaterActive = true;
    if (!document.getElementById("update-banner-progress")) {
      _showDesktopUpdateBanner("downloading", _0x88a41a);
      return;
    }
    _setUpdateProgress(_0x88a41a.percent, autoUpdateText("progress.downloading", {
      percent: _formatPercent(_0x88a41a.percent)
    }));
    return;
  }
  if (_0x88a41a.type === "downloaded") {
    _desktopUpdaterActive = true;
    if (_desktopInstallAfterDownload) {
      _desktopBannerRequestSequence += 1;
      _desktopInstallAfterDownload = false;
      const elementById = document.getElementById("update-banner-btn");
      const elementById2 = document.getElementById("update-banner-sub");
      if (elementById2) {
        elementById2.classList.remove("is-error");
        elementById2.textContent = autoUpdateText("status.downloadedRestarting");
      }
      _setBtnContent(elementById, true, autoUpdateText("buttons.restartingInstall"));
      if (elementById) {
        elementById.disabled = true;
      }
      _installDownloadedDesktopUpdate(elementById);
      return;
    }
    _showDesktopUpdateBanner("downloaded", _0x88a41a);
    return;
  }
  if (_0x88a41a.type === "download-failed") {
    _desktopUpdaterActive = true;
    _desktopInstallAfterDownload = false;
    _showDesktopDownloadFailedBanner(_0x88a41a);
    return;
  }
  if (_0x88a41a.type === "download-cancelled") {
    _desktopBannerRequestSequence += 1;
    _desktopUpdaterActive = true;
    _desktopInstallAfterDownload = false;
    _removeBanner();
    return;
  }
  if (_0x88a41a.type === "not-available") {
    _desktopBannerRequestSequence += 1;
    _startupBannerQueue.clear();
    _desktopUpdaterActive = false;
    _startupAutomaticToastQueue.clear();
    if (_0x88a41a.manual) {
      _showManualUpdateResult(_0x88a41a.info, autoUpdateText("toasts.alreadyLatest"));
    }
    return;
  }
  if (_0x88a41a.type === "installing") {
    _desktopBannerRequestSequence += 1;
    _desktopUpdaterActive = true;
    window.showToast?.(autoUpdateText("toasts.installing"));
    return;
  }
  if (_0x88a41a.type === "error") {
    if (_0x88a41a.skipped) {
      return;
    }
    _desktopBannerRequestSequence += 1;
    _startupBannerQueue.clear();
    _desktopInstallAfterDownload = false;
    const _0x2b34ff = autoUpdateText("toasts.updateFailed");
    if (_0x88a41a.manual) {
      _showManualUpdateResult(_0x88a41a.info, _0x2b34ff);
      return;
    }
    _showAutomaticUpdateToast(_0x2b34ff);
  }
}
function _showAutomaticUpdateToast(_0x3052aa) {
  const _0x2487c7 = () => window.showToast?.(_0x3052aa);
  if (isStartupVisualComplete()) {
    _0x2487c7();
    return;
  }
  if (_startupAutomaticToastQueue.defer(_0x2487c7)) {
    return;
  }
  waitForStartupVisualComplete().then(_0x2487c7);
}
function _bindDesktopUpdaterEvents() {
  const app = desktopBridge.app;
  if (!app.isAvailable() || _desktopUpdateUnsubscribe) {
    return;
  }
  _desktopUpdateUnsubscribe = app.onUpdaterEvent(_handleDesktopUpdaterEvent);
  app.getUpdateState().then(_0x135359 => {
    const _0x135bb1 = _desktopEventFromState(_0x135359);
    if (_0x135bb1) {
      _handleDesktopUpdaterEvent(_0x135bb1);
    }
  }).catch(() => {});
}
export function initAutoUpdate() {
  _bindDesktopUpdaterEvents();
  setTimeout(_checkUpdate, 5000);
  setTimeout(_checkUpdate, 20000);
  setInterval(_checkUpdate, CHECK_INTERVAL);
}
export async function showManualUpdateCheck() {
  window.showToast?.(autoUpdateText("toasts.checkingUpdate"));
  let _0x2581ef = false;
  if (desktopBridge.app.isAvailable()) {
    try {
      const _0x165297 = await desktopBridge.app.checkForUpdates();
      const _0x20ad5e = _0x165297?.skipped === true && _0x165297?.reason === "not-packaged";
      _0x2581ef = _0x20ad5e;
      if (!_0x20ad5e) {
        if (_0x165297?.state === "idle" && !document.getElementById("update-banner")) {
          await _showManualUpdateResult({}, autoUpdateText("toasts.alreadyLatest"));
        }
        return;
      }
    } catch (error_4e739a) {
      await _showManualUpdateResult({}, autoUpdateText("toasts.desktopCheckFailed"));
      return;
    }
  }
  try {
    let _0x2e1a12 = await checkUpdateFromServer({
      force: true,
      includeCurrent: true
    });
    if (!_0x2e1a12?.remoteVersion && !_0x2e1a12?.notes && !_0x2e1a12?.releaseUrl) {
      try {
        const _0x347cbb = await checkLocalUpdatePreviewFromServer();
        if (_0x347cbb?.remoteVersion || _0x347cbb?.notes || _0x347cbb?.releaseUrl) {
          _0x2e1a12 = _0x347cbb;
        }
      } catch (error_457b6f) {}
    }
    if (_0x2e1a12?.remoteVersion || _0x2e1a12?.notes || _0x2e1a12?.releaseUrl) {
      const localVersion = _getPageLocalVersion() || _0x2e1a12.localVersion;
      const _0x48653c = _isRemoteVersionNewer(localVersion, _0x2e1a12.remoteVersion, _0x2e1a12.hasUpdate === true);
      const _0x9066b5 = {
        ..._0x2e1a12,
        hasUpdate: _0x48653c,
        previewOnly: false,
        localVersion: localVersion,
        desktopUpdaterUnavailable: _0x2581ef
      };
      if (_0x48653c) {
        _showBanner(_0x9066b5, {
          replace: true,
          ignoreDismissed: true
        });
      } else {
        await _showManualUpdateResult(_0x9066b5, autoUpdateText("toasts.alreadyLatest"));
      }
      return;
    }
    await _showManualUpdateResult(_0x2e1a12, autoUpdateText("toasts.noRemoteInfo"));
  } catch (error_54e170) {
    await _showManualUpdateResult({}, autoUpdateText("toasts.remoteCheckFailed"));
  }
}
export async function showLocalUpdatePreview() {
  try {
    window.showToast?.(autoUpdateText("toasts.generatingPreview"));
    const _0x3e9945 = await checkLocalUpdatePreviewFromServer();
    if (_0x3e9945?.previewOnly && (_0x3e9945?.remoteVersion || _0x3e9945?.notes)) {
      _showBanner(_0x3e9945, {
        replace: true,
        ignoreDismissed: true
      });
      return;
    }
    window.showToast?.(autoUpdateText("toasts.noLocalPreview"));
  } catch (error_54b981) {
    window.showToast?.(autoUpdateText("toasts.localPreviewFailed"));
  }
}
export function showTutorialVideoPanel(_0xd02460, _0xd5232b = []) {
  const _0x529ac5 = Array.isArray(_0xd02460) ? _0xd02460 : [{
    title: autoUpdateText("tutorial.defaultTitle"),
    url: _0xd02460
  }];
  const _0x362228 = _formatBannerVersion(_getPageLocalVersion());
  const _0x3d4869 = _0x362228 ? autoUpdateText("tutorial.versionedTitle", {
    version: _0x362228
  }) : autoUpdateText("tutorial.title");
  _showBanner({
    previewOnly: true,
    hasUpdate: false,
    localVersion: "",
    remoteVersion: _0x3d4869,
    titleText: _0x3d4869,
    subtitleText: autoUpdateText("tutorial.subtitle"),
    notes: "",
    tutorialLinks: _0xd5232b,
    tutorialVideos: _0x529ac5,
    canHotApply: false,
    hideNotes: true,
    hideCancelButton: true,
    previewCloseText: autoUpdateText("buttons.close")
  }, {
    replace: true,
    ignoreDismissed: true
  });
}
