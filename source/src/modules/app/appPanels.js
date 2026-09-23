import { showManualUpdateCheck, showTutorialVideoPanel } from "../AutoUpdate.js";
import { t } from "../../i18n/index.js";
import { initEmptyCanvasShortcuts } from "../canvasShortcuts/emptyCanvasShortcuts.js";
import { initEmptyCanvasOnboarding } from "../canvasOnboarding/emptyCanvasOnboarding.js";
import { beginModalInteraction } from "../../services/modalInteractionScope.js";
import { isLocalUnrestricted, LOCAL_UNRESTRICTED_MODE } from "../localEntitlements.js";
export function isSubscriptionAuthorizationClearAvailable(_0x926bf = globalThis.window) {
  const _0x547157 = Boolean(_0x926bf?.AI_CANVAS_IS_DEV_BUILD || _0x926bf?.LOCAL_DEV_BUILD);
  return _0x547157 && _0x926bf?.DEV_MODE === true;
}
export function resolveSubscriptionStatusMessageKey(response_131a66 = {}) {
  if (response_131a66.loading) {
    return "settings.subscription.loading";
  }
  if (String(response_131a66.status || "").toLowerCase() === "active") {
    if (response_131a66.authorizationTier === "annual-vip") {
      return "settings.subscription.annualVipAuthorization";
    } else {
      return "settings.subscription.vipAuthorization";
    }
  }
  if (response_131a66.status === "expired") {
    return "settings.subscription.expired";
  }
  return "settings.subscription.inactive";
}
const PINNED_TUTORIAL_VIDEO = Object.freeze({
  titleKey: "appPanels.tutorial.usage",
  url: "https://www.bilibili.com/video/BV1RX5z6gEXq/"
});
const PINNED_TUTORIAL_LINK = Object.freeze({
  titleKey: "appPanels.tutorial.apiOnboarding",
  url: "https://i1etb6xynr.feishu.cn/wiki/Q9fdwIl99iqi4LkkKbQcTpvznQ2?from=from_copylink"
});
const TUTORIAL_VIDEO_ENTRIES = Object.freeze([{
  titleKey: "appPanels.tutorial.storyStudio",
  url: "https://www.bilibili.com/video/BV1stKM6mEXT/"
}, {
  titleKey: "appPanels.tutorial.replacementStudioFullTutorial",
  url: "https://www.bilibili.com/video/BV1xouC64Eux/"
}, {
  titleKey: "appPanels.tutorial.hailuoH3CharacterReplacement",
  url: "https://www.bilibili.com/video/BV1cPhc6EEa1/"
}, {
  titleKey: "appPanels.tutorial.minimaxH3MultiPersonLipSync",
  url: "https://www.bilibili.com/video/BV1XzbJ6EEPK"
}, {
  titleKey: "appPanels.tutorial.minimaxH3AudioDrivenGeneration",
  url: "https://www.bilibili.com/video/BV1ecbG6wE85/"
}, {
  titleKey: "appPanels.tutorial.fullAudioReferenceVideoGeneration",
  url: "https://www.bilibili.com/video/BV16wMe6EE3m"
}, {
  titleKey: "appPanels.tutorial.rhAiAppComfyUiIntegration",
  url: "https://www.bilibili.com/video/BV1VqT764E7d"
}, {
  titleKey: "appPanels.tutorial.scail2VoiceStudioFilmRemix",
  url: "https://www.bilibili.com/video/BV1nX7n6uEbi/"
}, {
  titleKey: "appPanels.tutorial.seedanceLineCamera",
  url: "https://www.bilibili.com/video/BV1ZzjL6UEoA/"
}, {
  titleKey: "appPanels.tutorial.scail2FullReview",
  url: "https://www.bilibili.com/video/BV16DJH6jEmk/"
}, {
  titleKey: "appPanels.tutorial.bernini",
  url: "https://www.bilibili.com/video/BV1TwEb6gEsC"
}, {
  titleKey: "appPanels.tutorial.latest",
  url: "https://www.bilibili.com/video/BV17soQB7EwB"
}, {
  titleKey: "appPanels.tutorial.characterReplacement",
  url: "https://www.bilibili.com/video/BV1YEDKBwEz7"
}, {
  titleKey: "appPanels.tutorial.panorama",
  url: "https://www.bilibili.com/video/BV1FqdyBwEGx"
}]);
function createTutorialVideo(_0x4d36ec) {
  return {
    title: t(_0x4d36ec.titleKey),
    url: _0x4d36ec.url
  };
}
function createTutorialLink(_0x193393) {
  return {
    title: t(_0x193393.titleKey),
    url: _0x193393.url
  };
}
export function createAppPanels({
  store: _0x21d5ae,
  setTextWithLineBreaks: _0x3cdf9e,
  executeCommand: _0x1d44bb,
  focusNodes: _0x11044e,
  commit: _0xefa12d,
  getNodeDefaultSize: _0x4661c9,
  createDefaultSubscriptionState: _0x140cb4,
  isModelAllowed: _0x28c66b,
  isSubscriptionActive: _0x457258,
  isActivationRequestAccepted: _0x1faf2f,
  normalizeSubscriptionPayload: _0x53e6cc,
  ensureInstallId: _0x3c56a4,
  pullSubscriptionState: _0x4a0bc0,
  submitCdkey: _0x4572a9,
  clearSubscriptionAuthorization: _0x4c6f58,
  DEFAULT_VIP_GATE_MODEL_ID: _0x7548b,
  ensureDeviceId: _0x2bc955,
  modelCatalogService: _0x536d19,
  refreshManifestModelNodeUis: _0x5c4991,
  subscriptionIdentityTimeoutMs = 15000
} = {}) {
  document.body?.classList.toggle("local-unrestricted-mode", LOCAL_UNRESTRICTED_MODE);
  const _0x19d012 = "https://api.ashuoai.com/static/contact/wechat.png";
  const _0x5d12d8 = "yumengashuo";
  const _0xe959fb = "https://api.ashuoai.com/static/contact/fankui.jpg";
  function _0x710313(_0x5b2259) {
    const _0x235bf1 = String(_0x5b2259 || "").trim();
    if (!_0x235bf1) {
      return "";
    }
    if (/^https?:\/\//i.test(_0x235bf1)) {
      return _0x235bf1;
    }
    if (_0x235bf1.startsWith("/")) {
      return _0x235bf1;
    }
    return "";
  }
  function _0x148a37() {
    return [PINNED_TUTORIAL_VIDEO, ...TUTORIAL_VIDEO_ENTRIES].map(createTutorialVideo);
  }
  function _0x1699d9() {
    return [PINNED_TUTORIAL_LINK].map(createTutorialLink);
  }
  function _0x543662() {
    const elementById = document.getElementById("subStatusText");
    const elementById2 = document.getElementById("subExpireText");
    const elementById3 = document.getElementById("subscriptionCdkeyInput");
    const elementById4 = document.getElementById("btnSubscriptionActivate");
    const elementById5 = document.getElementById("btnSubscriptionClearAuthorization");
    const elementById6 = document.getElementById("subscriptionContactLink");
    const elementById7 = document.getElementById("subscriptionContactReveal");
    const elementById8 = document.getElementById("subscriptionContactWechat");
    const _0x1574f2 = [0, 500, 1200, 2500, 4000];
    const _0x5c586c = 700;
    const _0x2f8b44 = Math.max(1, Number(subscriptionIdentityTimeoutMs) || 15000);
    let _0x2fc643 = 0;
    let _0x45c78c = 0;
    let _0x571e02 = false;
    let _0x5c407c = false;
    function _0x3912d5(_0xd79955 = "") {
      return t("settings.subscription.contact", {}, _0xd79955 ? {
        locale: _0xd79955
      } : {});
    }
    function _0x1fe683(_0x1dbbc5) {
      const _0xa9b2f4 = String(_0x1dbbc5 || "").trim();
      if (!_0xa9b2f4) {
        return true;
      }
      return _0xa9b2f4 === _0x3912d5("zh-CN") || _0xa9b2f4 === _0x3912d5("en-US");
    }
    function _0x3a8a89(_0x24a8c2) {
      const _0x451d5e = String(_0x24a8c2 || "").trim();
      if (_0x1fe683(_0x451d5e)) {
        return _0x3912d5();
      } else {
        return _0x451d5e;
      }
    }
    function _0x44b758(_0x32f697) {
      return String(_0x32f697 ?? "").replace(/[&<>"']/g, _0x2e8087 => {
        switch (_0x2e8087) {
          case "&":
            return "&amp;";
          case "<":
            return "&lt;";
          case ">":
            return "&gt;";
          case "\"":
            return "&quot;";
          case "'":
            return "&#39;";
          default:
            return _0x2e8087;
        }
      });
    }
    function _0x22b481(_0x37458a) {
      const _0x76f3da = Number(_0x37458a);
      if (!Number.isFinite(_0x76f3da) || _0x76f3da <= 0) {
        return "-";
      }
      try {
        return new Date(_0x76f3da * 1000).toLocaleString();
      } catch {
        return "-";
      }
    }
    function _0x445a33(element_2cd8f8, _0x24fc7e, _0x4b3f3e = true) {
      if (!element_2cd8f8) {
        return;
      }
      element_2cd8f8.replaceChildren();
      if (!_0x24fc7e) {
        element_2cd8f8.hidden = true;
        return;
      }
      element_2cd8f8.hidden = !_0x4b3f3e;
      const element = document.createElement("span");
      element.className = "settings-contact-label";
      element.textContent = t("settings.subscription.contactInfo.wechatLabel");
      const element2 = document.createElement("input");
      element2.type = "text";
      element2.className = "settings-contact-copy";
      element2.value = _0x24fc7e;
      element2.readOnly = true;
      element2.setAttribute("aria-label", t("settings.subscription.contactInfo.wechatAria"));
      element2.addEventListener("focus", () => element2.select());
      element2.addEventListener("click", () => {
        element2.focus();
        element2.select();
      });
      element_2cd8f8.append(element, element2);
    }
    function _0x5090ff(element_1515f7, _0x310996, _0x2e3203) {
      if (!element_1515f7) {
        return;
      }
      element_1515f7.replaceChildren();
      element_1515f7.classList.toggle("has-contact-image", !!_0x310996);
      if (!_0x310996) {
        if (_0x2e3203) {
          return;
        }
        const element = document.createElement("span");
        element.className = "settings-contact-fallback";
        element.textContent = t("settings.subscription.contactInfo.qrNotConfigured");
        element_1515f7.appendChild(element);
        return;
      }
      const element = document.createElement("img");
      element.className = "settings-contact-qr";
      element.alt = t("settings.subscription.contactInfo.qrAlt");
      element.loading = "lazy";
      element.decoding = "async";
      element.referrerPolicy = "no-referrer";
      element.src = _0x310996;
      element.addEventListener("error", () => {
        element.hidden = true;
        const element2 = document.createElement("div");
        element2.className = "settings-contact-hint";
        element2.textContent = t("settings.subscription.contactInfo.qrLoadFailed");
        element_1515f7.appendChild(element2);
        element_1515f7.classList.add("has-contact-error");
      });
      element_1515f7.appendChild(element);
    }
    function _0x1d0a65(_0x5a7e1b, element_25f46f, _0x401062, _0x300fea = "", _0x138a72 = "", _0x57ecff = null) {
      if (!_0x5a7e1b) {
        return;
      }
      _0x5a7e1b.textContent = _0x3a8a89(_0x401062);
      const _0x55e64c = _0x710313(_0x300fea || _0x19d012);
      const _0xc6c1b4 = String(_0x138a72 || _0x5d12d8).trim();
      if (_0x57ecff) {
        _0x445a33(_0x57ecff, _0xc6c1b4, _0x57ecff.hidden === false);
      }
      _0x5090ff(element_25f46f, _0x55e64c, !!_0xc6c1b4);
      if (!_0x57ecff && element_25f46f && _0xc6c1b4) {
        const element = document.createElement("div");
        element.className = "settings-contact-wechat";
        element_25f46f.appendChild(element);
        _0x445a33(element, _0xc6c1b4);
      }
    }
    function _0x581b24(element_284f6e, _0x743734, _0x3a8ce0 = null) {
      if (!element_284f6e || !_0x743734 || element_284f6e.dataset.contactRevealBound === "1") {
        return;
      }
      element_284f6e.dataset.contactRevealBound = "1";
      element_284f6e.addEventListener("click", () => {
        _0x743734.hidden = false;
        if (_0x3a8ce0?.children?.length) {
          _0x3a8ce0.hidden = false;
        }
      });
    }
    function _0xaf88d5(_0x59c49e) {
      const _0x51d924 = _0x59c49e || _0x140cb4();
      if (elementById) {
        elementById.textContent = isLocalUnrestricted(_0x51d924) ? "本地模式 · 应用功能已开放" : t(resolveSubscriptionStatusMessageKey(_0x51d924));
      }
      if (elementById2) {
        elementById2.textContent = isLocalUnrestricted(_0x51d924) ? "" : "" + t("settings.subscription.expirePrefix") + _0x22b481(_0x51d924.expiresAt);
      }
      if (elementById3) elementById3.closest(".settings-section").hidden = isLocalUnrestricted(_0x51d924);
      if (elementById4) elementById4.hidden = isLocalUnrestricted(_0x51d924);
      if (elementById6) elementById6.hidden = isLocalUnrestricted(_0x51d924);
      if (elementById6) {
        _0x1d0a65(elementById6, elementById7, _0x51d924.contactText, _0x51d924.contactUrl || "", _0x51d924.contactWechat || _0x5d12d8, elementById8);
      }
    }
    function _0x21cd68() {
      if (!elementById5) {
        return;
      }
      elementById5.hidden = isLocalUnrestricted(_0x546cfe()) || !isSubscriptionAuthorizationClearAvailable(window);
    }
    function _0x546cfe() {
      return _0x21d5ae.getStateRaw().subscription || _0x140cb4();
    }
    function _0x44f123(_0x693d5c) {
      const _0x3b3806 = _0x53e6cc(_0x693d5c || {});
      if (!_0x457258(_0x3b3806)) {
        return false;
      }
      const _0x17b909 = _0x546cfe();
      _0x21d5ae.setSubscriptionState({
        ..._0x17b909,
        ..._0x3b3806,
        loading: false,
        error: null,
        lastSyncAt: Date.now()
      });
      return true;
    }
    function _0x100552() {
      return !!document.getElementById("subscriptionGateOverlay");
    }
    function _0x467ed4() {
      if (typeof _0x5c4991 !== "function") {
        return;
      }
      const _0x337930 = _0x5c4991();
      if (Array.isArray(_0x337930?.remountedNodeIds) && _0x337930.remountedNodeIds.length > 0) {
        _0x21d5ae.invalidateUi?.();
      }
    }
    async function _0x5cd8fe(_0x534f0f) {
      const _0x30dcba = String(window.__aicDeviceId || globalThis.__aicDeviceId || "").trim();
      const _0x1ceae9 = _0x30dcba || (typeof _0x2bc955 === "function" ? await _0x2bc955(_0x534f0f) : "");
      return {
        installId: String(_0x534f0f || "").trim(),
        deviceId: String(_0x1ceae9 || window.__aicDeviceId || "").trim()
      };
    }
    function _0x259548(_0x5e62d2) {
      let _0x114dcb = null;
      const promise = new Promise((_0x10195e, _0x57b905) => {
        _0x114dcb = setTimeout(() => {
          _0x57b905(new Error(t("settings.subscription.syncFailed")));
        }, _0x2f8b44);
      });
      return Promise.race([Promise.resolve().then(_0x5e62d2), promise]).finally(() => {
        if (_0x114dcb != null) {
          clearTimeout(_0x114dcb);
        }
      });
    }
    function _0x123d65(_0x5c5df0) {
      return _0x536d19?.loadCachedCatalog?.(_0x5c5df0);
    }
    async function _0x1f889b(_0x18328b, _0x28d256, {
      force = false
    } = {}) {
      const _0xc446b3 = await _0x536d19?.sync?.({
        subscriptionState: _0x18328b,
        installId: _0x28d256?.installId,
        deviceId: _0x28d256?.deviceId,
        force: force
      });
      if (_0xc446b3?.status === "updated" || _0xc446b3?.status === "cache-fallback" || _0xc446b3?.status === "unauthorized") {
        _0x467ed4();
      }
      return _0xc446b3;
    }
    async function _0x4acdc1(_0x413f71 = {}) {
      const _0xf0f2dc = ++_0x2fc643;
      const _0x2fdda4 = _0x413f71?.loadModelCatalogCache === true;
      const _0x5ef44e = _0x413f71?.syncModelCatalog === true;
      const _0x3705ff = _0x413f71?.forceModelCatalog === true;
      const _0x327ad2 = _0x546cfe();
      _0x21d5ae.setSubscriptionState({
        ..._0x327ad2,
        loading: true,
        error: null
      });
      let _0x407ba = null;
      let _0x4ad113 = null;
      try {
        const _0x88a1eb = await _0x259548(() => _0x3c56a4());
        if (_0xf0f2dc !== _0x2fc643) {
          return _0x546cfe();
        }
        if (!String(_0x88a1eb || "").trim()) {
          _0x21d5ae.setSubscriptionState({
            loading: false,
            status: "none",
            expiresAt: null,
            error: t("settings.subscription.missingInstallIdSync"),
            lastSyncAt: Date.now()
          });
          _0x536d19?.clear?.();
          _0x467ed4();
          return _0x546cfe();
        }
        _0x407ba = await _0x259548(() => _0x5cd8fe(_0x88a1eb));
        if (_0xf0f2dc !== _0x2fc643) {
          return _0x546cfe();
        }
        _0x4ad113 = _0x2fdda4 ? _0x123d65(_0x407ba) : null;
        if (_0x4ad113?.loaded && _0x457258(_0x4ad113.authorization)) {
          _0x21d5ae.setSubscriptionState({
            ..._0x546cfe(),
            ..._0x4ad113.authorization,
            loading: true,
            error: null
          });
          _0x467ed4();
        }
        const _0x5662dc = _0x546cfe();
        const _0x55f409 = await _0x4a0bc0(_0x88a1eb, _0x407ba?.deviceId);
        if (_0xf0f2dc !== _0x2fc643) {
          return _0x546cfe();
        }
        _0x21d5ae.setSubscriptionState({
          ..._0x55f409,
          expiresAt: _0x55f409?.expiresAt ?? _0x5662dc?.expiresAt ?? null,
          loading: false,
          error: null,
          lastSyncAt: Date.now()
        });
        if (_0x5ef44e) {
          await _0x1f889b(_0x546cfe(), _0x407ba, {
            force: _0x3705ff
          });
        }
        if (!_0x5ef44e && !_0x457258(_0x546cfe())) {
          _0x536d19?.clear?.();
          _0x467ed4();
        }
        return _0x546cfe();
      } catch (error_436def) {
        if (_0xf0f2dc !== _0x2fc643) {
          return _0x546cfe();
        }
        const _0x2615da = _0x2fdda4 && _0x407ba ? _0x536d19?.retainCachedCatalogAfterSubscriptionError?.({
          ..._0x407ba,
          error: error_436def
        }) : null;
        const authorization = _0x2615da?.authorization || _0x4ad113?.authorization || null;
        const _0x101307 = _0x2615da?.status === "cache-fallback" && _0x457258(authorization);
        _0x21d5ae.setSubscriptionState({
          ..._0x327ad2,
          ...(_0x101307 ? authorization : {}),
          status: _0x101307 ? authorization.status : "none",
          expiresAt: _0x101307 ? authorization.expiresAt : null,
          loading: false,
          error: error_436def?.message || t("settings.subscription.syncFailed"),
          lastSyncAt: Date.now()
        });
        if (!_0x101307) {
          _0x536d19?.clear?.();
          _0x467ed4();
        } else {
          _0x467ed4();
        }
        return _0x546cfe();
      }
    }
    async function _0xed65fb(_0x10532f, _0x317e50 = {}) {
      const _0x540e68 = typeof _0x317e50?.onProgress === "function" ? _0x317e50.onProgress : null;
      const _0x41e416 = Array.isArray(_0x317e50?.retryScheduleMs) && _0x317e50.retryScheduleMs.length > 0 ? _0x317e50.retryScheduleMs : _0x1574f2;
      const _0x5540fe = String(_0x10532f || "").trim();
      if (!_0x5540fe) {
        window.showToast?.(t("settings.subscription.enterCdkey"), "warn");
        return false;
      }
      const _0x313920 = await _0x259548(() => _0x3c56a4());
      if (!String(_0x313920 || "").trim()) {
        window.showToast?.(t("settings.subscription.missingInstallIdActivate"), "error");
        return false;
      }
      const _0x2facbc = await _0x259548(() => _0x5cd8fe(_0x313920));
      let _0x138ff = null;
      let _0x1e7eb9 = null;
      for (let _0x1d0695 = 0; _0x1d0695 < 2; _0x1d0695 += 1) {
        try {
          _0x138ff = await _0x4572a9(_0x313920, _0x5540fe, _0x2facbc.deviceId);
          _0x1e7eb9 = null;
          break;
        } catch (error_3f44a1) {
          _0x1e7eb9 = error_3f44a1;
          if (_0x1d0695 >= 1) {
            break;
          }
          await new Promise(_0x34c996 => setTimeout(_0x34c996, _0x5c586c));
        }
      }
      if (_0x1e7eb9) {
        throw _0x1e7eb9;
      }
      if (!_0x1faf2f(_0x138ff)) {
        const message = _0x138ff?.message || t("settings.subscription.activationFailed");
        window.showToast?.(message, "error");
        return false;
      }
      _0x2fc643 += 1;
      if (_0x44f123(_0x138ff)) {
        await _0x1f889b(_0x546cfe(), _0x2facbc, {
          force: true
        });
        window.showToast?.(t("settings.subscription.activated"));
        return true;
      }
      window.showToast?.(t("settings.subscription.submitted"));
      for (let _0x1894ae = 0; _0x1894ae < _0x41e416.length; _0x1894ae += 1) {
        const _0x3c10e4 = _0x41e416[_0x1894ae];
        _0x540e68?.({
          phase: "checking",
          attempt: _0x1894ae + 1,
          total: _0x41e416.length
        });
        if (_0x3c10e4 > 0) {
          await new Promise(_0x3e3c93 => setTimeout(_0x3e3c93, _0x3c10e4));
        }
        const _0x362f09 = await _0x4acdc1({
          syncModelCatalog: true,
          forceModelCatalog: true
        });
        if (_0x457258(_0x362f09)) {
          window.showToast?.(t("settings.subscription.activated"));
          return true;
        }
      }
      const _0x300579 = _0x546cfe();
      const _0x2b5661 = String(_0x300579.error || _0x138ff?.message || "").trim();
      if (_0x2b5661) {
        window.showToast?.(t("settings.subscription.serverNotConfirmed") + " (" + _0x2b5661 + ")", "warning");
      } else {
        window.showToast?.(t("settings.subscription.serverNotConfirmed"), "warning");
      }
      return false;
    }
    async function _0x5d3b19() {
      if (!isSubscriptionAuthorizationClearAvailable(window) || typeof _0x4c6f58 !== "function") {
        return false;
      }
      const _0x38d7c8 = window.confirm?.(t("settings.subscription.clearConfirm"));
      if (_0x38d7c8 === false) {
        return false;
      }
      const textContent = elementById5?.textContent || t("settings.subscription.clearAuthorization");
      if (elementById5) {
        elementById5.disabled = true;
        elementById5.textContent = t("settings.subscription.clearing");
      }
      try {
        await _0x4c6f58();
        _0x2fc643 += 1;
        const _0x48a4e3 = _0x546cfe();
        const _0x52f951 = _0x140cb4();
        _0x21d5ae.setSubscriptionState({
          ..._0x52f951,
          contactText: _0x48a4e3.contactText || _0x52f951.contactText,
          contactUrl: _0x48a4e3.contactUrl || _0x52f951.contactUrl,
          contactWechat: _0x48a4e3.contactWechat || _0x52f951.contactWechat,
          loading: false,
          status: "none",
          expiresAt: null,
          entitledModelKeys: [],
          entitledModelIds: [],
          error: null,
          lastSyncAt: Date.now(),
          deviceId: ""
        });
        _0x536d19?.clear?.();
        _0x467ed4();
        window.showToast?.(t("settings.subscription.clearSuccess"));
        return true;
      } catch (error_2ac5b4) {
        window.showToast?.(error_2ac5b4?.message || t("settings.subscription.clearFailed"), "error");
        return false;
      } finally {
        if (elementById5) {
          elementById5.disabled = false;
          elementById5.textContent = textContent;
        }
      }
    }
    function _0x58c119(_0x5794d2 = _0x7548b, _0x5dd6eb = "", _0x582f36 = null) {
      if (_0x100552()) {
        return;
      }
      const element = document.createElement("div");
      element.id = "subscriptionGateOverlay";
      element.className = "subscription-gate-overlay";
      const _0x201f8c = _0x546cfe();
      element.innerHTML = "\n        <div class=\"subscription-gate-dialog\" role=\"dialog\" aria-modal=\"true\" aria-label=\"" + _0x44b758(t("settings.subscription.gate.aria")) + "\">\n          <div class=\"subscription-gate-title\">" + _0x44b758(t("settings.subscription.gate.title")) + "</div>\n          <div class=\"subscription-gate-desc\">" + _0x44b758(t("settings.subscription.gate.desc")) + "</div>\n          <input type=\"text\" class=\"settings-input\" id=\"gateCdkeyInput\" placeholder=\"" + _0x44b758(t("settings.subscription.gate.cdkeyPlaceholder")) + "\">\n          <div class=\"settings-subscription-contact\">\n            <button type=\"button\" id=\"gateContactLink\" class=\"settings-getkey settings-contact-trigger\"></button>\n            <div id=\"gateContactReveal\" class=\"settings-contact-reveal\" hidden></div>\n          </div>\n          <div class=\"subscription-gate-actions\">\n            <button type=\"button\" class=\"subscription-gate-btn\" id=\"gateCancelBtn\">" + _0x44b758(t("settings.subscription.gate.cancel")) + "</button>\n            <button type=\"button\" class=\"subscription-gate-btn is-primary\" id=\"gateSubmitBtn\">" + _0x44b758(t("settings.subscription.gate.activate")) + "</button>\n          </div>\n        </div>\n      ";
      document.body.appendChild(element);
      let _0x3a9039;
      const _0x1e7373 = () => {
        element.remove();
        _0x3a9039?.();
      };
      _0x3a9039 = beginModalInteraction({
        root: element,
        onClose: _0x1e7373,
        preferredSelector: "#gateCdkeyInput"
      });
      element.addEventListener("click", _0x336f93 => {
        if (_0x336f93.target === element) {
          _0x1e7373();
        }
      });
      element.querySelector("#gateCancelBtn")?.addEventListener("click", _0x1e7373);
      _0x1d0a65(element.querySelector("#gateContactLink"), element.querySelector("#gateContactReveal"), _0x201f8c.contactText, _0x201f8c.contactUrl || "", _0x201f8c.contactWechat || _0x5d12d8);
      _0x581b24(element.querySelector("#gateContactLink"), element.querySelector("#gateContactReveal"));
      const _0x3f7b3a = element.querySelector("#gateSubmitBtn");
      const element_3c385c = element.querySelector("#gateCdkeyInput");
      let _0x1c7b27 = false;
      element.querySelector("#gateSubmitBtn")?.addEventListener("click", async () => {
        if (_0x1c7b27) {
          return;
        }
        _0x1c7b27 = true;
        const textContent = _0x3f7b3a?.textContent || t("settings.subscription.gate.activate");
        if (_0x3f7b3a) {
          _0x3f7b3a.disabled = true;
          _0x3f7b3a.textContent = t("settings.subscription.checking") + " 1/4";
        }
        if (element_3c385c) {
          element_3c385c.disabled = true;
        }
        let _0x28bfb8 = false;
        try {
          _0x28bfb8 = await _0xed65fb(element_3c385c?.value, {
            onProgress: ({
              attempt: _0x55fcd8,
              total: _0x3bf799
            }) => {
              if (!_0x3f7b3a || !_0x3f7b3a.isConnected) {
                return;
              }
              _0x3f7b3a.textContent = t("settings.subscription.checking") + " " + _0x55fcd8 + "/" + _0x3bf799;
            },
            retryScheduleMs: _0x1574f2
          });
        } catch (error_521e93) {
          window.showToast?.(error_521e93?.message || t("settings.subscription.gateFailed"), "error");
          _0x28bfb8 = false;
        }
        if (_0x28bfb8) {
          _0x1e7373();
          if (typeof _0x582f36 === "function") {
            try {
              _0x582f36();
            } catch {}
          }
          return;
        }
        _0x1c7b27 = false;
        if (_0x3f7b3a && _0x3f7b3a.isConnected) {
          _0x3f7b3a.disabled = false;
          _0x3f7b3a.textContent = textContent;
        }
        if (element_3c385c && element_3c385c.isConnected) {
          element_3c385c.disabled = false;
          element_3c385c.focus();
        }
      });
    }
    async function _0x203450(_0x8a9c3 = _0x7548b, _0x18daa2 = "", _0x307a04 = null) {
      const _0x364a70 = _0x546cfe();
      if (isLocalUnrestricted(_0x364a70)) {
        window.showToast?.(String(_0x307a04?.message || _0x307a04?.error || _0x307a04?.recoveryCode || "Provider 当前不可用"), "error");
        return;
      }
      const _0x21cd54 = typeof _0x28c66b === "function" ? _0x28c66b(_0x8a9c3, _0x364a70, _0x18daa2) : _0x457258(_0x364a70);
      if (_0x21cd54) {
        const _0x244c25 = String(_0x307a04?.message || "").trim();
        window.showToast?.(_0x244c25 || t("settings.subscription.activeSyncTip"), "warning");
        try {
          await _0x4acdc1({
            syncModelCatalog: true,
            forceModelCatalog: true
          });
        } catch {}
        return;
      }
      if (_0x100552()) {
        return;
      }
      _0x58c119(_0x8a9c3, _0x18daa2);
    }
    window.openSubscriptionDialog = ({
      modelId = _0x7548b,
      provider = "",
      onSuccess = null
    } = {}) => {
      const _0x3742d2 = _0x546cfe();
      if (isLocalUnrestricted(_0x3742d2)) {
        onSuccess?.();
        return;
      }
      if (typeof _0x28c66b === "function" && _0x28c66b(modelId, _0x3742d2, provider)) {
        return;
      }
      if (_0x100552()) {
        return;
      }
      _0x58c119(modelId, provider, onSuccess);
    };
    window.isModelAllowedBySubscription = (_0x372b49, _0x572f3b = "") => _0x28c66b(_0x372b49, _0x21d5ae.getStateRaw().subscription || {}, _0x572f3b);
    window.getSubscriptionState = () => _0x546cfe();
    window.ensureSubscriptionInstallId = _0x3c56a4;
    window.refreshSubscriptionState = _0x4acdc1;
    window.handleSubscriptionRequired = ({
      modelId = _0x7548b,
      provider = "",
      error = null
    } = {}) => _0x203450(modelId, provider, error);
    if (elementById4) {
      elementById4.addEventListener("click", async () => {
        if (elementById4.disabled) {
          return;
        }
        const textContent = elementById4.textContent || "";
        elementById4.disabled = true;
        elementById4.textContent = t("settings.subscription.checking");
        if (elementById3) {
          elementById3.disabled = true;
        }
        try {
          const _0x3aa168 = await _0xed65fb(elementById3?.value, {
            onProgress: ({
              attempt: _0x1ee646,
              total: _0x3cc528
            }) => {
              elementById4.textContent = t("settings.subscription.checking") + " " + _0x1ee646 + "/" + _0x3cc528;
            }
          });
          if (_0x3aa168 && elementById3) {
            elementById3.value = "";
          }
        } finally {
          elementById4.disabled = false;
          elementById4.textContent = textContent;
          if (elementById3) {
            elementById3.disabled = false;
          }
        }
      });
    }
    if (elementById5) {
      elementById5.addEventListener("click", () => {
        _0x5d3b19();
      });
      _0x21cd68();
      window.addEventListener?.("aicanvas:runtime-info", _0x21cd68);
      window.addEventListener?.("dev-mode-changed", _0x21cd68);
    }
    _0x581b24(elementById6, elementById7, elementById8);
    _0x21d5ae.subscribeSelector(_0x3d2b98 => _0x3d2b98.subscription, _0x13185e => _0xaf88d5(_0x13185e));
    const _0x349a1d = () => {
      const _0x3e185c = Date.now();
      if (_0x571e02 || _0x3e185c - _0x45c78c < 15000) {
        return;
      }
      _0x45c78c = _0x3e185c;
      _0x571e02 = true;
      _0x4acdc1({
        syncModelCatalog: true
      }).catch(() => {}).finally(() => {
        _0x571e02 = false;
      });
    };
    window.addEventListener?.("blur", () => {
      _0x5c407c = true;
    });
    window.addEventListener?.("focus", () => {
      if (!_0x5c407c) {
        return;
      }
      _0x5c407c = false;
      _0x45c78c = 0;
      _0x349a1d();
    });
    window.addEventListener?.("online", _0x349a1d);
    _0x4acdc1({
      loadModelCatalogCache: true,
      syncModelCatalog: true
    });
  }
  function _0x3a1ebe() {
    const elementById = document.getElementById("aiPanel");
    const elementById2 = document.getElementById("aiPanelToggle");
    if (elementById && elementById2) {
      const _0x51065f = "http://www.w3.org/2000/svg";
      function _0x29f731(_0x4d2e18) {
        elementById2.replaceChildren();
        const elementNS = document.createElementNS(_0x51065f, "svg");
        elementNS.setAttribute("width", "14");
        elementNS.setAttribute("height", "14");
        elementNS.setAttribute("viewBox", "0 0 24 24");
        elementNS.setAttribute("fill", "none");
        elementNS.setAttribute("stroke", "currentColor");
        elementNS.setAttribute("stroke-width", "2");
        const elementNS2 = document.createElementNS(_0x51065f, "polyline");
        elementNS2.setAttribute("points", _0x4d2e18 ? "15 18 9 12 15 6" : "9 18 15 12 9 6");
        elementNS.appendChild(elementNS2);
        elementById2.appendChild(elementNS);
      }
      elementById2.addEventListener("click", () => {
        elementById.classList.toggle("collapsed");
        _0x29f731(elementById.classList.contains("collapsed"));
      });
    }
    const elementById3 = document.getElementById("aiTipGot");
    const elementById4 = document.getElementById("aiTipCard");
    if (elementById3 && elementById4) {
      elementById3.addEventListener("click", () => {
        elementById4.style.opacity = "0";
        elementById4.style.maxHeight = "0px";
        setTimeout(() => elementById4.remove(), 320);
      });
    }
    const elementById5 = document.getElementById("aiTextarea");
    if (elementById5) {
      elementById5.addEventListener("input", () => {
        elementById5.style.height = "auto";
        elementById5.style.height = Math.min(elementById5.scrollHeight, 120) + "px";
      });
    }
    const elementById6 = document.getElementById("aiMessages");
    const elementById7 = document.getElementById("aiStartBtn");
    const elementById8 = document.getElementById("aiStartWrap");
    const elementById9 = document.getElementById("aiSend");
    function _0x3d3ab6() {
      return [t("appPanels.aiAssistant.responses.idea"), t("appPanels.aiAssistant.responses.prompt"), t("appPanels.aiAssistant.responses.connect"), t("appPanels.aiAssistant.responses.optimize")];
    }
    function _0xe2c5ff(_0x60b713) {
      if (!elementById6) {
        return;
      }
      const element = document.createElement("div");
      element.className = "ai-msg ai";
      const element2 = document.createElement("div");
      element2.className = "ai-msg-avatar";
      element2.textContent = "A";
      const element3 = document.createElement("div");
      element3.className = "ai-msg-bubble";
      _0x3cdf9e(element3, _0x60b713);
      element.appendChild(element2);
      element.appendChild(element3);
      elementById6.appendChild(element);
      elementById6.scrollTop = elementById6.scrollHeight;
    }
    function _0x149ab1(_0x1e5237) {
      if (!elementById6) {
        return;
      }
      const element = document.createElement("div");
      element.className = "ai-msg user";
      const element2 = document.createElement("div");
      element2.className = "ai-msg-avatar";
      element2.style.background = "var(--indigo)";
      element2.textContent = "U";
      const element3 = document.createElement("div");
      element3.className = "ai-msg-bubble";
      _0x3cdf9e(element3, _0x1e5237);
      element.appendChild(element2);
      element.appendChild(element3);
      elementById6.appendChild(element);
      elementById6.scrollTop = elementById6.scrollHeight;
    }
    function _0x30d2ff() {
      if (!elementById5) {
        return;
      }
      const _0x29c65f = elementById5.value.trim();
      if (!_0x29c65f) {
        return;
      }
      _0x149ab1(_0x29c65f);
      elementById5.value = "";
      elementById5.style.height = "auto";
      if (elementById8) {
        elementById8.style.display = "none";
      }
      const element = document.createElement("div");
      element.className = "ai-msg ai loading";
      const element2 = document.createElement("div");
      element2.className = "ai-msg-avatar";
      element2.textContent = "A";
      const element3 = document.createElement("div");
      element3.className = "ai-msg-bubble";
      for (let _0x3003d1 = 0; _0x3003d1 < 3; _0x3003d1 += 1) {
        const element4 = document.createElement("span");
        element4.className = "dot";
        element3.appendChild(element4);
      }
      element.appendChild(element2);
      element.appendChild(element3);
      elementById6.appendChild(element);
      elementById6.scrollTop = elementById6.scrollHeight;
      setTimeout(() => {
        element.remove();
        const _0xe4df9 = _0x3d3ab6();
        const _0x30e9b0 = _0xe4df9[Math.floor(Math.random() * _0xe4df9.length)];
        _0xe2c5ff(_0x30e9b0);
      }, 1200);
    }
    if (elementById7) {
      elementById7.addEventListener("click", () => {
        if (elementById8) {
          elementById8.style.display = "none";
        }
        _0xe2c5ff(t("appPanels.aiAssistant.greeting"));
        if (elementById5) {
          elementById5.focus();
        }
      });
    }
    if (elementById9) {
      elementById9.addEventListener("click", _0x30d2ff);
    }
    if (elementById5) {
      elementById5.addEventListener("keydown", event => {
        if (event.key === "Enter" && !event.shiftKey) {
          event.preventDefault();
          _0x30d2ff();
        }
      });
    }
  }
  function _0x1b6cf9() {
    initEmptyCanvasShortcuts({
      store: _0x21d5ae,
      executeCommand: _0x1d44bb,
      focusNodes: _0x11044e,
      commit: _0xefa12d,
      getNodeDefaultSize: _0x4661c9
    });
    initEmptyCanvasOnboarding({
      store: _0x21d5ae
    });
  }
  function _0x36c3f6() {
    const elementById = document.getElementById("aboutOverlay");
    const elementById2 = document.getElementById("aboutClose");
    const _0x2bac2f = document.querySelector("meta[name=\"app-version\"]")?.getAttribute("content") || "V0.0.1";
    const elementById3 = document.getElementById("aboutVersion");
    if (elementById3) {
      elementById3.innerText = _0x2bac2f;
    }
    function _0x2c913e() {
      if (elementById) {
        elementById.style.display = "flex";
      }
    }
    function _0x1bf46a() {
      if (elementById) {
        elementById.style.display = "none";
      }
    }
    function _0x169d63() {
      document.getElementById("avatarMenu")?.classList.remove("open");
    }
    document.getElementById("btnAbout")?.addEventListener("click", event_10dc7b => {
      event_10dc7b.stopPropagation();
      _0x169d63();
      _0x2c913e();
    });
    document.getElementById("btnTutorial")?.addEventListener("click", event_1439df => {
      event_1439df.stopPropagation();
      _0x169d63();
      showTutorialVideoPanel(_0x148a37(), _0x1699d9());
    });
    document.getElementById("btnCheckForUpdates")?.addEventListener("click", event_2fcd2f => {
      event_2fcd2f.stopPropagation();
      _0x169d63();
      showManualUpdateCheck();
    });
    document.querySelectorAll("#btnGithubOfficial, #btnFeatureFeedback").forEach(element_157f09 => {
      element_157f09.addEventListener("click", () => {
        _0x169d63();
      });
    });
    elementById2?.addEventListener("click", _0x1bf46a);
    elementById?.addEventListener("click", _0x4eff18 => {
      if (_0x4eff18.target === elementById) {
        _0x1bf46a();
      }
    });
    let _0x159f72 = 0;
    let _0x53fd28 = null;
    elementById3?.addEventListener("click", () => {
      _0x159f72++;
      clearTimeout(_0x53fd28);
      if (_0x159f72 >= 7) {
        _0x159f72 = 0;
        window.DEV_MODE = !window.DEV_MODE;
        document.body.classList.toggle("dev-mode", window.DEV_MODE);
        window.dispatchEvent(new CustomEvent("dev-mode-changed", {
          detail: {
            enabled: window.DEV_MODE
          }
        }));
        _0x1bf46a();
        window.showToast?.(window.DEV_MODE ? t("appPanels.devMode.entered") : t("appPanels.devMode.exited"));
      } else if (_0x159f72 >= 4) {
        window.showToast?.(t("appPanels.devMode.clickHint", {
          count: 7 - _0x159f72,
          action: window.DEV_MODE ? t("appPanels.devMode.exitAction") : t("appPanels.devMode.enterAction")
        }));
      }
      _0x53fd28 = setTimeout(() => {
        _0x159f72 = 0;
      }, 2000);
    });
  }
  function _0x444873() {
    const elementById = document.getElementById("feedbackGroupOverlay");
    const elementById2 = document.getElementById("btnFeedbackGroup");
    const elementById3 = document.getElementById("feedbackGroupClose");
    const elementById4 = document.getElementById("feedbackGroupQrImage");
    const elementById5 = document.getElementById("feedbackGroupQrError");
    function _0x16ef04() {
      document.getElementById("avatarMenu")?.classList.remove("open");
    }
    function _0x12c195() {
      return _0xe959fb;
    }
    function _0x16e2cc() {
      _0x16ef04();
      if (!elementById) {
        return;
      }
      if (elementById5) {
        elementById5.hidden = true;
      }
      if (elementById4) {
        elementById4.hidden = false;
        elementById4.loading = "lazy";
        elementById4.decoding = "async";
        elementById4.referrerPolicy = "no-referrer";
        elementById4.src = _0x12c195();
      }
      elementById.hidden = false;
      elementById3?.focus?.({
        preventScroll: true
      });
    }
    function _0x3ee3c1() {
      if (elementById) {
        elementById.hidden = true;
      }
    }
    elementById2?.addEventListener("click", event_171ac8 => {
      event_171ac8.stopPropagation();
      _0x16e2cc();
    });
    elementById3?.addEventListener("click", _0x3ee3c1);
    elementById?.addEventListener("click", _0x236f4a => {
      if (_0x236f4a.target === elementById) {
        _0x3ee3c1();
      }
    });
    elementById4?.addEventListener("error", () => {
      elementById4.hidden = true;
      if (elementById5) {
        elementById5.hidden = false;
      }
    });
    document.addEventListener("keydown", _0x28e830 => {
      if (_0x28e830.key === "Escape" && elementById && !elementById.hidden) {
        _0x3ee3c1();
      }
    });
  }
  function _0x2d2e89() {
    _0x543662();
    _0x3a1ebe();
    _0x1b6cf9();
    _0x444873();
    _0x36c3f6();
  }
  return {
    init: _0x2d2e89
  };
}
