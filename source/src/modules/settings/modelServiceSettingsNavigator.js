import { onLocaleChange, t } from "../../i18n/index.js";
import { isModelProviderPubliclyListed } from "../../manifests/modelCatalogVisibility.js";
export const MODEL_SERVICE_CATEGORY_IDS = Object.freeze(["all", "text", "image", "video", "audio"]);
const MODEL_SERVICE_CATEGORY_SET = new Set(MODEL_SERVICE_CATEGORY_IDS);
const PROVIDER_STATUS_TONES = Object.freeze(["testing", "success", "partial", "configured", "unconfigured", "deprecated", "danger"]);
const PROVIDER_STATUS_CLASSES = PROVIDER_STATUS_TONES.map(_0x52ba0b => "settings-provider-status--" + _0x52ba0b);
let activeNavigator = null;
export function normalizeModelServiceKinds(_0x2c0f57) {
  const _0x594b1b = Array.isArray(_0x2c0f57) ? _0x2c0f57 : String(_0x2c0f57 || "").split(/[\s,]+/);
  return Array.from(new Set(_0x594b1b.map(_0x3c7349 => String(_0x3c7349 || "").trim().toLowerCase()).filter(_0x527075 => MODEL_SERVICE_CATEGORY_SET.has(_0x527075) && _0x527075 !== "all")));
}
export function modelServiceKindsMatchCategory(_0x12fce4, _0x1f0d40 = "all") {
  const _0x1d533f = String(_0x1f0d40 || "all").trim().toLowerCase();
  if (_0x1d533f === "all") {
    return true;
  }
  return normalizeModelServiceKinds(_0x12fce4).includes(_0x1d533f);
}
export function aggregateModelServiceProviderStatus(_0x54aa1f = []) {
  const _0x2f8421 = _0x54aa1f.map(_0x303515 => ({
    text: String(_0x303515?.text || "").trim(),
    tone: String(_0x303515?.tone || "").trim().toLowerCase()
  })).filter(_0x233071 => _0x233071.text || _0x233071.tone);
  if (!_0x2f8421.length) {
    return {
      text: t("settings.apiInput.readiness.requiredShort"),
      tone: "unconfigured"
    };
  }
  if (_0x2f8421.length === 1) {
    return _0x2f8421[0];
  }
  const _0x458e8a = _0x2f8421.filter(_0x507837 => _0x507837.tone === "success").length;
  if (_0x458e8a === _0x2f8421.length) {
    return {
      text: t("settings.apiInput.catalog.allRoutesReady"),
      tone: "success"
    };
  }
  if (_0x458e8a > 0) {
    return {
      text: t("settings.apiInput.catalog.routesReady", {
        count: _0x458e8a,
        total: _0x2f8421.length
      }),
      tone: "partial"
    };
  }
  const _0x3529a6 = ["testing", "partial", "configured", "danger", "deprecated", "unconfigured"];
  const tone = _0x3529a6.find(_0x49a647 => _0x2f8421.some(_0x4c7e06 => _0x4c7e06.tone === _0x49a647)) || _0x2f8421[0].tone;
  return _0x2f8421.find(_0x207a68 => _0x207a68.tone === tone) || _0x2f8421[0];
}
function readProviderStatusTone(_0x5c4a8f) {
  return PROVIDER_STATUS_TONES.find(_0x45d709 => _0x5c4a8f?.classList?.contains("settings-provider-status--" + _0x45d709)) || "";
}
function readCardStatus(_0x2e73e5) {
  const _0x198260 = Array.from(_0x2e73e5?.querySelectorAll?.(".settings-provider-status") || []).filter(_0x509107 => !_0x509107.hidden && String(_0x509107.textContent || "").trim()).map(_0x231349 => ({
    text: String(_0x231349.textContent || "").trim(),
    tone: readProviderStatusTone(_0x231349)
  }));
  if (_0x198260.length) {
    return aggregateModelServiceProviderStatus(_0x198260);
  } else {
    return null;
  }
}
function getProviderLabel(_0x6bf885, _0x451cae) {
  return String(_0x451cae?.querySelector?.(".settings-card-title")?.textContent || "").trim() || _0x6bf885;
}
function cloneProviderIcon(_0x53a9c3, _0x14c767) {
  const _0x49577f = _0x14c767?.querySelector?.(".settings-card-head");
  const _0x2229fe = _0x49577f?.querySelector?.(".settings-card-icon, .settings-card-badge, svg");
  const element = _0x53a9c3.createElement("span");
  element.className = "model-service-provider-option-icon";
  element.setAttribute("aria-hidden", "true");
  if (_0x2229fe?.cloneNode) {
    const element_42d783 = _0x2229fe.cloneNode(true);
    element_42d783.removeAttribute?.("id");
    element.appendChild(element_42d783);
  }
  return element;
}
function getRouteLabel(_0x23455b, _0x4dfa3c) {
  const _0x540f00 = String(_0x4dfa3c?.dataset?.modelServiceRouteLabelI18n || "").trim();
  if (_0x540f00) {
    return t(_0x540f00);
  }
  if (_0x23455b === "domestic") {
    return t("settings.apiInput.catalog.routeDomestic");
  }
  if (_0x23455b === "international") {
    return t("settings.apiInput.catalog.routeInternational");
  }
  return String(_0x4dfa3c?.querySelector?.(".settings-card-title")?.textContent || "").trim() || _0x23455b;
}
function isCardAvailable(element_5c53f9, _0x1f6c82) {
  if (!element_5c53f9 || element_5c53f9.hidden) {
    return false;
  }
  if (!isModelProviderPubliclyListed(element_5c53f9.dataset?.modelServiceProvider)) {
    return false;
  }
  if (element_5c53f9.classList?.contains("dev-mode-only") && !_0x1f6c82?.body?.classList?.contains("dev-mode")) {
    return false;
  }
  return true;
}
function createProviderGroup(_0x34ec26, _0x1e51a6, _0x5ae2d5, element_189f5a) {
  const element = _0x34ec26.createElement("section");
  element.className = "model-service-provider-detail";
  element.dataset.modelServiceProviderDetail = _0x1e51a6;
  element.hidden = true;
  const map = new Map();
  if (_0x5ae2d5.length > 1) {
    const element2 = _0x34ec26.createElement("div");
    element2.className = "model-service-detail-route-header";
    const element3 = _0x34ec26.createElement("span");
    element3.className = "model-service-detail-route-label";
    element3.dataset.i18n = "settings.apiInput.catalog.routeLabel";
    element3.textContent = t("settings.apiInput.catalog.routeLabel");
    const element4 = _0x34ec26.createElement("div");
    element4.className = "model-service-detail-route-tabs";
    element4.setAttribute("role", "tablist");
    element4.setAttribute("aria-label", t("settings.apiInput.catalog.routeAria"));
    _0x5ae2d5.forEach((element_2caedf, _0x178d58) => {
      const _0x1f9681 = String(element_2caedf.dataset.modelServiceRoute || "").trim() || "route-" + (_0x178d58 + 1);
      const element5 = _0x34ec26.createElement("button");
      element5.type = "button";
      element5.className = "model-service-detail-route-tab";
      element5.dataset.modelServiceRouteTarget = _0x1f9681;
      element5.setAttribute("role", "tab");
      element5.setAttribute("aria-selected", "false");
      const id = element_2caedf.id || "model-service-route-panel-" + _0x1e51a6 + "-" + _0x1f9681;
      const _0x382d4e = id + "-tab";
      element_2caedf.id = id;
      element5.id = _0x382d4e;
      element5.setAttribute("aria-controls", id);
      element_2caedf.setAttribute("role", "tabpanel");
      element_2caedf.setAttribute("aria-labelledby", _0x382d4e);
      const element6 = _0x34ec26.createElement("span");
      element6.className = "model-service-detail-route-name";
      element6.textContent = getRouteLabel(_0x1f9681, element_2caedf);
      const element7 = _0x34ec26.createElement("span");
      element7.className = "settings-provider-status model-service-detail-route-status settings-provider-status--unconfigured";
      element7.textContent = t("settings.apiInput.readiness.requiredShort");
      element5.append(element6, element7);
      element4.appendChild(element5);
      map.set(_0x1f9681, {
        button: element5,
        card: element_2caedf,
        name: element6,
        status: element7
      });
    });
    element2.append(element3, element4);
    element.appendChild(element2);
  }
  const element2 = _0x34ec26.createElement("div");
  element2.className = "model-service-provider-card-stage";
  _0x5ae2d5.forEach(element_43f53d => {
    element_43f53d.classList.add("model-service-provider-card");
    element2.appendChild(element_43f53d);
  });
  element.appendChild(element2);
  element_189f5a.appendChild(element);
  return {
    id: _0x1e51a6,
    cards: _0x5ae2d5,
    kinds: Array.from(new Set(_0x5ae2d5.flatMap(_0x1a3b9e => normalizeModelServiceKinds(_0x1a3b9e.dataset.modelServiceKinds)))),
    wrapper: element,
    routeButtons: map,
    activeRouteId: "",
    button: null,
    buttonName: null
  };
}
function createProviderButton(_0x1d7201, _0x1bd64c, element_68b445) {
  const element_11126c = _0x1bd64c.cards[0];
  const element = _0x1d7201.createElement("button");
  element.type = "button";
  element.className = "model-service-provider-option";
  element.dataset.modelServiceProviderTarget = _0x1bd64c.id;
  element.setAttribute("aria-pressed", "false");
  if (element_11126c.classList?.contains("dev-mode-only")) {
    element.classList.add("dev-mode-only");
  }
  const element2 = _0x1d7201.createElement("span");
  element2.className = "model-service-provider-option-name";
  element2.textContent = getProviderLabel(_0x1bd64c.id, element_11126c);
  element.append(cloneProviderIcon(_0x1d7201, element_11126c), element2);
  element_68b445.appendChild(element);
  _0x1bd64c.button = element;
  _0x1bd64c.buttonName = element2;
}
function createNavigatorController({
  documentObject: _0x30b0ae,
  browserEl: element_4b23d5,
  pickerEl: _0x26c33e,
  detailsEl: _0x24aff7,
  groups: _0x56168d
}) {
  let _0xa6b858 = "all";
  let _0xcf43de = "";
  let _0x15e4b8 = null;
  const _0x551c07 = [];
  const _0x34aa96 = _0x10d752 => _0x10d752.cards.filter(_0x3f7fdd => isCardAvailable(_0x3f7fdd, _0x30b0ae));
  const _0x461c16 = (element_14ccf2, _0x1488a4) => {
    if (!element_14ccf2) {
      return;
    }
    element_14ccf2.textContent = _0x1488a4?.text || t("settings.apiInput.readiness.requiredShort");
    element_14ccf2.classList.remove(...PROVIDER_STATUS_CLASSES);
    element_14ccf2.classList.add("settings-provider-status--" + (_0x1488a4?.tone || "unconfigured"));
  };
  const _0x27db0e = _0x57b753 => {
    const _0x1b24f6 = _0x34aa96(_0x57b753);
    const _0x858204 = _0x1b24f6.map(readCardStatus).filter(Boolean);
    const _0x1b9cf7 = aggregateModelServiceProviderStatus(_0x858204);
    const _0x4a42f0 = String(_0x57b753.buttonName?.textContent || _0x57b753.id).trim();
    const _0x407e8a = String(_0x1b9cf7?.text || "").trim() || t("settings.apiInput.readiness.requiredShort");
    _0x57b753.button.dataset.modelServiceStatus = _0x1b9cf7?.tone || "unconfigured";
    _0x57b753.button.dataset.tooltip = _0x4a42f0 + "：" + _0x407e8a;
    _0x57b753.button.setAttribute("aria-label", _0x4a42f0 + "，" + _0x407e8a);
    _0x57b753.button.classList.toggle("is-verified", _0x1b9cf7?.tone === "success");
    _0x57b753.routeButtons.forEach(({
      card: _0x9b168e,
      status: _0x561e3d
    }) => {
      _0x461c16(_0x561e3d, readCardStatus(_0x9b168e) || {
        text: t("settings.apiInput.readiness.requiredShort"),
        tone: "unconfigured"
      });
    });
  };
  const _0xed3ebc = (_0x409c38, _0x2f2f09 = "") => {
    if (!_0x409c38?.routeButtons?.size) {
      return false;
    }
    const _0x2fcb5c = Array.from(_0x409c38.routeButtons.entries()).filter(([, _0x43f053]) => isCardAvailable(_0x43f053.card, _0x30b0ae));
    const _0x46c9f1 = _0x2fcb5c.find(([_0x1e1418]) => _0x1e1418 === _0x2f2f09) || _0x2fcb5c.find(([_0xc37fec]) => _0xc37fec === _0x409c38.activeRouteId) || _0x2fcb5c[0];
    if (!_0x46c9f1) {
      return false;
    }
    _0x409c38.activeRouteId = _0x46c9f1[0];
    _0x409c38.routeButtons.forEach((_0x50b179, _0x1fee89) => {
      const _0x3430d9 = _0x1fee89 === _0x409c38.activeRouteId;
      const isCardAvailable2 = isCardAvailable(_0x50b179.card, _0x30b0ae);
      _0x50b179.button.hidden = !isCardAvailable2;
      _0x50b179.button.classList.toggle("is-active", _0x3430d9);
      _0x50b179.button.setAttribute("aria-selected", _0x3430d9 ? "true" : "false");
      _0x50b179.card.classList.toggle("is-route-hidden", !_0x3430d9);
      _0x50b179.card.setAttribute("aria-hidden", _0x3430d9 ? "false" : "true");
    });
    return true;
  };
  const _0x457ac3 = _0x52d83b => _0x34aa96(_0x52d83b).length > 0 && modelServiceKindsMatchCategory(_0x52d83b.kinds, _0xa6b858);
  const _0x2325ee = () => _0x56168d.find(_0x131220 => _0x457ac3(_0x131220)) || null;
  const _0x4c002b = (_0x4611e3, _0x253551 = {}) => {
    const _0x180d77 = _0x56168d.find(_0x276649 => _0x276649.id === _0x4611e3);
    if (!_0x180d77 || !_0x34aa96(_0x180d77).length) {
      return false;
    }
    if (!modelServiceKindsMatchCategory(_0x180d77.kinds, _0xa6b858)) {
      _0xeff205("all", {
        preserveProvider: true
      });
    }
    _0xcf43de = _0x180d77.id;
    _0x56168d.forEach(_0x1dcb83 => {
      const _0x299c8b = _0x1dcb83.id === _0xcf43de;
      _0x1dcb83.wrapper.hidden = !_0x299c8b;
      _0x1dcb83.button.classList.toggle("is-active", _0x299c8b);
      _0x1dcb83.button.setAttribute("aria-pressed", _0x299c8b ? "true" : "false");
    });
    _0xed3ebc(_0x180d77, _0x253551.routeId);
    if (_0x253551.focusButton) {
      _0x180d77.button.focus?.();
    }
    return true;
  };
  const _0x2ff0f5 = () => {
    _0x56168d.forEach(_0x3e3b0b => {
      _0x3e3b0b.button.hidden = !_0x457ac3(_0x3e3b0b);
      _0x3e3b0b.routeButtons.forEach(({
        button: _0x33fdbf,
        card: _0x53c234
      }) => {
        _0x33fdbf.hidden = !isCardAvailable(_0x53c234, _0x30b0ae);
      });
      _0x27db0e(_0x3e3b0b);
    });
    if (_0x15e4b8) {
      _0x56168d.forEach(_0x40d96b => {
        const _0x305219 = _0x34aa96(_0x40d96b).filter(_0x11fa16 => _0x15e4b8.has(_0x11fa16));
        _0x40d96b.wrapper.hidden = !_0x305219.length;
        _0x40d96b.cards.forEach(element_25472d => {
          const _0x581e87 = _0x305219.includes(element_25472d);
          element_25472d.classList.toggle("is-route-hidden", !_0x581e87);
          element_25472d.setAttribute("aria-hidden", _0x581e87 ? "false" : "true");
        });
      });
      return;
    }
    const _0x5398ec = _0x56168d.find(_0x2e7e92 => _0x2e7e92.id === _0xcf43de);
    if (!_0x5398ec || !_0x457ac3(_0x5398ec)) {
      const _0xe47c42 = _0x2325ee();
      if (_0xe47c42) {
        _0x4c002b(_0xe47c42.id);
      }
      return;
    }
    _0xed3ebc(_0x5398ec, _0x5398ec.activeRouteId);
  };
  function _0xeff205(_0x455533, _0x27391e = {}) {
    const _0x94b719 = MODEL_SERVICE_CATEGORY_SET.has(_0x455533) ? _0x455533 : "all";
    _0xa6b858 = _0x94b719;
    element_4b23d5.querySelectorAll?.("[data-model-service-category]")?.forEach(element_3a0f8e => {
      const _0x2c72f3 = element_3a0f8e.dataset.modelServiceCategory === _0xa6b858;
      element_3a0f8e.classList.toggle("is-active", _0x2c72f3);
      element_3a0f8e.setAttribute("aria-pressed", _0x2c72f3 ? "true" : "false");
    });
    _0x56168d.forEach(_0x48fd45 => {
      _0x48fd45.button.hidden = !_0x457ac3(_0x48fd45);
    });
    const _0x25c118 = _0x56168d.find(_0x234149 => _0x234149.id === _0xcf43de);
    if (!_0x27391e.preserveProvider && (!_0x25c118 || !_0x457ac3(_0x25c118))) {
      const _0x5cad76 = _0x2325ee();
      if (_0x5cad76) {
        _0x4c002b(_0x5cad76.id);
      }
    }
  }
  const _0x2fdada = _0x3edb5c => {
    const _0x267819 = _0x3edb5c?.closest?.("[data-model-service-provider]");
    if (!_0x267819) {
      return false;
    }
    const _0x113c7d = String(_0x267819.dataset.modelServiceProvider || "").trim();
    const _0x42a6d4 = String(_0x267819.dataset.modelServiceRoute || "").trim();
    const _0xb2a5e4 = _0x56168d.find(_0x341576 => _0x341576.id === _0x113c7d);
    if (!_0xb2a5e4) {
      return false;
    }
    if (!modelServiceKindsMatchCategory(_0xb2a5e4.kinds, _0xa6b858)) {
      _0xeff205("all", {
        preserveProvider: true
      });
    }
    return _0x4c002b(_0x113c7d, {
      routeId: _0x42a6d4
    });
  };
  element_4b23d5.querySelectorAll?.("[data-model-service-category]")?.forEach(element_501dd7 => {
    element_501dd7.addEventListener("click", () => {
      _0xeff205(element_501dd7.dataset.modelServiceCategory || "all");
    });
    element_501dd7.addEventListener("keydown", event => {
      if (!["ArrowLeft", "ArrowRight", "Home", "End"].includes(event.key)) {
        return;
      }
      const _0x1dd37f = Array.from(element_4b23d5.querySelectorAll("[data-model-service-category]"));
      const _0x4b063b = Math.max(0, _0x1dd37f.indexOf(element_501dd7));
      const _0xa27aa7 = event.key === "Home" ? 0 : event.key === "End" ? _0x1dd37f.length - 1 : (_0x4b063b + (event.key === "ArrowRight" ? 1 : -1) + _0x1dd37f.length) % _0x1dd37f.length;
      event.preventDefault();
      _0x1dd37f[_0xa27aa7]?.focus?.();
      _0x1dd37f[_0xa27aa7]?.click?.();
    });
  });
  _0x56168d.forEach(_0x95874c => {
    _0x95874c.button.addEventListener("click", () => {
      _0x4c002b(_0x95874c.id);
    });
    _0x95874c.routeButtons.forEach(({
      button: element_1f119f
    }, _0x58badd) => {
      element_1f119f.addEventListener("click", () => _0xed3ebc(_0x95874c, _0x58badd));
    });
    if (typeof globalThis.MutationObserver === "function") {
      const mutationObserver = new globalThis.MutationObserver(() => {
        _0x2ff0f5();
      });
      _0x95874c.cards.forEach(_0xac0f9c => {
        mutationObserver.observe(_0xac0f9c, {
          attributes: true,
          attributeFilter: ["hidden", "class"],
          childList: true,
          subtree: true,
          characterData: true
        });
      });
      _0x551c07.push(mutationObserver);
    }
  });
  if (typeof globalThis.MutationObserver === "function" && _0x30b0ae.body) {
    const mutationObserver = new globalThis.MutationObserver(_0x2ff0f5);
    mutationObserver.observe(_0x30b0ae.body, {
      attributes: true,
      attributeFilter: ["class"]
    });
    _0x551c07.push(mutationObserver);
  }
  const _0x5d2f20 = onLocaleChange(() => {
    globalThis.queueMicrotask?.(() => {
      _0x56168d.forEach(_0x27b9cb => {
        _0x27b9cb.buttonName.textContent = getProviderLabel(_0x27b9cb.id, _0x27b9cb.cards[0]);
        _0x27b9cb.routeButtons.forEach(({
          card: _0x910076,
          name: _0x11d8dc
        }, _0x3a0431) => {
          _0x11d8dc.textContent = getRouteLabel(_0x3a0431, _0x910076);
        });
        _0x27db0e(_0x27b9cb);
      });
    });
  });
  _0x2ff0f5();
  const _0x9235c = _0x2325ee();
  if (_0x9235c) {
    _0x4c002b(_0x9235c.id);
  }
  element_4b23d5.classList.add("is-enhanced");
  return {
    activateProvider: _0x4c002b,
    activateRoute: _0xed3ebc,
    revealField: _0x2fdada,
    setCategory: _0xeff205,
    setSearchCards(_0x21430c) {
      _0x15e4b8 = _0x21430c === null ? null : new Set(_0x21430c);
      if (!_0x15e4b8) {
        _0x56168d.forEach(_0xf5c26a => {
          _0xf5c26a.cards.forEach(element_27f740 => {
            element_27f740.classList.remove("is-route-hidden");
            element_27f740.removeAttribute("aria-hidden");
          });
          _0xed3ebc(_0xf5c26a, _0xf5c26a.activeRouteId);
          _0xf5c26a.wrapper.hidden = _0xf5c26a.id !== _0xcf43de;
        });
      }
      _0x2ff0f5();
    },
    sync: _0x2ff0f5,
    destroy() {
      _0x551c07.forEach(_0x865956 => _0x865956.disconnect?.());
      _0x5d2f20?.();
      if (activeNavigator === this) {
        activeNavigator = null;
      }
    }
  };
}
export function initModelServiceSettingsNavigator(element_5238aa = globalThis.document) {
  if (!element_5238aa?.getElementById) {
    return null;
  }
  const elementById = element_5238aa.getElementById("modelServiceBrowser");
  const elementById2 = element_5238aa.getElementById("modelServiceProviderPicker");
  const elementById3 = element_5238aa.getElementById("modelServiceProviderDetails");
  if (!elementById || !elementById2 || !elementById3) {
    return null;
  }
  if (activeNavigator) {
    return activeNavigator;
  }
  const _0x2122a0 = Array.from(element_5238aa.querySelectorAll?.("[data-model-service-provider]") || []);
  const map = new Map();
  _0x2122a0.forEach(_0x2ef320 => {
    const _0x93f839 = String(_0x2ef320.dataset.modelServiceProvider || "").trim();
    if (!_0x93f839) {
      return;
    }
    const _0x590ffa = map.get(_0x93f839) || [];
    _0x590ffa.push(_0x2ef320);
    map.set(_0x93f839, _0x590ffa);
  });
  const _0x1a80ff = Array.from(map.entries()).map(([_0x5d3c1b, _0x53d09e]) => createProviderGroup(element_5238aa, _0x5d3c1b, _0x53d09e, elementById3));
  _0x1a80ff.forEach(_0x447f6e => createProviderButton(element_5238aa, _0x447f6e, elementById2));
  activeNavigator = createNavigatorController({
    documentObject: element_5238aa,
    browserEl: elementById,
    pickerEl: elementById2,
    detailsEl: elementById3,
    groups: _0x1a80ff
  });
  return activeNavigator;
}
export function revealModelServiceSettingsField(_0x1ff350) {
  return activeNavigator?.revealField?.(_0x1ff350) || false;
}
export function setModelServiceSettingsSearchCards(_0xdaf99f) {
  activeNavigator?.setSearchCards(_0xdaf99f);
}
