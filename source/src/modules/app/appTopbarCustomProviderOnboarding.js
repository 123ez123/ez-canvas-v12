import { openExternalLink } from "../../services/externalLinkService.js";
import { t } from "../../i18n/index.js";
import { registerManifestBundle, unregisterManifestBundle } from "../../manifests/index.js";
import { trackRuntimeManifestLoad } from "../../manifests/runtimeManifestReadiness.js";
import { CUSTOM_PROVIDER_VIP_MODEL_ID } from "../subscriptionAccess.js";
import { applyCustomProviderModelSelectionState, captureCustomProviderModelSelectionScroll, getCustomProviderModelActionState, getCustomProviderModelsNeedingVerification, getCustomProviderSaveStatus, getRememberedCustomProviderConfigs, handleCustomProviderResultWheel, isCustomProviderAccessAllowed, isCustomProviderModelCapabilityRecognized, mergeCustomProviderDiscoveryCapabilities, mergeCustomProviderRecognizedProfiles, resolveCustomProviderDocumentationFailureKey, restoreCustomProviderModelSelectionScroll, scrollCustomProviderModelListFromWheel, stabilizeCustomProviderEditorListHeight } from "./appTopbarCustomProviderPolicy.js";
import { createCustomProviderEditorShell, appendCustomProviderDiscoverySource } from "./appTopbarCustomProviderPresentation.js";
import { createProviderStatusTooltipController } from "./providerStatusTooltipController.js";
const PROVIDER_TEST_STATUS_CLASSES = ["settings-provider-status--testing", "settings-provider-status--success", "settings-provider-status--partial", "settings-provider-status--danger", "settings-provider-status--configured", "settings-provider-status--unconfigured"];
const CUSTOM_PROVIDER_SELECTABLE_KINDS = ["text", "image", "video", "audio"];
const CUSTOM_PROVIDER_FILTER_KINDS = ["all", ...CUSTOM_PROVIDER_SELECTABLE_KINDS, "unknown"];
const CUSTOM_PROVIDER_KIND_LABEL_KEYS = {
  all: "kindAll",
  text: "kindText",
  image: "kindImage",
  video: "kindVideo",
  audio: "kindAudio",
  embedding: "kindEmbedding",
  unknown: "kindUnknown"
};
function trTemplate(_0x311da7, _0x1bf6e3 = {}) {
  let _0x5d6c51 = t(_0x311da7);
  Object.entries(_0x1bf6e3 || {}).forEach(([_0x2ad697, _0xb8bbf9]) => {
    _0x5d6c51 = _0x5d6c51.split("{" + _0x2ad697 + "}").join(String(_0xb8bbf9 ?? ""));
  });
  return _0x5d6c51;
}
function trApiInput(_0x4cf159, _0x188c7c = {}) {
  return trTemplate("settings.apiInput." + _0x4cf159, _0x188c7c);
}
function trCustomProvider(_0x22975b, _0x3a4d15 = {}) {
  return trApiInput("customProvider." + _0x22975b, _0x3a4d15);
}
function markNonLoginTextInput(element_331dd8) {
  if (!element_331dd8) {
    return;
  }
  element_331dd8.autocomplete = "off";
  element_331dd8.setAttribute("autocomplete", "off");
  element_331dd8.setAttribute("autocapitalize", "off");
  element_331dd8.setAttribute("spellcheck", "false");
  element_331dd8.setAttribute("data-form-type", "other");
}
function markApiSecretInput(element_2e32df) {
  if (!element_2e32df) {
    return;
  }
  element_2e32df.autocomplete = "new-password";
  element_2e32df.setAttribute("autocomplete", "new-password");
  element_2e32df.setAttribute("autocapitalize", "off");
  element_2e32df.setAttribute("spellcheck", "false");
  element_2e32df.setAttribute("data-lpignore", "true");
  element_2e32df.setAttribute("data-1p-ignore", "true");
  element_2e32df.setAttribute("data-form-type", "other");
}
export function createCustomProviderOnboardingController({
  store: _0x3a309c,
  saveApiConfigToServer: _0x580e8b,
  discoverCustomProvider: _0x280dbb,
  analyzeCustomProviderDocumentation: _0x1d89c6,
  buildCustomProviderManifestDraft: _0x4fbe39,
  validateCustomProviderManifestDraft: _0x312285,
  saveCustomProviderManifestBundle: _0x3efd0d,
  listCustomProviderManifestBundles: _0x2f7f81,
  deleteCustomProviderManifestBundle: _0x32b64c,
  refreshManifestModelNodeUis: _0x5149ec,
  showError = null,
  syncModelServiceReadinessSummary = () => {},
  getConfigSnapshot = () => ({}),
  onConfigSnapshotChange = () => {},
  documentObject = globalThis.document,
  windowObject = globalThis.window
} = {}) {
  const element_2b3e46 = documentObject;
  const _0xc7b3c8 = windowObject;
  let configSnapshot = getConfigSnapshot() || {};
  const providerStatusTooltipController = createProviderStatusTooltipController();
  const map = new Map();
  function _0x576ab5(_0x119f6e) {
    configSnapshot = _0x119f6e || {};
    onConfigSnapshotChange(configSnapshot);
  }
  function _0x182af1() {
    return {
      cardEl: element_2b3e46.getElementById("customProviderDiscoveryCard"),
      statusEl: element_2b3e46.getElementById("customProviderDiscoveryStatus"),
      editorListEl: element_2b3e46.getElementById("customProviderEditors"),
      addBtnEl: element_2b3e46.getElementById("btnCustomProviderAdd"),
      editorEl: element_2b3e46.getElementById("customProviderEditor")
    };
  }
  const _0xda3e2c = {
    activeEditorId: "custom-provider-editor-1",
    editorSequence: 1,
    editorStates: new Map()
  };
  function _0x35b743() {
    const {
      editorListEl: editorListEl
    } = _0x182af1();
    return Array.from(editorListEl?.querySelectorAll?.("[data-custom-provider-editor-id]") || []);
  }
  function _0x558f19(_0x47d1c3) {
    return {
      baseUrlEl: _0x47d1c3?.querySelector?.("[data-custom-provider-base-url]") || element_2b3e46.getElementById("customProviderBaseUrl"),
      apiKeyEl: _0x47d1c3?.querySelector?.("[data-custom-provider-api-key]") || element_2b3e46.getElementById("customProviderApiKey"),
      documentationUrlEl: _0x47d1c3?.querySelector?.("[data-custom-provider-documentation-url]") || element_2b3e46.getElementById("customProviderDocumentationUrl"),
      documentationFileEl: _0x47d1c3?.querySelector?.("[data-custom-provider-documentation-file]") || element_2b3e46.querySelector("#customProviderDiscoveryCard [data-custom-provider-documentation-file]")
    };
  }
  function _0xdab9ee(_0x1d6f70) {
    return String(_0x1d6f70?.dataset?.customProviderEditorId || "").trim();
  }
  function _0x3fbd69(_0x3e31a8) {
    const _0x4e0dd0 = _0xdab9ee(_0x3e31a8);
    if (!_0x4e0dd0) {
      return {
        discovery: null,
        provider: null,
        activeKindFilter: "all",
        selectedModelKeys: new Set(),
        assignedModelKinds: new Map(),
        verifyingModelKeys: new Set(),
        isAddingModels: false,
        documentationDocument: null,
        titleText: "",
        titleManuallyEdited: false
      };
    }
    if (!_0xda3e2c.editorStates.has(_0x4e0dd0)) {
      _0xda3e2c.editorStates.set(_0x4e0dd0, {
        discovery: null,
        provider: null,
        activeKindFilter: "all",
        selectedModelKeys: new Set(),
        assignedModelKinds: new Map(),
        verifyingModelKeys: new Set(),
        isAddingModels: false,
        documentationDocument: null,
        titleText: "",
        titleManuallyEdited: false
      });
    }
    return _0xda3e2c.editorStates.get(_0x4e0dd0);
  }
  function _0x4edf5d(_0x3620fd) {
    return {
      bodyEl: _0x3620fd?.querySelector?.("[data-custom-provider-editor-body]"),
      tabBtnEl: _0x3620fd?.querySelector?.("[data-custom-provider-editor-tab]"),
      deleteBtnEl: _0x3620fd?.querySelector?.("[data-custom-provider-delete]"),
      discoverBtnEl: _0x3620fd?.querySelector?.("[data-custom-provider-discover]"),
      resultEl: _0x3620fd?.querySelector?.("[data-custom-provider-result]"),
      resultInnerEl: _0x3620fd?.querySelector?.("[data-custom-provider-result-inner]"),
      actionsEl: _0x3620fd?.querySelector?.("[data-custom-provider-actions]"),
      saveSelectedBtnEl: _0x3620fd?.querySelector?.("[data-custom-provider-save-selected]"),
      verifyParamsBtnEl: _0x3620fd?.querySelector?.("[data-custom-provider-verify-params]")
    };
  }
  function _0x4e8955(_0x296cee = null) {
    const activeEditorId = _0xdab9ee(_0x296cee) || _0xda3e2c.activeEditorId;
    _0x35b743().forEach(element_54ea48 => {
      const _0x3fd1c7 = _0xdab9ee(element_54ea48) === activeEditorId;
      const {
        bodyEl: bodyEl,
        tabBtnEl: tabBtnEl
      } = _0x4edf5d(element_54ea48);
      element_54ea48.classList.toggle("is-active", _0x3fd1c7);
      if (bodyEl) {
        bodyEl.hidden = !_0x3fd1c7;
        bodyEl.setAttribute("aria-hidden", _0x3fd1c7 ? "false" : "true");
      }
      if (tabBtnEl) {
        tabBtnEl.setAttribute("aria-selected", _0x3fd1c7 ? "true" : "false");
      }
    });
  }
  function _0x2675fa(_0xc9f851, _0x12b2e7 = {}) {
    if (!_0xc9f851) {
      return;
    }
    const _0x216b6d = String(_0xc9f851.dataset.customProviderEditorId || "").trim();
    if (!_0x216b6d) {
      return;
    }
    const _0x45083a = _0xda3e2c.activeEditorId !== _0x216b6d;
    const {
      editorListEl: editorListEl
    } = _0x182af1();
    stabilizeCustomProviderEditorListHeight(editorListEl);
    _0xda3e2c.activeEditorId = _0x216b6d;
    _0x4e8955(_0xc9f851);
    stabilizeCustomProviderEditorListHeight(editorListEl);
    if (_0x45083a || _0x12b2e7.clearStatus) {
      _0x1a03b8("", "");
    }
  }
  function _0x510f24() {
    const _0x42aca1 = _0x35b743();
    const _0x597cff = _0x42aca1.find(_0x24bb46 => String(_0x24bb46.dataset.customProviderEditorId || "") === _0xda3e2c.activeEditorId);
    return _0x597cff || _0x42aca1.find(element_2c2c60 => element_2c2c60.classList.contains("is-active")) || _0x42aca1[0] || null;
  }
  function _0x52cffc() {
    return _0x558f19(_0x510f24());
  }
  function _0x2770dd(_0x591e67) {
    const _0x3dc967 = String(_0x591e67 || "").trim();
    if (_0x3dc967) {
      return "custom-provider:" + _0x3dc967;
    } else {
      return "";
    }
  }
  function _0x1fc148(_0x3a8387) {
    return map.get(_0x2770dd(_0x3a8387)) || null;
  }
  function _0x4e8e31(_0x4e83c9) {
    const _0x330746 = _0x3fbd69(_0x4e83c9);
    const _0x566761 = String(_0x330746.provider?.providerId || "").trim();
    if (_0x566761) {
      return _0x566761;
    }
    return String(_0x2db9fa(_0x4e83c9).providerId || "").trim();
  }
  function _0x1574fc(_0x59b6a0) {
    const _0x144925 = _0x4e8e31(_0x59b6a0);
    if (!_0x144925) {
      return false;
    }
    const _0x4fecd1 = _0x3fbd69(_0x59b6a0);
    const _0x1aba7a = _0x2770dd(_0x144925);
    return !!_0x4fecd1.provider || map.has(_0x1aba7a);
  }
  function _0xc05002(_0x2128f4) {
    return String(_0x2128f4 || "").trim().replace(/\s+/g, " ");
  }
  function _0x49b66c(_0x5203eb) {
    const _0x41b423 = _0x35b743();
    const _0x3cb5a5 = Math.max(0, _0x41b423.indexOf(_0x5203eb));
    return trCustomProvider("providerDraftTitle", {
      index: _0x3cb5a5 + 1
    });
  }
  function _0x6b9c13(_0x1faa2a) {
    const _0x112550 = _0x3fbd69(_0x1faa2a);
    return _0xc05002(_0x112550.titleText) || _0x49b66c(_0x1faa2a);
  }
  function _0x3a5a33(_0x5424ff) {
    const element_6869a0 = _0x5424ff?.querySelector?.("[data-custom-provider-editor-title]");
    const _0xc09041 = _0x5424ff?.querySelector?.("[data-custom-provider-editor-tab]");
    const _0x9ceaf2 = _0x6b9c13(_0x5424ff);
    if (element_6869a0) {
      element_6869a0.removeAttribute("data-i18n");
      element_6869a0.textContent = _0x9ceaf2;
    }
    _0xc09041?.setAttribute("aria-label", _0x9ceaf2);
  }
  function _0xa3131c() {
    _0x35b743().forEach(_0x3ba677 => {
      _0x3a5a33(_0x3ba677);
    });
  }
  function _0x1841dc(_0x38cb7d, _0x27d6f4, _0x274acc = {}) {
    if (!_0x38cb7d) {
      return;
    }
    const _0xe6f363 = _0x3fbd69(_0x38cb7d);
    const _0x198a3f = _0xc05002(_0x27d6f4);
    _0xe6f363.titleText = _0x198a3f;
    if (_0x274acc.manual === true) {
      _0xe6f363.titleManuallyEdited = true;
    } else if (_0x274acc.manual === false) {
      _0xe6f363.titleManuallyEdited = false;
    }
    _0x3a5a33(_0x38cb7d);
  }
  function _0x1ffa3a(_0x1a5e46) {
    if (!_0x1a5e46) {
      return;
    }
    const _0x59da06 = _0x3fbd69(_0x1a5e46);
    _0x59da06.titleText = "";
    _0x59da06.titleManuallyEdited = false;
    _0x3a5a33(_0x1a5e46);
  }
  function _0x56a95d(_0x347543, _0x5c6f73) {
    if (!_0x347543) {
      return;
    }
    const _0x186fed = _0x3fbd69(_0x347543);
    if (_0x186fed.titleManuallyEdited) {
      return;
    }
    const _0x209aea = _0xc05002(_0x5c6f73);
    if (!_0x209aea) {
      return;
    }
    _0x186fed.titleText = _0x209aea;
    _0x3a5a33(_0x347543);
  }
  function _0x484f28(element_5326ad) {
    if (!element_5326ad) {
      return;
    }
    const {
      tabBtnEl: tabBtnEl,
      deleteBtnEl: deleteBtnEl
    } = _0x4edf5d(element_5326ad);
    if (!tabBtnEl || element_5326ad.querySelector("[data-custom-provider-editor-title-input]")) {
      return;
    }
    const _0x37ba2d = _0x3fbd69(element_5326ad);
    const titleText = _0x37ba2d.titleText;
    const _0x22a420 = !!_0x37ba2d.titleManuallyEdited;
    const _0xaf8271 = _0x6b9c13(element_5326ad);
    const element = element_2b3e46.createElement("input");
    element.type = "text";
    element.className = "custom-provider-editor-title-input";
    element.dataset.customProviderEditorTitleInput = "";
    element.value = _0xaf8271;
    element.setAttribute("aria-label", _0xaf8271);
    let _0x29b1ac = false;
    const _0x51ab28 = _0x104d47 => {
      if (_0x29b1ac) {
        return;
      }
      _0x29b1ac = true;
      element.removeEventListener("blur", _0x35b760);
      element.removeEventListener("keydown", _0x5731b8);
      if (_0x104d47) {
        const _0x200d24 = _0xc05002(element.value);
        if (_0x200d24) {
          if (_0x22a420 || _0x200d24 !== _0xaf8271) {
            _0x1841dc(element_5326ad, _0x200d24, {
              manual: true
            });
          } else {
            _0x37ba2d.titleText = titleText;
            _0x37ba2d.titleManuallyEdited = _0x22a420;
            _0x3a5a33(element_5326ad);
          }
        } else {
          _0x37ba2d.titleText = titleText;
          _0x37ba2d.titleManuallyEdited = _0x22a420;
          _0x3a5a33(element_5326ad);
        }
      } else {
        _0x37ba2d.titleText = titleText;
        _0x37ba2d.titleManuallyEdited = _0x22a420;
        _0x3a5a33(element_5326ad);
      }
      tabBtnEl.hidden = false;
      element.remove();
      tabBtnEl.focus?.();
    };
    function _0x35b760() {
      _0x51ab28(true);
    }
    function _0x5731b8(event) {
      if (event.key === "Enter") {
        event.preventDefault();
        _0x51ab28(true);
      } else if (event.key === "Escape") {
        event.preventDefault();
        _0x51ab28(false);
      }
    }
    element.addEventListener("blur", _0x35b760);
    element.addEventListener("keydown", _0x5731b8);
    tabBtnEl.hidden = true;
    tabBtnEl.parentElement?.insertBefore(element, deleteBtnEl || tabBtnEl.nextSibling);
    element.focus?.();
    element.select?.();
  }
  function _0xe18797() {
    const _0x3e012a = _0x35b743();
    _0x3e012a.forEach(_0x4c2eac => {
      const {
        deleteBtnEl: deleteBtnEl
      } = _0x4edf5d(_0x4c2eac);
      if (deleteBtnEl) {
        deleteBtnEl.hidden = _0x3e012a.length <= 1 && !_0x1574fc(_0x4c2eac);
      }
    });
  }
  function _0x1ec207(_0x34555c) {
    const _0x4e1b7f = _0x35b743();
    if (!_0x34555c || _0x4e1b7f.length <= 1) {
      return;
    }
    const _0x31c7f9 = _0xdab9ee(_0x34555c);
    const _0x12baee = _0x4e1b7f.indexOf(_0x34555c);
    const _0x388989 = _0x4e1b7f[_0x12baee + 1] || _0x4e1b7f[_0x12baee - 1] || null;
    _0xda3e2c.editorStates.delete(_0x31c7f9);
    _0x34555c.remove();
    _0xa3131c();
    _0xe18797();
    if (_0x388989) {
      _0x2675fa(_0x388989, {
        clearStatus: true
      });
    }
  }
  async function _0x5b9ba3(_0x2f7076) {
    if (typeof _0x580e8b !== "function") {
      return;
    }
    const _0x4bfcc3 = String(_0x2f7076 || "").trim();
    if (!_0x4bfcc3 || !configSnapshot?.providers?.[_0x4bfcc3]) {
      return;
    }
    const _0xaeb9a0 = {
      ...(configSnapshot.providers || {})
    };
    delete _0xaeb9a0[_0x4bfcc3];
    const _0x39d22e = {
      ...(configSnapshot || {}),
      providers: _0xaeb9a0
    };
    await _0x580e8b(_0x39d22e);
    _0x576ab5(_0x39d22e);
    syncModelServiceReadinessSummary(_0x39d22e);
    _0x5149ec?.();
  }
  async function _0x5ab098(_0x1e9d4c) {
    const _0x576b41 = String(_0x1e9d4c || "").trim();
    if (!_0x576b41) {
      return;
    }
    const _0xeb88cd = _0x2770dd(_0x576b41);
    const _0x185b74 = map.get(_0xeb88cd);
    if (typeof _0x32b64c === "function" && _0xeb88cd) {
      try {
        await _0x32b64c(_0xeb88cd);
      } catch (error_5bb623) {
        const _0x3da390 = String(error_5bb623?.message || error_5bb623 || "").toLowerCase();
        if (!_0x3da390.includes("not found") && !_0x3da390.includes("404")) {
          throw error_5bb623;
        }
      }
    }
    if (_0x185b74) {
      try {
        unregisterManifestBundle(_0x185b74);
      } catch (error_1ecc65) {
        console.warn("[Custom Provider] unregister deleted bundle failed:", error_1ecc65);
      }
      map.delete(_0xeb88cd);
    }
    await _0x5b9ba3(_0x576b41);
  }
  function _0x5efb21(_0x5a5105) {
    const {
      baseUrlEl: baseUrlEl,
      apiKeyEl: apiKeyEl,
      documentationUrlEl: documentationUrlEl,
      documentationFileEl: documentationFileEl
    } = _0x558f19(_0x5a5105);
    if (baseUrlEl) {
      baseUrlEl.value = "";
    }
    if (apiKeyEl) {
      apiKeyEl.value = "";
    }
    if (documentationUrlEl) {
      documentationUrlEl.value = "";
    }
    if (documentationFileEl) {
      documentationFileEl.value = "";
    }
    _0x3fbd69(_0x5a5105).documentationDocument = null;
    if (_0x5a5105?.dataset) {
      delete _0x5a5105.dataset.customProviderProviderId;
      delete _0x5a5105.dataset.customProviderSyncedBundle;
    }
    _0x5e3c22(_0x5a5105);
    _0x1ffa3a(_0x5a5105);
    _0x1a03b8("", "");
  }
  async function _0x1aa61d(_0x5cd3c5, _0x18d6ae) {
    if (!_0x5cd3c5) {
      return;
    }
    const _0x7bf356 = _0x1574fc(_0x5cd3c5);
    const _0x59d296 = _0x7bf356 ? _0x4e8e31(_0x5cd3c5) : "";
    if (_0x18d6ae) {
      _0x18d6ae.disabled = true;
    }
    try {
      if (_0x7bf356) {
        await _0x5ab098(_0x59d296);
      }
      const _0x5c3ed6 = _0x35b743();
      if (_0x5c3ed6.length <= 1) {
        _0x5efb21(_0x5cd3c5);
        _0xa3131c();
        _0xe18797();
        _0x2675fa(_0x5cd3c5, {
          clearStatus: true
        });
      } else {
        _0x1ec207(_0x5cd3c5);
      }
      if (_0x59d296) {
        const _0x210f77 = trCustomProvider("deleteSuccess");
        const _0x603960 = getRememberedCustomProviderConfigs(configSnapshot?.providers).length ? "configured" : "unconfigured";
        _0x1a03b8(_0x603960, trApiInput("statuses." + _0x603960));
        _0xc7b3c8.showToast?.(_0x210f77, "success");
      }
    } catch (error_3dd512) {
      const _0x24ca9c = trCustomProvider("deleteFailed", {
        error: error_3dd512?.message || trApiInput("diagnostics.unknownError")
      });
      _0x1a03b8("danger", trApiInput("diagnostics.failed"), _0x24ca9c);
      _0xc7b3c8.showToast?.(_0x24ca9c, "error", 9000);
    } finally {
      if (_0x18d6ae) {
        _0x18d6ae.disabled = false;
      }
    }
  }
  function _0xe7c48a() {
    const _0x127311 = "custom-provider-editor-" + (_0xda3e2c.editorSequence + 1);
    _0xda3e2c.editorSequence += 1;
    const customProviderEditorShell = createCustomProviderEditorShell({
      documentObject: element_2b3e46,
      editorId: _0x127311,
      tutorialLabel: trCustomProvider("tutorial"),
      discoverLabel: trCustomProvider("discover"),
      deleteAriaLabel: trCustomProvider("deleteProviderDraft")
    });
    const element = element_2b3e46.createElement("div");
    element.className = "custom-provider-editor-item-body";
    element.dataset.customProviderEditorBody = "";
    element.hidden = true;
    element.setAttribute("aria-hidden", "true");
    const element2 = element_2b3e46.createElement("div");
    element2.className = "custom-provider-discovery-grid";
    const element3 = element_2b3e46.createElement("div");
    element3.className = "custom-provider-discovery-field custom-provider-discovery-field--wide";
    const _0x3efda4 = _0x330d5c("settings-label", trCustomProvider("baseUrl"));
    const element4 = element_2b3e46.createElement("input");
    element4.type = "text";
    element4.className = "settings-input";
    element4.placeholder = trCustomProvider("baseUrlPlaceholder");
    element4.dataset.customProviderBaseUrl = "";
    markNonLoginTextInput(element4);
    element3.append(_0x3efda4, element4);
    const element5 = element_2b3e46.createElement("div");
    element5.className = "custom-provider-discovery-field custom-provider-discovery-field--wide";
    const _0xf053df = _0x330d5c("settings-label", trCustomProvider("apiKey"));
    const element6 = element_2b3e46.createElement("input");
    element6.type = "password";
    element6.className = "settings-input";
    element6.placeholder = trCustomProvider("apiKeyPlaceholder");
    element6.dataset.customProviderApiKey = "";
    markApiSecretInput(element6);
    element5.append(_0xf053df, element6);
    const element7 = element_2b3e46.createElement("div");
    element7.className = "custom-provider-discovery-field custom-provider-discovery-field--wide";
    const _0x5c8a04 = _0x330d5c("settings-label", trCustomProvider("documentationUrl"));
    _0x5c8a04.append(_0x1f0031(trCustomProvider("documentationAgentHint")));
    const element8 = element_2b3e46.createElement("input");
    element8.type = "text";
    element8.className = "settings-input";
    element8.placeholder = trCustomProvider("documentationUrlPlaceholder");
    element8.dataset.customProviderDocumentationUrl = "";
    markNonLoginTextInput(element8);
    const element9 = element_2b3e46.createElement("div");
    element9.className = "custom-provider-documentation-input-row";
    const element10 = element_2b3e46.createElement("button");
    element10.type = "button";
    element10.className = "settings-save-btn settings-btn-ghost custom-provider-documentation-file-btn";
    element10.dataset.customProviderSelectDocument = "";
    element10.textContent = trCustomProvider("selectDocumentationFile");
    const element11 = element_2b3e46.createElement("input");
    element11.type = "file";
    element11.hidden = true;
    element11.accept = ".md,.txt,.json,.yaml,.yml,.html,.htm";
    element11.dataset.customProviderDocumentationFile = "";
    element9.append(element8, element10, element11);
    element7.append(_0x5c8a04, element9);
    element2.append(element3, element5, element7);
    const element12 = element_2b3e46.createElement("div");
    element12.className = "custom-provider-discovery-result";
    element12.dataset.customProviderResult = "";
    element12.hidden = true;
    element12.setAttribute("aria-hidden", "true");
    const element13 = element_2b3e46.createElement("div");
    element13.className = "custom-provider-discovery-result-inner";
    element13.dataset.customProviderResultInner = "";
    element12.append(element13);
    const element14 = element_2b3e46.createElement("div");
    element14.className = "custom-provider-discovery-actions";
    element14.dataset.customProviderActions = "";
    element14.hidden = true;
    const element15 = element_2b3e46.createElement("button");
    element15.type = "button";
    element15.className = "settings-save-btn settings-btn-ghost settings-api-test-btn";
    element15.dataset.customProviderVerifyParams = "";
    const _0x35151f = element_2b3e46.querySelector("[data-provider-test] .settings-btn-icon")?.cloneNode(true);
    if (_0x35151f) {
      element15.append(_0x35151f);
    }
    const element16 = element_2b3e46.createElement("span");
    element16.className = "settings-btn-label";
    element16.dataset.i18n = "settings.apiInput.customProvider.verifyParameters";
    element16.textContent = trCustomProvider("verifyParameters");
    element15.append(element16);
    element15.hidden = true;
    element15.disabled = true;
    const element17 = element_2b3e46.createElement("button");
    element17.type = "button";
    element17.className = "settings-save-btn";
    element17.dataset.customProviderSaveSelected = "";
    element17.dataset.i18n = "settings.apiInput.customProvider.addModels";
    element17.textContent = trCustomProvider("addModels");
    element17.hidden = true;
    element17.disabled = true;
    element14.append(element15, element17);
    element.append(element2, element12, element14);
    customProviderEditorShell.append(element);
    return customProviderEditorShell;
  }
  function _0x52fd72() {
    const _0x3dbb6b = _0x35b743();
    _0x3dbb6b.forEach((_0x25b53f, _0x52af7a) => {
      if (!_0x25b53f.dataset.customProviderEditorId) {
        _0x25b53f.dataset.customProviderEditorId = "custom-provider-editor-" + (_0x52af7a + 1);
      }
      const _0x2d8f5a = String(_0x25b53f.dataset.customProviderEditorId || "").match(/(\d+)$/);
      if (_0x2d8f5a) {
        _0xda3e2c.editorSequence = Math.max(_0xda3e2c.editorSequence, Number(_0x2d8f5a[1]) || 1);
      }
    });
    _0x2675fa(_0x510f24() || _0x3dbb6b[0]);
    _0xa3131c();
    _0xe18797();
    _0x4e8955(_0x510f24());
  }
  function _0x52a397(_0x5a639d) {
    const _0x258fdb = String(_0x5a639d || "").trim();
    if (!_0x258fdb) {
      return "";
    }
    if (/^[a-z][a-z0-9+.-]*:\/\//i.test(_0x258fdb)) {
      return _0x258fdb;
    }
    return "https://" + _0x258fdb;
  }
  function _0x3b7e96(_0x4d2fdd) {
    const _0x3c6163 = _0x52a397(_0x4d2fdd);
    if (!_0x3c6163) {
      return "";
    }
    try {
      return new URL(_0x3c6163).hostname.replace(/^www\./i, "");
    } catch {
      return String(_0x4d2fdd || "").trim().replace(/^[a-z][a-z0-9+.-]*:\/\//i, "").split(/[/?#]/)[0].replace(/^www\./i, "");
    }
  }
  function _0x3eb186(_0x11b075) {
    return _0x3b7e96(_0x11b075) || "";
  }
  function _0x3ff081(_0x15589a) {
    const _0x535c6b = (_0x3b7e96(_0x15589a) || String(_0x15589a || "").trim()).toLowerCase();
    const _0x59c207 = _0x535c6b.replace(/[^a-z0-9_-]+/g, "_").replace(/^_+|_+$/g, "").replace(/_{2,}/g, "_");
    const _0x2e3359 = _0x59c207 || "provider";
    if (_0x2e3359.startsWith("custom_")) {
      return _0x2e3359;
    } else {
      return "custom_" + _0x2e3359;
    }
  }
  function _0x35c83c(_0x38778a) {
    const _0x3d9b69 = _0x3fbd69(_0x38778a);
    const _0x2b27d7 = String(_0x3d9b69.provider?.providerId || "").trim();
    if (_0x2b27d7) {
      return _0x2b27d7;
    }
    const _0x4a1bad = _0x2db9fa(_0x38778a);
    if (_0x4a1bad.baseUrl) {
      return String(_0x4a1bad.providerId || "").trim();
    } else {
      return "";
    }
  }
  function _0xeca0cb(_0x4e81e2, _0x3140d3) {
    const _0x6f5d9c = String(_0x3140d3 || "").trim();
    if (!_0x6f5d9c) {
      return false;
    }
    return _0x35b743().some(_0x5a5375 => _0x5a5375 !== _0x4e81e2 && _0x35c83c(_0x5a5375) === _0x6f5d9c);
  }
  function _0x34d05b(_0x1ac226, _0x2256c4) {
    if (!_0xeca0cb(_0x1ac226, _0x2256c4)) {
      return false;
    }
    const _0x4d5a40 = trCustomProvider("duplicateProviderDomain");
    const {
      baseUrlEl: baseUrlEl
    } = _0x558f19(_0x1ac226);
    _0x1a03b8("danger", trApiInput("diagnostics.failed"), _0x4d5a40);
    _0xc7b3c8.showToast?.(_0x4d5a40, "warn", 7000);
    baseUrlEl?.focus?.();
    return true;
  }
  function _0x2880c6(_0x1dd4df) {
    const _0x5d485b = String(_0x1dd4df || "unknown").trim().toLowerCase();
    const unknown = CUSTOM_PROVIDER_KIND_LABEL_KEYS[_0x5d485b] || CUSTOM_PROVIDER_KIND_LABEL_KEYS.unknown;
    return trCustomProvider(unknown);
  }
  function _0x467f83(_0x388eb) {
    if (String(_0x388eb || "").trim().toLowerCase() === "documented") {
      return trCustomProvider("capabilityDocumented");
    } else {
      return trCustomProvider("capabilityUnverified");
    }
  }
  function _0x2aa782(_0x940e3c) {
    if (String(_0x940e3c || "").trim().toLowerCase() === "documented") {
      return trCustomProvider("capabilityDocumentedHint");
    } else {
      return trCustomProvider("capabilityUnverifiedHint");
    }
  }
  function _0x1a03b8(_0x463334, _0x20e094, _0x390f51 = "") {
    const {
      statusEl: statusEl
    } = _0x182af1();
    if (!statusEl) {
      return;
    }
    providerStatusTooltipController.bind(statusEl);
    statusEl.classList.remove(...PROVIDER_TEST_STATUS_CLASSES);
    const _0x5534bf = String(_0x20e094 || "").trim();
    if (!_0x5534bf) {
      providerStatusTooltipController.hide(statusEl);
      statusEl.hidden = true;
      statusEl.textContent = "";
      delete statusEl.dataset.detail;
      statusEl.removeAttribute("title");
      statusEl.removeAttribute("aria-label");
      statusEl.removeAttribute("tabindex");
      statusEl.removeAttribute("data-provider-test-tooltip");
      return;
    }
    const _0x236a69 = String(_0x463334 || "").trim();
    if (_0x236a69) {
      statusEl.classList.add("settings-provider-status--" + _0x236a69);
    }
    statusEl.textContent = _0x5534bf;
    const _0x4f9c9c = String(_0x390f51 || "").trim();
    if (_0x4f9c9c) {
      statusEl.dataset.detail = _0x4f9c9c;
      statusEl.setAttribute("data-provider-test-tooltip", _0x4f9c9c);
      statusEl.setAttribute("aria-label", _0x4f9c9c);
      statusEl.setAttribute("tabindex", "0");
    } else {
      providerStatusTooltipController.hide(statusEl);
      delete statusEl.dataset.detail;
      statusEl.removeAttribute("data-provider-test-tooltip");
      statusEl.removeAttribute("aria-label");
      statusEl.removeAttribute("tabindex");
    }
    statusEl.removeAttribute("title");
    statusEl.hidden = false;
  }
  function _0x50c248(element_17b30c, _0x320b48) {
    if (!element_17b30c) {
      return () => {};
    }
    const _0x4f4997 = element_17b30c.querySelector?.(".settings-btn-label");
    const textContent = _0x4f4997?.textContent || element_17b30c.textContent;
    element_17b30c.disabled = true;
    if (_0x4f4997) {
      _0x4f4997.textContent = _0x320b48;
    } else {
      element_17b30c.textContent = _0x320b48;
    }
    return () => {
      element_17b30c.disabled = false;
      if (_0x4f4997) {
        _0x4f4997.textContent = textContent;
      } else {
        element_17b30c.textContent = textContent;
      }
    };
  }
  function _0x10d413(_0xda6c6f) {
    const _0x724ba4 = String(_0xda6c6f || "").trim().toLowerCase().match(/(\.[^.]+)$/);
    return _0x724ba4?.[1] || "";
  }
  function _0x497553(_0x36e494) {
    const _0x49c6c7 = _0x3fbd69(_0x36e494);
    _0x49c6c7.documentationDocument = null;
    const {
      documentationFileEl: documentationFileEl
    } = _0x558f19(_0x36e494);
    if (documentationFileEl) {
      documentationFileEl.value = "";
    }
  }
  async function _0x5a67b3(_0xfb8fa7, _0x3ef1c8) {
    const _0x10495b = _0x3ef1c8?.files?.[0];
    if (!_0xfb8fa7 || !_0x10495b) {
      return;
    }
    const _0xebb9ad = _0x10d413(_0x10495b.name);
    if (!CUSTOM_PROVIDER_DOCUMENTATION_EXTENSIONS.has(_0xebb9ad)) {
      _0x497553(_0xfb8fa7);
      _0xc7b3c8.showToast?.(trCustomProvider("localDocumentationUnsupported"), "warn");
      return;
    }
    if (Number(_0x10495b.size || 0) > CUSTOM_PROVIDER_DOCUMENTATION_MAX_BYTES) {
      _0x497553(_0xfb8fa7);
      _0xc7b3c8.showToast?.(trCustomProvider("localDocumentationTooLarge"), "warn");
      return;
    }
    try {
      const _0x40b9c0 = await _0x10495b.text();
      const _0xb9f4fe = _0x3fbd69(_0xfb8fa7);
      _0xb9f4fe.documentationDocument = {
        name: String(_0x10495b.name || "").trim(),
        contentType: String(_0x10495b.type || "").trim(),
        text: _0x40b9c0
      };
      const {
        documentationUrlEl: documentationUrlEl
      } = _0x558f19(_0xfb8fa7);
      if (documentationUrlEl) {
        documentationUrlEl.value = trCustomProvider("localDocumentationSelected", {
          name: _0x10495b.name
        });
      }
    } catch (error_57163f) {
      _0x497553(_0xfb8fa7);
      _0xc7b3c8.showToast?.(trCustomProvider("localDocumentationReadFailed", {
        error: error_57163f?.message || trApiInput("diagnostics.unknownError")
      }), "error");
    }
  }
  function _0x2db9fa(_0x54ecff = _0x510f24()) {
    const {
      baseUrlEl: baseUrlEl,
      apiKeyEl: apiKeyEl,
      documentationUrlEl: documentationUrlEl
    } = _0x558f19(_0x54ecff);
    const _0x6a6e42 = _0x52a397(baseUrlEl?.value);
    const _0x5697cd = String(apiKeyEl?.value || "").trim();
    const _0x59def4 = _0x3fbd69(_0x54ecff);
    const documentationDocument = _0x59def4.documentationDocument;
    const _0x1cc0d4 = documentationDocument ? "" : String(documentationUrlEl?.value || "").trim();
    const _0x10e6e2 = _0x3eb186(_0x6a6e42);
    const _0x56219e = _0x3ff081(_0x6a6e42);
    return {
      name: _0x10e6e2,
      providerId: _0x56219e,
      baseUrl: _0x6a6e42,
      apiKey: _0x5697cd,
      documentationUrl: _0x1cc0d4,
      documentationDocument: documentationDocument
    };
  }
  function _0x335ba9(_0x3a43b6 = {}) {
    const {
      baseUrlEl: baseUrlEl,
      apiKeyEl: apiKeyEl
    } = _0x558f19(_0x35b743()[0]);
    const openai = _0x3a43b6?.openai || {};
    if (baseUrlEl && !String(baseUrlEl.value || "").trim() && openai.apiUrl) {
      baseUrlEl.value = openai.apiUrl;
    }
    if (apiKeyEl && !String(apiKeyEl.value || "").trim() && openai.apiKey) {
      apiKeyEl.value = openai.apiKey;
    }
  }
  function _0x330d5c(_0x53828f, _0x3ea8e3) {
    const element = element_2b3e46.createElement("div");
    element.className = _0x53828f;
    element.textContent = String(_0x3ea8e3 || "");
    return element;
  }
  function _0x1f0031(_0x419103) {
    const _0x10b0ac = String(_0x419103 || "").trim();
    const element = element_2b3e46.createElement("button");
    element.type = "button";
    element.className = "custom-provider-info-tip";
    element.setAttribute("aria-label", _0x10b0ac);
    element.textContent = "!";
    element.dataset.tooltip = _0x10b0ac;
    return element;
  }
  function _0xc6fd2d(_0x2f19fd = {}) {
    return String(_0x2f19fd?.upstreamModelId || "").trim();
  }
  function _0x4865f3(_0x1db2d3 = {}) {
    const _0x1450e9 = [...(Array.isArray(_0x1db2d3?.models) ? _0x1db2d3.models : []), ...(Array.isArray(_0x1db2d3?.unknown) ? _0x1db2d3.unknown : [])];
    const set = new Set();
    return _0x1450e9.filter(_0x19bf6d => {
      const _0x135878 = _0xc6fd2d(_0x19bf6d);
      if (!_0x135878 || set.has(_0x135878)) {
        return false;
      }
      set.add(_0x135878);
      return true;
    });
  }
  function _0x79d623(_0xce6f7a, _0xfcc7c9 = {}) {
    const _0x36caa5 = String(_0xfcc7c9?.kind || "unknown").trim().toLowerCase();
    if (CUSTOM_PROVIDER_SELECTABLE_KINDS.includes(_0x36caa5)) {
      return _0x36caa5;
    }
    const _0x3b57f5 = _0x3fbd69(_0xce6f7a).assignedModelKinds.get(_0xc6fd2d(_0xfcc7c9));
    if (CUSTOM_PROVIDER_SELECTABLE_KINDS.includes(_0x3b57f5)) {
      return _0x3b57f5;
    } else {
      return "unknown";
    }
  }
  function _0x5dd623(_0x9f8623, _0x571c54 = []) {
    return (Array.isArray(_0x571c54) ? _0x571c54 : []).filter(_0x4597ec => CUSTOM_PROVIDER_SELECTABLE_KINDS.includes(_0x79d623(_0x9f8623, _0x4597ec)));
  }
  function _0x2f71be(_0x34e03e) {
    const _0x1bb54d = _0x3fbd69(_0x34e03e);
    _0x1bb54d.activeKindFilter = "all";
    _0x1bb54d.selectedModelKeys = new Set();
    _0x1bb54d.assignedModelKinds = new Map();
    _0x1bb54d.verifyingModelKeys = new Set();
  }
  function _0x266c8d(_0x4ac28c, _0x1adca0 = []) {
    const _0xfba10f = _0x3fbd69(_0x4ac28c);
    const _0x3d8c23 = CUSTOM_PROVIDER_FILTER_KINDS.includes(_0xfba10f.activeKindFilter) ? _0xfba10f.activeKindFilter : "all";
    const _0x28b041 = Array.isArray(_0x1adca0) ? _0x1adca0 : [];
    if (_0x3d8c23 === "all") {
      return _0x28b041;
    }
    return _0x28b041.filter(_0x1c33aa => String(_0x1c33aa?.kind || "").trim().toLowerCase() === _0x3d8c23);
  }
  function _0x3df2a1(_0x363252 = []) {
    const map2 = new Map(CUSTOM_PROVIDER_FILTER_KINDS.filter(_0x4b8d2d => _0x4b8d2d !== "all").map(_0x25a1f9 => [_0x25a1f9, 0]));
    (Array.isArray(_0x363252) ? _0x363252 : []).forEach(_0x52d0f5 => {
      const _0x354640 = String(_0x52d0f5?.kind || "unknown").trim().toLowerCase();
      map2.set(_0x354640, (map2.get(_0x354640) || 0) + 1);
    });
    return map2;
  }
  function _0x331750(_0x5c9d7d = _0x510f24()) {
    const _0x41cb31 = _0x3fbd69(_0x5c9d7d);
    const discovery = _0x41cb31.discovery || {};
    const selectedModelKeys = _0x41cb31.selectedModelKeys;
    const _0x528bc7 = _0x4865f3(discovery);
    return _0x5dd623(_0x5c9d7d, _0x528bc7).filter(_0xe8f9e6 => selectedModelKeys.has(_0xc6fd2d(_0xe8f9e6))).map(_0x4fc931 => ({
      ..._0x4fc931,
      kind: _0x79d623(_0x5c9d7d, _0x4fc931)
    }));
  }
  function _0x3d7a4f(_0x5afc61 = _0x510f24()) {
    const {
      saveSelectedBtnEl: saveSelectedBtnEl,
      verifyParamsBtnEl: verifyParamsBtnEl,
      actionsEl: actionsEl
    } = _0x4edf5d(_0x5afc61);
    if (!saveSelectedBtnEl) {
      return;
    }
    const _0x5a80aa = _0x331750(_0x5afc61).length;
    const _0x48b25f = _0x3fbd69(_0x5afc61);
    const _0x180598 = !!_0x48b25f.discovery;
    const _0xec4f19 = _0x5afc61?.dataset?.customProviderSyncedBundle === "true";
    const customProviderModelActionState = getCustomProviderModelActionState({
      hasDiscovery: _0x180598,
      hasSavedBundle: _0xec4f19,
      isAddingModels: _0x48b25f.isAddingModels === true,
      selectedCount: _0x5a80aa
    });
    saveSelectedBtnEl.disabled = customProviderModelActionState.saveDisabled;
    saveSelectedBtnEl.hidden = customProviderModelActionState.saveHidden;
    saveSelectedBtnEl.dataset.i18n = "settings.apiInput.customProvider." + customProviderModelActionState.saveLabelKey;
    saveSelectedBtnEl.textContent = trCustomProvider(customProviderModelActionState.saveLabelKey);
    if (verifyParamsBtnEl) {
      verifyParamsBtnEl.hidden = customProviderModelActionState.verifyHidden;
      verifyParamsBtnEl.disabled = customProviderModelActionState.verifyDisabled;
    }
    if (actionsEl) {
      actionsEl.hidden = customProviderModelActionState.actionsHidden;
    }
  }
  function _0x1723f9(element_5cdb24) {
    if (!element_5cdb24 || element_5cdb24.hidden) {
      return;
    }
    element_5cdb24.classList.remove("is-open");
    element_5cdb24.setAttribute("aria-hidden", "true");
    _0xc7b3c8.setTimeout?.(() => {
      if (!element_5cdb24.classList.contains("is-open")) {
        element_5cdb24.hidden = true;
      }
    }, 260);
  }
  function _0x326fb3(element_4a415) {
    if (!element_4a415) {
      return;
    }
    element_4a415.hidden = false;
    element_4a415.setAttribute("aria-hidden", "false");
    if (!_0xc7b3c8.requestAnimationFrame?.(() => {
      element_4a415.classList.add("is-open");
    })) {
      element_4a415.classList.add("is-open");
    }
  }
  function _0x5e3c22(_0x53a3f2 = _0x510f24()) {
    const {
      resultEl: resultEl,
      resultInnerEl: resultInnerEl,
      saveSelectedBtnEl: saveSelectedBtnEl,
      verifyParamsBtnEl: verifyParamsBtnEl,
      actionsEl: actionsEl
    } = _0x4edf5d(_0x53a3f2);
    resultInnerEl?.replaceChildren();
    _0x1723f9(resultEl);
    if (saveSelectedBtnEl) {
      saveSelectedBtnEl.hidden = true;
      saveSelectedBtnEl.disabled = true;
    }
    if (verifyParamsBtnEl) {
      verifyParamsBtnEl.hidden = true;
    }
    if (actionsEl) {
      actionsEl.hidden = true;
    }
    const _0x4dece4 = _0x3fbd69(_0x53a3f2);
    _0x4dece4.discovery = null;
    _0x4dece4.provider = null;
    _0x4dece4.activeKindFilter = "all";
    _0x4dece4.selectedModelKeys = new Set();
    _0x4dece4.assignedModelKinds = new Map();
    _0x4dece4.verifyingModelKeys = new Set();
    _0x4dece4.isAddingModels = false;
  }
  function _0x18fabc(_0x365c49, _0x3da677 = {}) {
    const _0x1d83c6 = _0xc6fd2d(_0x3da677);
    const _0x32ba67 = _0x3fbd69(_0x365c49);
    const _0x23b9d3 = String(_0x3da677?.kind || "unknown").trim().toLowerCase();
    const _0x3befa5 = _0x79d623(_0x365c49, _0x3da677);
    const _0x5caec6 = _0x23b9d3 === "unknown" && _0x3befa5 === "unknown";
    const _0x3ade80 = _0x32ba67.selectedModelKeys.has(_0x1d83c6) && !_0x5caec6;
    const _0x47912f = _0x32ba67.verifyingModelKeys?.has(_0x1d83c6) === true;
    const element = element_2b3e46.createElement("label");
    element.className = "custom-provider-model-option";
    element.dataset.customProviderModelKey = _0x1d83c6;
    element.dataset.customProviderDetectedKind = _0x23b9d3;
    const _0x44a6cb = String(_0x3da677?.capabilityStatus || "unverified").trim().toLowerCase();
    element.dataset.customProviderCapabilityStatus = _0x44a6cb;
    if (_0x23b9d3 === "unknown") {
      element.tabIndex = 0;
    }
    element.classList.toggle("is-selected", _0x3ade80);
    element.classList.toggle("is-verifying", _0x47912f);
    if (_0x47912f) {
      element.setAttribute("aria-busy", "true");
    }
    const element2 = element_2b3e46.createElement("input");
    element2.type = "checkbox";
    element2.className = "custom-provider-model-option-checkbox";
    element2.dataset.customProviderModelCheckbox = "";
    element2.checked = _0x3ade80;
    element2.disabled = _0x5caec6 || _0x47912f;
    element2.setAttribute("aria-label", _0x5caec6 ? trCustomProvider("classifyBeforeSelecting") : String(_0x3da677.upstreamModelId || ""));
    const element3 = element_2b3e46.createElement("span");
    element3.className = "custom-provider-model-option-title";
    element3.textContent = String(_0x3da677.upstreamModelId || "");
    element.append(element2, element3);
    appendCustomProviderDiscoverySource(element, _0x3da677, trCustomProvider);
    const _0x6a79f6 = _0x3da677?.isSaved === true;
    if (_0x47912f) {
      const element4 = element_2b3e46.createElement("span");
      element4.className = "custom-provider-model-verifying";
      element4.setAttribute("aria-label", trCustomProvider("verifyingParameters"));
      element4.title = trCustomProvider("verifyingParameters");
      const element5 = element_2b3e46.createElement("span");
      element5.className = "custom-provider-model-loading-spinner";
      element5.setAttribute("aria-hidden", "true");
      element4.append(element5);
      element.append(element4);
    } else if (_0x6a79f6 && _0x44a6cb !== "verified") {
      const element4 = element_2b3e46.createElement("span");
      element4.className = "custom-provider-model-kind-tag";
      element4.classList.toggle("is-success", isCustomProviderModelCapabilityRecognized(_0x3da677));
      element4.textContent = _0x467f83(_0x44a6cb);
      element4.title = _0x2aa782(_0x44a6cb);
      element.append(element4);
    }
    if (_0x23b9d3 === "unknown" && _0x3befa5 !== "unknown") {
      const element4 = element_2b3e46.createElement("span");
      element4.className = "custom-provider-model-kind-tag";
      element4.textContent = _0x2880c6(_0x3befa5);
      element.append(element4);
    }
    if (_0x23b9d3 === "unknown") {
      const _0x86ca1f = _0x56bf99(_0x365c49, _0x3da677);
      element.append(_0x86ca1f);
    }
    return element;
  }
  function _0x45de0e(_0x11bcb6, _0x2a46db = []) {
    const _0x5f35b0 = _0x3df2a1(_0x2a46db);
    const _0x39f9a0 = _0x3fbd69(_0x11bcb6);
    const element = element_2b3e46.createElement("div");
    element.className = "custom-provider-kind-filter-row";
    CUSTOM_PROVIDER_FILTER_KINDS.forEach(_0xd18772 => {
      if (_0xd18772 === "unknown" && !(_0x5f35b0.get("unknown") > 0)) {
        return;
      }
      const element2 = element_2b3e46.createElement("button");
      element2.type = "button";
      element2.className = "custom-provider-kind-filter";
      element2.dataset.customProviderKindFilter = _0xd18772;
      element2.classList.toggle("is-active", _0xd18772 === _0x39f9a0.activeKindFilter);
      element2.setAttribute("aria-pressed", _0xd18772 === _0x39f9a0.activeKindFilter ? "true" : "false");
      const _0x2c2d54 = _0xd18772 === "all" ? _0x2a46db.length : _0x5f35b0.get(_0xd18772) || 0;
      element2.textContent = _0x2880c6(_0xd18772) + " " + _0x2c2d54;
      element.append(element2);
    });
    return element;
  }
  function _0x56bf99(_0x2eb85f, _0x230b9c = {}) {
    const _0x578058 = _0xc6fd2d(_0x230b9c);
    const _0xe8db29 = _0x79d623(_0x2eb85f, _0x230b9c);
    const element = element_2b3e46.createElement("div");
    element.className = "custom-provider-model-kind-toolbar";
    element.dataset.customProviderModelKindToolbar = _0x578058;
    element.setAttribute("aria-label", trCustomProvider("modelKindLabel"));
    const element2 = element_2b3e46.createElement("span");
    element2.className = "custom-provider-model-kind-toolbar-label";
    element2.textContent = trCustomProvider("modelKindLabel");
    element.append(element2);
    CUSTOM_PROVIDER_SELECTABLE_KINDS.forEach(_0xa22ce6 => {
      const element3 = element_2b3e46.createElement("button");
      element3.type = "button";
      element3.className = "custom-provider-model-kind-button";
      element3.dataset.customProviderAssignKind = _0xa22ce6;
      const _0x526a73 = _0xe8db29 === _0xa22ce6;
      element3.classList.toggle("is-active", _0x526a73);
      element3.setAttribute("aria-pressed", String(_0x526a73));
      element3.textContent = _0x2880c6(_0xa22ce6);
      element.append(element3);
    });
    return element;
  }
  function _0xb91b1f() {
    const element = element_2b3e46.createElement("div");
    element.className = "custom-provider-selection-head";
    element.append(_0x330d5c("custom-provider-result-title", trCustomProvider("selectModels")));
    element.append(_0x1f0031(trCustomProvider("selectionHint")));
    return element;
  }
  function _0x397a5f(_0x544a95) {
    const element = element_2b3e46.createElement("div");
    element.className = "custom-provider-result-heading";
    element.append(_0xb91b1f(), _0x330d5c("custom-provider-result-title custom-provider-result-summary", _0x544a95));
    return element;
  }
  function _0x1efa1d(_0x401395, _0x1a84cb = []) {
    const _0xbe2a48 = _0x266c8d(_0x401395, _0x1a84cb);
    const element = element_2b3e46.createElement("div");
    element.className = "custom-provider-selection";
    element.append(_0x45de0e(_0x401395, _0x1a84cb));
    const element2 = element_2b3e46.createElement("div");
    element2.className = "custom-provider-model-options";
    element2.classList.toggle("has-kind-toolbar", _0xbe2a48.some(_0x2558bc => String(_0x2558bc?.kind || "unknown").trim().toLowerCase() === "unknown"));
    _0xbe2a48.forEach(_0x433bed => element2.append(_0x18fabc(_0x401395, _0x433bed)));
    if (_0xbe2a48.length > 0) {
      element.append(element2);
    }
    if (_0x1a84cb.length === 0) {
      element.append(_0x330d5c("custom-provider-bundle-empty", trCustomProvider("noModelsDiscovered")));
    } else if (_0xbe2a48.length === 0) {
      element.append(_0x330d5c("custom-provider-bundle-empty", trCustomProvider("noModelsInFilter")));
    }
    return element;
  }
  function _0x4934a9(_0x1ff795, _0x5f0122 = {}, _0x46f332 = {}) {
    const {
      resultEl: resultEl,
      resultInnerEl: resultInnerEl
    } = _0x4edf5d(_0x1ff795);
    if (!resultEl || !resultInnerEl) {
      return;
    }
    const _0x2809a4 = _0x4865f3(_0x5f0122);
    const _0x32fde0 = Array.isArray(_0x5f0122.unknown) ? _0x5f0122.unknown : [];
    const _0x469028 = _0x5dd623(_0x1ff795, _0x2809a4);
    resultInnerEl.replaceChildren();
    resultInnerEl.append(_0x397a5f(trCustomProvider("resultSummary", {
      count: _0x2809a4.length,
      supported: _0x469028.length,
      unknown: _0x32fde0.length
    })));
    resultInnerEl.append(_0x1efa1d(_0x1ff795, _0x2809a4));
    _0x326fb3(resultEl);
    _0x3d7a4f(_0x1ff795);
  }
  function _0x5d00d3(_0x58dd11, _0x1b9322 = {}, _0x21857c = {}) {
    const {
      resultEl: resultEl
    } = _0x4edf5d(_0x58dd11);
    const _0x4489dd = captureCustomProviderModelSelectionScroll(resultEl);
    _0x4934a9(_0x58dd11, _0x1b9322, _0x21857c);
    restoreCustomProviderModelSelectionScroll(resultEl, _0x4489dd);
  }
  function _0x507874() {
    const {
      editorListEl: editorListEl,
      addBtnEl: addBtnEl
    } = _0x182af1();
    if (!editorListEl) {
      return;
    }
    const _0x237831 = _0xe7c48a();
    editorListEl.insertBefore(_0x237831, addBtnEl || null);
    _0xa3131c();
    _0xe18797();
    _0x2675fa(_0x237831, {
      clearResult: true
    });
    _0x1a03b8("", "");
    const {
      baseUrlEl: baseUrlEl
    } = _0x558f19(_0x237831);
    baseUrlEl?.focus?.();
  }
  function _0x44d371(_0x191404 = {}) {
    return String(_0x191404?.sourceId || _0x191404?.bundle?.sourceId || "").trim();
  }
  function _0x2e4099(_0x30104a) {
    return String(_0x30104a || "").replace(/^custom-provider:/, "").trim();
  }
  function _0x3a0f45(_0x45fbc1 = {}) {
    const _0x57152b = _0x45fbc1?.bundle && typeof _0x45fbc1.bundle === "object" ? _0x45fbc1.bundle : {};
    const _0x3da61c = _0x57152b.provider && typeof _0x57152b.provider === "object" ? _0x57152b.provider : {};
    const _0xccc3fd = _0x2e4099(_0x44d371(_0x45fbc1));
    const _0x294404 = String(_0x3da61c.providerId || _0x45fbc1.providerId || _0xccc3fd).trim();
    const _0x56dac3 = String(_0x3da61c.baseUrl || _0x3da61c.apiUrl || "").trim();
    const _0x14d41c = String(_0x3da61c.name || _0x45fbc1.displayName || _0x3eb186(_0x56dac3) || _0x294404).trim();
    return {
      ..._0x3da61c,
      providerId: _0x294404,
      name: _0x14d41c,
      baseUrl: _0x56dac3
    };
  }
  function _0x25e9e6(_0x24ef4e) {
    if (!_0x24ef4e) {
      return "";
    }
    const _0x2a65d1 = _0x3fbd69(_0x24ef4e);
    return String(_0x2a65d1.provider?.providerId || _0x24ef4e.dataset?.customProviderProviderId || "").trim();
  }
  function _0x215003(_0x57462a) {
    const _0x3d3ba3 = String(_0x57462a || "").trim();
    if (!_0x3d3ba3) {
      return null;
    }
    return _0x35b743().find(_0x4a5674 => _0x25e9e6(_0x4a5674) === _0x3d3ba3) || null;
  }
  function _0x484b54(_0x3d8bd1) {
    if (!_0x3d8bd1) {
      return false;
    }
    const _0xe1f10b = _0x3fbd69(_0x3d8bd1);
    const {
      baseUrlEl: baseUrlEl,
      apiKeyEl: apiKeyEl,
      documentationUrlEl: documentationUrlEl
    } = _0x558f19(_0x3d8bd1);
    return !_0xe1f10b.provider && !_0xe1f10b.discovery && !_0xe1f10b.titleText && !String(baseUrlEl?.value || "").trim() && !String(apiKeyEl?.value || "").trim() && !String(documentationUrlEl?.value || "").trim() && !_0xe1f10b.documentationDocument;
  }
  function _0x4ee5d2() {
    return _0x35b743().find(_0x484b54) || null;
  }
  function _0x1d2604() {
    const {
      editorListEl: editorListEl,
      addBtnEl: addBtnEl
    } = _0x182af1();
    if (!editorListEl) {
      return null;
    }
    const _0x54b3ab = _0xe7c48a();
    editorListEl.insertBefore(_0x54b3ab, addBtnEl || null);
    return _0x54b3ab;
  }
  function _0x170da6(_0x25f5b4 = {}) {
    return getCustomProviderManifestUpstreamModelId(_0x25f5b4);
  }
  function _0x34f2ca(_0x49b864 = {}) {
    const _0x3c82f9 = Array.isArray(_0x49b864?.models) ? _0x49b864.models.map(_0x530c41 => {
      const capability = _0x530c41?.extensions?.customProvider?.capability || {};
      return {
        upstreamModelId: _0x170da6(_0x530c41),
        kind: String(_0x530c41?.kind || "").trim().toLowerCase(),
        isSaved: true,
        capabilityStatus: String(capability?.status || "unverified").trim().toLowerCase(),
        capabilitySource: String(capability?.source || "stored-bundle").trim()
      };
    }).filter(_0x4c55ff => _0x4c55ff.upstreamModelId && _0x4c55ff.kind) : [];
    return {
      provider: _0x49b864?.provider || {},
      models: _0x3c82f9,
      unknown: []
    };
  }
  function _0x192997(_0x98ff4, _0x540be6 = {}) {
    if (!_0x98ff4) {
      return;
    }
    const _0x16b3a4 = _0x540be6?.bundle && typeof _0x540be6.bundle === "object" ? _0x540be6.bundle : {};
    const _0x56a12a = _0x3a0f45(_0x540be6);
    if (!_0x56a12a.providerId) {
      return;
    }
    const _0x2e1168 = _0x34f2ca(_0x16b3a4);
    _0x2e1168.provider = _0x56a12a;
    const _0x412f36 = _0x3fbd69(_0x98ff4);
    const _0x52df1f = _0x25e9e6(_0x98ff4);
    const titleManuallyEdited = _0x52df1f === _0x56a12a.providerId && _0x412f36.titleManuallyEdited && _0xc05002(_0x412f36.titleText);
    const _0x3f0447 = _0x52df1f === _0x56a12a.providerId && !!_0x412f36.documentationDocument;
    const {
      baseUrlEl: baseUrlEl,
      apiKeyEl: apiKeyEl,
      documentationUrlEl: documentationUrlEl,
      documentationFileEl: documentationFileEl
    } = _0x558f19(_0x98ff4);
    const _0x5f0885 = configSnapshot?.providers?.[_0x56a12a.providerId] || {};
    if (baseUrlEl) {
      baseUrlEl.value = _0x56a12a.baseUrl || _0x5f0885.apiUrl || "";
    }
    if (apiKeyEl) {
      apiKeyEl.value = _0x5f0885.apiKey || "";
    }
    if (documentationUrlEl && !_0x3f0447) {
      documentationUrlEl.value = String(_0x56a12a.documentationUrl || _0x5f0885.documentationUrl || "").trim();
    }
    if (!_0x3f0447) {
      if (documentationFileEl) {
        documentationFileEl.value = "";
      }
      _0x412f36.documentationDocument = null;
    }
    _0x98ff4.dataset.customProviderProviderId = _0x56a12a.providerId;
    _0x98ff4.dataset.customProviderSyncedBundle = "true";
    _0x412f36.provider = _0x56a12a;
    _0x412f36.discovery = _0x2e1168;
    _0x412f36.isAddingModels = false;
    const _0x29d303 = _0x2e1168.unknown.length > 0;
    _0x412f36.activeKindFilter = CUSTOM_PROVIDER_FILTER_KINDS.includes(_0x412f36.activeKindFilter) && (_0x412f36.activeKindFilter !== "unknown" || _0x29d303) ? _0x412f36.activeKindFilter : "all";
    _0x412f36.selectedModelKeys = new Set(_0x5dd623(_0x98ff4, _0x2e1168.models).map(_0xc6fd2d));
    _0x412f36.assignedModelKinds = new Map();
    if (!titleManuallyEdited) {
      _0x1841dc(_0x98ff4, _0x56a12a.name, {
        manual: true
      });
    } else {
      _0x3a5a33(_0x98ff4);
    }
    _0x4934a9(_0x98ff4, _0x2e1168, _0x56a12a);
  }
  function _0x523cfe(_0x1510dd) {
    if (!_0x1510dd) {
      return;
    }
    if (_0x35b743().length <= 1) {
      _0x5efb21(_0x1510dd);
      _0x2675fa(_0x1510dd, {
        clearStatus: true
      });
      return;
    }
    _0x1ec207(_0x1510dd);
  }
  function _0x3a6997(_0xcaa7db = []) {
    const {
      editorListEl: editorListEl
    } = _0x182af1();
    if (!editorListEl) {
      return;
    }
    const _0x3694b7 = (Array.isArray(_0xcaa7db) ? _0xcaa7db : []).filter(_0xfa1d79 => _0xfa1d79?.bundle && _0x3a0f45(_0xfa1d79).providerId);
    const set = new Set(_0x3694b7.map(_0x172994 => _0x3a0f45(_0x172994).providerId));
    _0x3694b7.forEach(_0x5b491a => {
      const _0x3e45d4 = _0x3a0f45(_0x5b491a);
      const _0x4308f1 = _0x215003(_0x3e45d4.providerId) || _0x4ee5d2() || _0x1d2604();
      _0x192997(_0x4308f1, _0x5b491a);
    });
    _0x35b743().forEach(_0x41445c => {
      const _0x19d2d7 = _0x25e9e6(_0x41445c);
      if (_0x41445c.dataset?.customProviderSyncedBundle === "true" && _0x19d2d7 && !set.has(_0x19d2d7)) {
        _0x523cfe(_0x41445c);
      }
    });
    if (_0x35b743().length === 0) {
      _0x1d2604();
    }
    _0xa3131c();
    _0xe18797();
    _0x4e8955(_0x510f24());
  }
  function _0x51ae8b(_0x2f31f8 = {}) {
    getRememberedCustomProviderConfigs(_0x2f31f8).forEach(config => {
      const _0x557786 = _0x215003(config.providerId) || _0x4ee5d2() || _0x1d2604();
      if (!_0x557786) {
        return;
      }
      const _0x5f502c = _0x3fbd69(_0x557786);
      const {
        baseUrlEl: baseUrlEl,
        apiKeyEl: apiKeyEl,
        documentationUrlEl: documentationUrlEl
      } = _0x558f19(_0x557786);
      if (baseUrlEl) {
        baseUrlEl.value = config.baseUrl;
      }
      if (apiKeyEl) {
        apiKeyEl.value = config.apiKey;
      }
      if (documentationUrlEl && !_0x5f502c.documentationDocument) {
        documentationUrlEl.value = config.documentationUrl;
      }
      _0x557786.dataset.customProviderProviderId = config.providerId;
      if (!_0x5f502c.provider) {
        _0x5f502c.provider = {
          providerId: config.providerId,
          name: config.name,
          baseUrl: config.baseUrl,
          documentationUrl: config.documentationUrl
        };
      }
      if (!_0x5f502c.discovery) {
        _0x1841dc(_0x557786, config.name, {
          manual: true
        });
      }
    });
    _0x35b743().forEach(_0x1a1eb0 => {
      const _0x1548f0 = _0x25e9e6(_0x1a1eb0);
      if (!_0x1548f0) {
        return;
      }
      const _0x4b3a29 = _0x2f31f8?.[_0x1548f0] || {};
      const {
        baseUrlEl: baseUrlEl,
        apiKeyEl: apiKeyEl,
        documentationUrlEl: documentationUrlEl
      } = _0x558f19(_0x1a1eb0);
      if (baseUrlEl && _0x4b3a29.apiUrl) {
        baseUrlEl.value = _0x4b3a29.apiUrl;
      }
      if (apiKeyEl && _0x4b3a29.apiKey) {
        apiKeyEl.value = _0x4b3a29.apiKey;
      }
      if (documentationUrlEl && !_0x3fbd69(_0x1a1eb0).documentationDocument && _0x4b3a29.documentationUrl) {
        documentationUrlEl.value = _0x4b3a29.documentationUrl;
      }
    });
    _0xa3131c();
    _0xe18797();
    _0x4e8955(_0x510f24());
  }
  function _0x5ebecb(_0x592076 = {}) {
    const bundle = _0x592076?.bundle;
    const _0x3971e3 = String(_0x592076?.sourceId || bundle?.sourceId || "").trim();
    if (!_0x3971e3 || !bundle) {
      return false;
    }
    let _0x17ec56 = false;
    const _0x2b4e6f = map.get(_0x3971e3);
    if (_0x2b4e6f) {
      try {
        unregisterManifestBundle(_0x2b4e6f);
        _0x17ec56 = true;
      } catch (error_44edce) {
        console.warn("[Custom Provider] unregister previous bundle failed:", error_44edce);
      }
    }
    try {
      registerManifestBundle(bundle);
      map.set(_0x3971e3, bundle);
      _0x17ec56 = true;
    } catch (error_4886a9) {
      console.warn("[Custom Provider] register bundle failed:", error_4886a9);
      map.delete(_0x3971e3);
    }
    return _0x17ec56;
  }
  function _0x5f24a3(_0x34cf76 = []) {
    let _0xadc44d = false;
    const set = new Set();
    _0x34cf76.forEach(_0x37af3e => {
      const bundle = _0x37af3e?.bundle;
      const _0x35acd8 = String(_0x37af3e?.sourceId || bundle?.sourceId || "").trim();
      if (!_0x35acd8 || !bundle) {
        return;
      }
      set.add(_0x35acd8);
      if (_0x5ebecb(_0x37af3e)) {
        _0xadc44d = true;
      }
    });
    [...map.entries()].forEach(([_0x543f07, _0x2a8976]) => {
      if (set.has(_0x543f07)) {
        return;
      }
      try {
        unregisterManifestBundle(_0x2a8976);
        _0xadc44d = true;
      } catch (error_47b944) {
        console.warn("[Custom Provider] unregister stale bundle failed:", error_47b944);
      }
      map.delete(_0x543f07);
    });
    return _0xadc44d;
  }
  function _0x5b5b0f(_0x3ab39d, _0x2bfe66, _0x3dc086, _0x28d3c3 = {}) {
    const _0x4d5681 = _0x2bfe66?.item && typeof _0x2bfe66.item === "object" ? _0x2bfe66.item : {};
    const _0x4962b1 = _0x4d5681?.bundle && typeof _0x4d5681.bundle === "object" ? _0x4d5681.bundle : _0x3dc086;
    const _0xb916f = String(_0x4d5681?.sourceId || _0x4962b1?.sourceId || "").trim();
    const _0x249600 = {
      ..._0x4d5681,
      sourceId: _0xb916f,
      bundle: _0x4962b1
    };
    const _0x3f1137 = _0x3fbd69(_0x3ab39d);
    _0x3f1137.discovery = mergeCustomProviderDiscoveryCapabilities(_0x3f1137.discovery, _0x4962b1);
    _0x3f1137.provider = {
      ...(_0x3f1137.provider || {}),
      ...(_0x4962b1?.provider || {}),
      ...(_0x28d3c3 || {})
    };
    _0x3f1137.isAddingModels = false;
    _0x3ab39d.dataset.customProviderProviderId = String(_0x3f1137.provider?.providerId || "").trim();
    _0x3ab39d.dataset.customProviderSyncedBundle = "true";
    if (_0x5ebecb(_0x249600)) {
      _0x5149ec?.();
    }
    return _0x4962b1;
  }
  async function _0x30a2ff(_0x2cb662 = {}) {
    const _0x44a0a2 = !!_0x2cb662.silent;
    if (typeof _0x2f7f81 !== "function") {
      if (!_0x44a0a2) {
        _0x1a03b8("danger", trCustomProvider("apiUnsupported"));
      }
      return [];
    }
    try {
      const _0x1ead1f = await _0x2f7f81();
      const _0x37dac5 = Array.isArray(_0x1ead1f?.items) ? _0x1ead1f.items : [];
      const _0x13bb7a = _0x5f24a3(_0x37dac5);
      _0x3a6997(_0x37dac5);
      if (_0x13bb7a) {
        _0x5149ec?.();
      }
      if (!_0x44a0a2) {
        _0x1a03b8("", "");
      }
      return _0x37dac5;
    } catch (error_1d8272) {
      const _0x25c476 = trCustomProvider("loadBundlesFailed", {
        error: error_1d8272?.message || trApiInput("diagnostics.unknownError")
      });
      if (!_0x44a0a2) {
        _0x1a03b8("danger", trApiInput("diagnostics.failed"), _0x25c476);
        _0xc7b3c8.showToast?.(_0x25c476, "error");
      }
      return [];
    }
  }
  async function _0x30869f(config = {}, _0x5d1e8f = "") {
    if (typeof _0x580e8b !== "function") {
      return;
    }
    const _0x2df86c = String(config.providerId || "").trim();
    if (!_0x2df86c) {
      return;
    }
    const _0x5717b0 = {
      ...(configSnapshot?.providers || {})
    };
    _0x5717b0[_0x2df86c] = {
      ...(_0x5717b0[_0x2df86c] || {}),
      apiUrl: String(config.baseUrl || config.apiUrl || "").trim(),
      apiKey: String(_0x5d1e8f || "").trim(),
      label: String(config.name || _0x2df86c).trim(),
      documentationUrl: String(config.documentationUrl || "").trim()
    };
    const _0x28c208 = {
      ...(configSnapshot || {}),
      providers: _0x5717b0
    };
    await _0x580e8b(_0x28c208);
    _0x576ab5(_0x28c208);
    syncModelServiceReadinessSummary(_0x28c208);
    _0x5149ec?.();
  }
  function _0x2af58f(_0x3b8a1b, _0x255fe6 = {}) {
    return _0xc05002(_0x6b9c13(_0x3b8a1b)) || String(_0x255fe6.name || "").trim() || _0x3eb186(_0x255fe6.baseUrl);
  }
  function _0x2be44f(_0xaecf47 = null) {
    if (typeof _0xc7b3c8.openSubscriptionDialog === "function") {
      _0xc7b3c8.openSubscriptionDialog({
        modelId: CUSTOM_PROVIDER_VIP_MODEL_ID,
        provider: "aicanvas",
        onSuccess: _0xaecf47
      });
      return;
    }
    _0xc7b3c8.showToast?.(trCustomProvider("vipRequired"), "warn");
  }
  function _0x3caa61(_0xca45d6 = null) {
    const subscription = _0x3a309c?.getStateRaw?.().subscription || {};
    if (isCustomProviderAccessAllowed(subscription)) {
      return true;
    }
    _0x2be44f(_0xca45d6);
    return false;
  }
  async function _0x43ea6a(_0x347d99, _0x8aeb90) {
    if (!_0x3caa61(() => {
      _0x43ea6a(_0x347d99, _0x8aeb90).catch(() => {});
    })) {
      return;
    }
    if (typeof _0x280dbb !== "function") {
      _0x1a03b8("danger", trCustomProvider("apiUnsupported"));
      _0xc7b3c8.showToast?.(trCustomProvider("apiUnsupported"), "error");
      return;
    }
    _0x2675fa(_0x347d99);
    const _0x338f41 = _0x2db9fa(_0x347d99);
    if (!_0x338f41.baseUrl || !_0x338f41.apiKey) {
      const {
        baseUrlEl: baseUrlEl,
        apiKeyEl: apiKeyEl
      } = _0x558f19(_0x347d99);
      _0x1a03b8("danger", trApiInput("diagnostics.failed"));
      _0xc7b3c8.showToast?.(trCustomProvider("fillRequired"), "warn");
      if (!_0x338f41.baseUrl) {
        baseUrlEl?.focus?.();
      } else {
        apiKeyEl?.focus?.();
      }
      return;
    }
    if (_0x34d05b(_0x347d99, _0x338f41.providerId)) {
      return;
    }
    const _0x566bf6 = _0x50c248(_0x8aeb90, trCustomProvider("discovering"));
    try {
      _0x1a03b8("testing", trCustomProvider("discovering"));
      const {
        documentationDocument: documentationDocument,
        ..._0x56720a
      } = _0x338f41;
      const _0x14a1a2 = _0x1fc148(_0x338f41.providerId);
      const _0x48b107 = await _0x280dbb(_0x56720a);
      const _0x17602a = mergeCustomProviderDiscoveryCapabilities(_0x48b107, _0x14a1a2);
      const _0x33e4c1 = {
        ...(_0x17602a.provider || {}),
        name: _0x338f41.name,
        providerId: _0x338f41.providerId,
        baseUrl: _0x17602a.provider?.baseUrl || _0x338f41.baseUrl,
        documentationUrl: _0x338f41.documentationUrl || _0x17602a.provider?.documentationUrl || ""
      };
      _0x56a95d(_0x347d99, _0x33e4c1.name);
      const _0x6b4cb0 = {
        ..._0x33e4c1,
        name: _0x2af58f(_0x347d99, _0x33e4c1)
      };
      await _0x30869f(_0x6b4cb0, _0x338f41.apiKey);
      _0x347d99.dataset.customProviderProviderId = _0x6b4cb0.providerId;
      delete _0x347d99.dataset.customProviderSyncedBundle;
      _0x2f71be(_0x347d99);
      const _0x23ce12 = _0x3fbd69(_0x347d99);
      _0x23ce12.discovery = _0x17602a;
      _0x23ce12.provider = _0x6b4cb0;
      _0x23ce12.isAddingModels = true;
      const _0x5c8077 = _0x558f19(_0x347d99);
      if (_0x5c8077.baseUrlEl) {
        _0x5c8077.baseUrlEl.value = _0x6b4cb0.baseUrl;
      }
      if (_0x5c8077.documentationUrlEl && !_0x23ce12.documentationDocument) {
        _0x5c8077.documentationUrlEl.value = _0x6b4cb0.documentationUrl;
      }
      _0x4934a9(_0x347d99, _0x17602a, _0x6b4cb0);
      _0xe18797();
      const _0x271bcd = _0x4865f3(_0x17602a);
      const _0x57036f = _0x5dd623(_0x347d99, _0x271bcd).length;
      if (_0x57036f === 0) {
        const _0x251f15 = trCustomProvider("configSavedNoSupportedModels");
        _0x1a03b8("partial", _0x251f15);
        _0xc7b3c8.showToast?.(_0x251f15, "warn", 9000);
        return;
      }
      _0x1a03b8(_0x17602a.warnings?.length ? "partial" : "success", trCustomProvider("resultSummary", {
        count: _0x271bcd.length,
        supported: _0x57036f,
        unknown: Array.isArray(_0x17602a.unknown) ? _0x17602a.unknown.length : 0
      }), _0x17602a.warnings?.length ? trCustomProvider("sourceIncomplete") : "");
    } catch (error_443df0) {
      const _0x4f9d31 = trCustomProvider("saveFailed", {
        error: error_443df0?.message || trApiInput("diagnostics.unknownError")
      });
      _0x1a03b8("danger", trApiInput("diagnostics.failed"), _0x4f9d31);
      _0xc7b3c8.showToast?.(_0x4f9d31, "error", 9000);
    } finally {
      _0x566bf6();
    }
  }
  async function _0xe819fb(_0x126ac0, _0x261af2) {
    if (!_0x3caa61(() => {
      _0xe819fb(_0x126ac0, _0x261af2).catch(() => {});
    })) {
      return;
    }
    if (typeof _0x4fbe39 !== "function" || typeof _0x312285 !== "function" || typeof _0x3efd0d !== "function") {
      _0x1a03b8("danger", trCustomProvider("apiUnsupported"));
      _0xc7b3c8.showToast?.(trCustomProvider("apiUnsupported"), "error");
      return;
    }
    const _0x5ab26d = _0x331750(_0x126ac0);
    if (_0x5ab26d.length === 0) {
      _0xc7b3c8.showToast?.(trCustomProvider("noModelsSelected"), "warn");
      return;
    }
    const _0xdf7ebf = _0x2db9fa(_0x126ac0);
    if (_0x34d05b(_0x126ac0, _0xdf7ebf.providerId)) {
      return;
    }
    const _0x46fc23 = _0x3fbd69(_0x126ac0);
    const _0x3d4497 = {
      ...(_0x46fc23.provider || {}),
      name: _0x2af58f(_0x126ac0, _0x46fc23.provider),
      providerId: _0x46fc23.provider?.providerId || _0xdf7ebf.providerId,
      baseUrl: _0x46fc23.provider?.baseUrl || _0xdf7ebf.baseUrl,
      documentationUrl: _0xdf7ebf.documentationUrl
    };
    const _0x4a5f10 = _0x1fc148(_0x3d4497.providerId);
    const _0x4296e8 = _0x50c248(_0x261af2, trCustomProvider("validating"));
    try {
      _0x1a03b8("testing", trCustomProvider("validating"));
      const _0x2842de = await _0x4fbe39({
        provider: _0x3d4497,
        models: _0x5ab26d
      });
      const _0x37ff76 = mergeCustomProviderRecognizedProfiles(_0x2842de?.bundle, _0x4a5f10);
      const _0x4dd214 = Array.isArray(_0x37ff76?.models) ? _0x37ff76.models.length : 0;
      if (_0x4dd214 === 0) {
        throw new Error(trCustomProvider("noSupportedModels"));
      }
      const _0xd4ee02 = await _0x312285(_0x37ff76);
      if (!_0xd4ee02?.ok) {
        throw new Error(Array.isArray(_0xd4ee02?.errors) && _0xd4ee02.errors.length ? _0xd4ee02.errors.join("; ") : trApiInput("diagnostics.failed"));
      }
      const bundle = _0xd4ee02.bundle || _0x37ff76;
      await _0x30869f(_0x3d4497, _0xdf7ebf.apiKey);
      const _0x4122d8 = await _0x3efd0d(bundle);
      const _0x499c38 = _0x5b5b0f(_0x126ac0, _0x4122d8, bundle, _0x3d4497);
      _0x5d00d3(_0x126ac0, _0x46fc23.discovery, _0x46fc23.provider);
      const customProviderSaveStatus = getCustomProviderSaveStatus(_0x499c38?.models);
      const _0x4756b2 = trCustomProvider(customProviderSaveStatus.key, customProviderSaveStatus);
      _0x1a03b8("success", _0x4756b2);
      _0xc7b3c8.showToast?.(_0x4756b2, "success");
    } catch (error_55b00e) {
      const _0x10609f = trCustomProvider("saveFailed", {
        error: error_55b00e?.message || trApiInput("diagnostics.unknownError")
      });
      _0x1a03b8("danger", trApiInput("diagnostics.failed"), _0x10609f);
      _0xc7b3c8.showToast?.(_0x10609f, "error", 9000);
    } finally {
      _0x4296e8();
    }
  }
  function error_2f41c2(_0x3c9c65) {
    const message = _0x3c9c65?.message || trApiInput("diagnostics.unknownError");
    const _0x34d3e3 = message.includes("Automatic API documentation discovery failed") ? trCustomProvider("documentationAutoDiscoveryFailed") : message;
    const _0x5580a2 = trCustomProvider("parameterVerificationFailed", {
      error: _0x34d3e3
    });
    console.error("[Custom Provider] 模型参数验证失败:", _0x3c9c65);
    try {
      _0x1a03b8("danger", _0x5580a2, _0x34d3e3);
    } catch (error_4b6529) {
      console.error("[Custom Provider] 无法更新参数验证状态:", error_4b6529);
    }
    let _0x28249a = false;
    try {
      if (typeof _0xc7b3c8.showToast === "function") {
        _0xc7b3c8.showToast(_0x5580a2, "error", 9000);
        _0x28249a = true;
      }
    } catch (error_492e1e) {
      console.error("[Custom Provider] 无法显示参数验证提示:", error_492e1e);
    }
    if (!_0x28249a) {
      try {
        showError?.(_0x5580a2);
      } catch (error_502510) {
        console.error("[Custom Provider] 无法显示参数验证错误:", error_502510);
      }
    }
  }
  async function _0x2ee52b(_0x3c4da6, _0x8b2f10) {
    try {
      await _0x280fba(_0x3c4da6, _0x8b2f10);
    } catch (error_2f1196) {
      error_2f41c2(error_2f1196);
    }
  }
  async function _0x280fba(_0x118c8c, _0xff563f) {
    if (!_0x3caa61(() => {
      _0x2ee52b(_0x118c8c, _0xff563f).catch(error_2f41c2);
    })) {
      return;
    }
    if (typeof _0x1d89c6 !== "function" || typeof _0x4fbe39 !== "function" || typeof _0x312285 !== "function" || typeof _0x3efd0d !== "function") {
      _0x1a03b8("danger", trCustomProvider("apiUnsupported"));
      _0xc7b3c8.showToast?.(trCustomProvider("apiUnsupported"), "error");
      return;
    }
    const _0x4f800e = _0x2db9fa(_0x118c8c);
    const _0x3a33d2 = _0x331750(_0x118c8c);
    if (_0x3a33d2.length === 0) {
      const _0x1ea7f6 = trCustomProvider("noModelsSelected");
      _0x1a03b8("partial", _0x1ea7f6);
      _0xc7b3c8.showToast?.(_0x1ea7f6, "warn");
      return;
    }
    const _0x5dbc57 = _0x3a33d2;
    const _0x3ce957 = _0x3fbd69(_0x118c8c);
    if (_0x34d05b(_0x118c8c, _0x4f800e.providerId)) {
      return;
    }
    const _0x3502d5 = {
      ...(_0x3ce957.provider || {}),
      name: _0x2af58f(_0x118c8c, _0x3ce957.provider),
      providerId: _0x3ce957.provider?.providerId || _0x4f800e.providerId,
      baseUrl: _0x3ce957.provider?.baseUrl || _0x4f800e.baseUrl,
      documentationUrl: _0x4f800e.documentationUrl
    };
    const _0x69962 = _0x1fc148(_0x3502d5.providerId);
    const {
      resultEl: resultEl
    } = _0x4edf5d(_0x118c8c);
    const _0x1cb755 = captureCustomProviderModelSelectionScroll(resultEl);
    _0x3ce957.verifyingModelKeys = new Set(_0x3a33d2.map(_0xc6fd2d).filter(Boolean));
    _0x4934a9(_0x118c8c, _0x3ce957.discovery, _0x3ce957.provider);
    restoreCustomProviderModelSelectionScroll(resultEl, _0x1cb755);
    const _0x2c810e = _0x50c248(_0xff563f, trCustomProvider("verifyingParameters"));
    try {
      _0x1a03b8("testing", trCustomProvider("analyzingDocumentation"));
      const _0x8425fb = await _0x1d89c6({
        apiKey: _0x4f800e.apiKey,
        provider: _0x3502d5,
        models: _0x5dbc57,
        documentationUrl: _0x4f800e.documentationUrl,
        documentationDocument: _0x4f800e.documentationDocument
      });
      if (_0x8425fb?.agentUnavailable) {
        throw new Error(trCustomProvider("documentationAgentUnavailable"));
      }
      if (!_0x8425fb?.bundle) {
        throw new Error(trCustomProvider("documentationNoMatchingProfile"));
      }
      const _0x4d4efd = Number(_0x8425fb?.analysis?.documentedModels || 0);
      if (_0x4d4efd <= 0) {
        throw new Error(trCustomProvider(resolveCustomProviderDocumentationFailureKey(_0x8425fb?.analysis)));
      }
      const _0x5e2c1b = await _0x4fbe39({
        provider: _0x3502d5,
        models: _0x3a33d2
      });
      const _0x3ca409 = mergeCustomProviderRecognizedProfiles(_0x5e2c1b?.bundle, _0x69962);
      const _0x17bbce = mergeCustomProviderRecognizedProfiles(_0x3ca409, _0x8425fb.bundle);
      const _0x4249b5 = await _0x312285(_0x17bbce);
      if (!_0x4249b5?.ok) {
        throw new Error(Array.isArray(_0x4249b5?.errors) && _0x4249b5.errors.length ? _0x4249b5.errors.join("; ") : trApiInput("diagnostics.failed"));
      }
      const bundle = _0x4249b5.bundle || _0x17bbce;
      await _0x30869f(_0x3502d5, _0x4f800e.apiKey);
      const _0xf87941 = await _0x3efd0d(bundle);
      const _0x2ba968 = _0x5b5b0f(_0x118c8c, _0xf87941, bundle, _0x3502d5);
      const _0x49d29a = Array.isArray(_0x2ba968?.models) ? _0x2ba968.models.length : 0;
      const _0x5495e6 = (Array.isArray(_0x2ba968?.models) ? _0x2ba968.models : []).filter(isCustomProviderModelCapabilityRecognized).length;
      const _0x539a0f = Number(_0x8425fb?.analysis?.agentRepairAttempts || 0) > 0;
      const _0x5333c8 = _0x5495e6 < _0x49d29a ? _0x539a0f ? "parametersVerifiedPartialAfterRepair" : "parametersVerifiedPartial" : _0x539a0f ? "parametersVerifiedAfterRepair" : "parametersVerified";
      const _0x366139 = trCustomProvider(_0x5333c8, {
        count: _0x49d29a,
        documented: _0x5495e6
      });
      _0x1a03b8(_0x5495e6 < _0x49d29a ? "partial" : "success", _0x366139);
      _0xc7b3c8.showToast?.(_0x366139, _0x5495e6 < _0x49d29a ? "warn" : "success", _0x5495e6 < _0x49d29a ? 9000 : undefined);
    } finally {
      _0x3ce957.verifyingModelKeys = new Set();
      _0x4934a9(_0x118c8c, _0x3ce957.discovery, _0x3ce957.provider);
      restoreCustomProviderModelSelectionScroll(resultEl, _0x1cb755);
      _0x2c810e();
    }
  }
  function _0x5c71eb() {
    const {
      cardEl: cardEl,
      editorEl: editorEl
    } = _0x182af1();
    if (!cardEl) {
      return;
    }
    _0x52fd72();
    editorEl?.addEventListener("focusin", _0x34af7c => {
      const _0x49cffa = _0x34af7c.target?.closest?.("[data-custom-provider-editor-id]");
      if (_0x49cffa && editorEl.contains(_0x49cffa)) {
        _0x2675fa(_0x49cffa);
      }
    });
    editorEl?.addEventListener("wheel", _0x1f3709 => handleCustomProviderResultWheel(_0x1f3709, editorEl), {
      passive: false
    });
    editorEl?.addEventListener("click", event => {
      const _0x3eba5f = event.target?.closest?.("[data-custom-provider-editor-id]");
      if (_0x3eba5f && editorEl.contains(_0x3eba5f)) {
        _0x2675fa(_0x3eba5f);
      }
      const _0x4bd8f5 = event.target?.closest?.("[data-custom-provider-add]");
      if (_0x4bd8f5 && editorEl.contains(_0x4bd8f5)) {
        _0x507874();
        return;
      }
      const element_1bb54e = event.target?.closest?.("[data-custom-provider-delete]");
      if (element_1bb54e && editorEl.contains(element_1bb54e)) {
        const _0x5606b2 = element_1bb54e.closest("[data-custom-provider-editor-id]");
        _0x1aa61d(_0x5606b2, element_1bb54e).catch(() => {});
        return;
      }
      const element_4c6026 = event.target?.closest?.("[data-custom-provider-select-document]");
      if (element_4c6026 && editorEl.contains(element_4c6026)) {
        const _0xd198e2 = element_4c6026.closest("[data-custom-provider-editor-id]");
        const {
          documentationFileEl: documentationFileEl
        } = _0x558f19(_0xd198e2);
        if (documentationFileEl) {
          documentationFileEl.value = "";
        }
        documentationFileEl?.click?.();
        return;
      }
      const element_f8cfef = event.target?.closest?.("[data-custom-provider-discover]");
      if (element_f8cfef && editorEl.contains(element_f8cfef)) {
        const _0x178391 = element_f8cfef.closest("[data-custom-provider-editor-id]");
        _0x43ea6a(_0x178391, element_f8cfef).catch(() => {});
        return;
      }
      const element_2b8657 = event.target?.closest?.("[data-custom-provider-save-selected]");
      if (element_2b8657 && editorEl.contains(element_2b8657)) {
        const _0xeea13c = element_2b8657.closest("[data-custom-provider-editor-id]");
        _0xe819fb(_0xeea13c, element_2b8657).catch(() => {});
        return;
      }
      const element_30a2ca = event.target?.closest?.("[data-custom-provider-verify-params]");
      if (element_30a2ca && editorEl.contains(element_30a2ca)) {
        const _0x517639 = element_30a2ca.closest("[data-custom-provider-editor-id]");
        _0x2ee52b(_0x517639, element_30a2ca).catch(error_2f41c2);
        return;
      }
      const element_45daee = event.target?.closest?.("[data-custom-provider-kind-filter]");
      if (element_45daee && editorEl.contains(element_45daee)) {
        const _0x5799df = element_45daee.closest("[data-custom-provider-editor-id]");
        const _0x16807e = String(element_45daee.dataset.customProviderKindFilter || "all");
        if (!CUSTOM_PROVIDER_FILTER_KINDS.includes(_0x16807e)) {
          return;
        }
        const _0x5282ab = _0x3fbd69(_0x5799df);
        _0x5282ab.activeKindFilter = _0x16807e;
        _0x5282ab.provider = {
          ...(_0x5282ab.provider || {}),
          name: _0x2af58f(_0x5799df, _0x5282ab.provider)
        };
        _0x4934a9(_0x5799df, _0x5282ab.discovery, _0x5282ab.provider);
        return;
      }
      const element_39c9b3 = event.target?.closest?.("[data-custom-provider-assign-kind]");
      if (element_39c9b3 && editorEl.contains(element_39c9b3)) {
        event.preventDefault();
        event.stopPropagation();
        const _0x1396ed = element_39c9b3.closest("[data-custom-provider-editor-id]");
        const _0x410da3 = element_39c9b3.closest("[data-custom-provider-model-kind-toolbar]");
        const _0x455a1a = String(_0x410da3?.dataset.customProviderModelKindToolbar || "");
        const _0x4995fb = String(element_39c9b3.dataset.customProviderAssignKind || "");
        if (!_0x1396ed || !_0x455a1a || !CUSTOM_PROVIDER_SELECTABLE_KINDS.includes(_0x4995fb)) {
          return;
        }
        const _0x543d14 = _0x3fbd69(_0x1396ed);
        _0x543d14.assignedModelKinds.set(_0x455a1a, _0x4995fb);
        _0x543d14.selectedModelKeys.add(_0x455a1a);
        delete _0x1396ed.dataset.customProviderSyncedBundle;
        _0x5d00d3(_0x1396ed, _0x543d14.discovery, _0x543d14.provider);
        return;
      }
    });
    editorEl?.addEventListener("dblclick", _0x648ac5 => {
      const element_1495f8 = _0x648ac5.target?.closest?.("[data-custom-provider-editor-tab]");
      if (!element_1495f8 || !editorEl.contains(element_1495f8)) {
        return;
      }
      const _0x40a971 = element_1495f8.closest("[data-custom-provider-editor-id]");
      _0x2675fa(_0x40a971);
      _0x484f28(_0x40a971);
    });
    editorEl.addEventListener("change", _0x3c9561 => {
      const element_29614f = _0x3c9561.target?.closest?.("[data-custom-provider-documentation-file]");
      if (element_29614f && editorEl.contains(element_29614f)) {
        const _0x242749 = element_29614f.closest("[data-custom-provider-editor-id]");
        _0x5a67b3(_0x242749, element_29614f).catch(() => {});
        return;
      }
      const element_236639 = _0x3c9561.target?.closest?.("[data-custom-provider-model-checkbox]");
      if (!element_236639 || !editorEl.contains(element_236639)) {
        return;
      }
      const element_323599 = element_236639.closest("[data-custom-provider-model-key]");
      const _0x3f8cb8 = element_236639.closest("[data-custom-provider-editor-id]");
      if (element_323599 && _0x3f8cb8) {
        const _0x49fd10 = String(element_323599.dataset.customProviderModelKey || "");
        if (!_0x49fd10) {
          return;
        }
        const _0x514d90 = _0x3fbd69(_0x3f8cb8);
        const _0x3a91ef = String(element_323599.dataset.customProviderDetectedKind || "unknown");
        const _0x1337b6 = !!element_236639.checked;
        const customProviderModelSelectionState = applyCustomProviderModelSelectionState(_0x514d90, {
          modelKey: _0x49fd10,
          detectedKind: _0x3a91ef,
          selected: _0x1337b6
        });
        delete _0x3f8cb8.dataset.customProviderSyncedBundle;
        if (customProviderModelSelectionState) {
          _0x5d00d3(_0x3f8cb8, _0x514d90.discovery, _0x514d90.provider);
          return;
        }
        element_323599.classList.toggle("is-selected", _0x1337b6);
        _0x3d7a4f(_0x3f8cb8);
      }
    });
    editorEl.addEventListener("input", _0x219a29 => {
      const element_3322a8 = _0x219a29.target?.closest?.("[data-custom-provider-documentation-url]");
      if (!element_3322a8 || !editorEl.contains(element_3322a8)) {
        return;
      }
      const _0x3e70e1 = element_3322a8.closest("[data-custom-provider-editor-id]");
      if (_0x3fbd69(_0x3e70e1).documentationDocument) {
        _0x497553(_0x3e70e1);
      }
    });
    trackRuntimeManifestLoad(_0x30a2ff({
      silent: true
    })).catch(() => {});
  }
  return {
    init: _0x5c71eb,
    refreshBundles: _0x30a2ff,
    syncConfigSnapshot(_0x5ec322) {
      configSnapshot = _0x5ec322 || {};
    },
    syncDefaults: _0x335ba9,
    syncEditorCredentials: _0x51ae8b
  };
}
