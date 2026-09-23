export * from "../../services/providerConnectionVerification.js";
import { t } from "../../i18n/index.js";
import { PROVIDERS_META, resolveProviderApiRoute } from "../providers.js";
import { createApiRouteSelection } from "../settings/apiRouteSelection.js";
import { bindVolcengineSpeechApiKeyGuideTriggers } from "../volcengineSpeechApiKeyGuide.js";
import { bindRunningHubApiKeyGuideTriggers } from "../runningHubApiKeyGuide.js";
import { bindProviderApiKeyGuideTriggers } from "../providerApiKeyGuide.js";
import { formatProviderDiagnosticDetail, isProviderConnectionVerified, mergeCurrentProviderConnectionResults, reconcileProviderConnectionVerification, shouldPersistProviderConnectionResult } from "../../services/providerConnectionVerification.js";
import { createRunningHubDefaultSiteSettings } from "../settings/runningHubDefaultSiteSettings.js";
import { bindModelCatalogProviderCardVisibility } from "./modelCatalogProviderCard.js";
import { createApiConfigAutoSaveController } from "./apiConfigAutoSave.js";
import { createApiConfigSavePresentation } from "../settings/apiConfigSavePresentation.js";
import { createProviderStatusTooltipController } from "./providerStatusTooltipController.js";
import { COMFYUI_LOCAL_DEFAULT_URL, getComfyUiEndpointStatusEntries, getComfyUiStatusElementId, isComfyUiEndpointConfigured, normalizeComfyUiConnectionTarget, normalizeComfyUiFormUrl } from "./comfyUiConnectionSettings.js";
import { createCustomProviderOnboardingController } from "./appTopbarCustomProviderOnboarding.js";
import { createDreaminaLoginSessionController } from "./appTopbarDreaminaSession.js";
const RUNNINGHUB_SETTINGS_PROVIDER_IDS = ["runninghub", "runninghub-international"];
const API_PROVIDER_IDS = ["bailian", "grsai", "openai", "ppio", "apimart", "minimax", "minimax-international", "agnes-domestic", "agnes", "binghuo", "volcengine", "volcengine-speech", "runninghub", "runninghub-international", "comfyui"];
const PROVIDER_TEST_STATUS_CLASSES = ["settings-provider-status--testing", "settings-provider-status--success", "settings-provider-status--partial", "settings-provider-status--danger", "settings-provider-status--configured", "settings-provider-status--unconfigured"];
function trTemplate(_0x516aac, _0x2f605a = {}) {
  let _0x4d1594 = t(_0x516aac);
  Object.entries(_0x2f605a || {}).forEach(([_0x476e6c, _0x5d2a5e]) => {
    _0x4d1594 = _0x4d1594.split("{" + _0x476e6c + "}").join(String(_0x5d2a5e ?? ""));
  });
  return _0x4d1594;
}
function trApiInput(_0x5a35b4, _0x398bbd = {}) {
  return trTemplate("settings.apiInput." + _0x5a35b4, _0x398bbd);
}
function markNonLoginTextInput(element_39dac8) {
  if (!element_39dac8) {
    return;
  }
  element_39dac8.autocomplete = "off";
  element_39dac8.setAttribute("autocomplete", "off");
  element_39dac8.setAttribute("autocapitalize", "off");
  element_39dac8.setAttribute("spellcheck", "false");
  element_39dac8.setAttribute("data-form-type", "other");
}
function markApiSecretInput(element_d82b71) {
  if (!element_d82b71) {
    return;
  }
  element_d82b71.autocomplete = "new-password";
  element_d82b71.setAttribute("autocomplete", "new-password");
  element_d82b71.setAttribute("autocapitalize", "off");
  element_d82b71.setAttribute("spellcheck", "false");
  element_d82b71.setAttribute("data-lpignore", "true");
  element_d82b71.setAttribute("data-1p-ignore", "true");
  element_d82b71.setAttribute("data-form-type", "other");
}
function hardenApiCredentialInputs(_0x3f282b = globalThis.document) {
  _0x3f282b?.querySelectorAll?.("input[type=\"password\"], [data-custom-provider-api-key]")?.forEach(markApiSecretInput);
  _0x3f282b?.querySelectorAll?.("#providerUrl-openai, #customProviderBaseUrl, [data-custom-provider-base-url]")?.forEach(markNonLoginTextInput);
  _0x3f282b?.querySelectorAll?.("#customProviderDocumentationUrl, [data-custom-provider-documentation-url]")?.forEach(markNonLoginTextInput);
}
export function createProviderSettingsController({
  store: _0x4549e7,
  configPort = {},
  customProviderPort = {},
  dreaminaPort = {},
  uiPort = {},
  documentObject = globalThis.document,
  windowObject = globalThis.window
} = {}) {
  const element_50ad60 = documentObject;
  const element_d96ce0 = windowObject;
  const {
    fetchConfig: fetchConfig,
    getConfigSnapshot: getConfigSnapshot,
    saveConfig: saveConfig,
    testConnections: testConnections
  } = configPort;
  const {
    refreshManifestModelNodeUis: refreshManifestModelNodeUis,
    showError: showError
  } = uiPort;
  let _0x4fcbd4 = {};
  let _0x3acf88 = null;
  let _0x3ad40e = Promise.resolve();
  let _0x287e45 = null;
  const providerStatusTooltipController = createProviderStatusTooltipController();
  let _0x1bab9a = null;
  const set = new Set();
  function _0x4b4d05(_0x3a4849) {
    const _0xa89355 = typeof _0x3a4849 === "string" ? _0x3a4849 : _0x3a4849?.id;
    if (_0xa89355) {
      set.add(_0xa89355);
    }
  }
  function _0x5ba888(_0x59fc36) {
    return !!_0x59fc36 && !set.has(_0x59fc36.id);
  }
  function _0x2b288c(_0x4e7da8) {
    _0x4fcbd4 = _0x4e7da8 || {};
    _0x1bab9a?.syncConfigSnapshot(_0x4fcbd4);
  }
  const dreaminaLoginSessionController = createDreaminaLoginSessionController({
    ...dreaminaPort,
    documentObject: documentObject,
    windowObject: windowObject
  });
  _0x1bab9a = createCustomProviderOnboardingController({
    store: _0x4549e7,
    ...customProviderPort,
    saveApiConfigToServer: saveConfig,
    refreshManifestModelNodeUis: refreshManifestModelNodeUis,
    showError: showError,
    syncModelServiceReadinessSummary: _0x369069,
    getConfigSnapshot: () => _0x4fcbd4,
    onConfigSnapshotChange: _0x2b288c,
    documentObject: documentObject,
    windowObject: windowObject
  });
  const map = new Map(Object.entries(PROVIDERS_META).filter(([, _0x2c709b]) => _0x2c709b.apiRoutes).map(([_0x249a99, _0xb1473e]) => [_0x249a99, createApiRouteSelection({
    buttons: Array.from(element_50ad60.querySelectorAll("[data-" + _0x249a99 + "-route]")),
    urlElement: element_50ad60.getElementById("providerRouteUrl-" + _0x249a99),
    routes: _0xb1473e.apiRoutes,
    resolveConfig: _0x46798c => resolveProviderApiRoute(_0x249a99, _0x46798c),
    getButtonRouteId: _0x52c299 => _0x52c299.getAttribute("data-" + _0x249a99 + "-route"),
    formatCustomUrl: _0x1391bc => trApiInput("route.custom", {
      value: _0x1391bc
    })
  })]));
  function _0x167079(_0x29ca4c = _0x4fcbd4) {
    const _0x18d38b = _0x2baac4 => String(_0x2baac4 || "").trim().replace(/^Bearer\s+/i, "");
    const _0x31be17 = {};
    Object.entries(_0x29ca4c?.providers || {}).forEach(([_0x11c963, _0x2a225d]) => {
      const _0x22f54e = String(_0x11c963 || "").trim();
      if (!_0x22f54e || API_PROVIDER_IDS.includes(_0x22f54e)) {
        return;
      }
      _0x31be17[_0x22f54e] = _0x2a225d && typeof _0x2a225d === "object" ? {
        ..._0x2a225d
      } : _0x2a225d;
    });
    API_PROVIDER_IDS.forEach(_0xb91a2 => {
      const elementById = element_50ad60.getElementById("providerUrl-" + _0xb91a2);
      const elementById2 = element_50ad60.getElementById("providerKey-" + _0xb91a2);
      const _0x528191 = _0x29ca4c?.providers?.[_0xb91a2];
      const _0x42d60e = _0x528191 && typeof _0x528191 === "object" ? {
        ..._0x528191
      } : {};
      if (elementById) {
        _0x42d60e.apiUrl = elementById.value.trim();
      }
      if (elementById2) {
        _0x42d60e.apiKey = _0x18d38b(elementById2.value);
      }
      if (_0xb91a2 === "comfyui") {
        const elementById3 = element_50ad60.getElementById("providerUrl-comfyui-cloud");
        _0x42d60e.apiUrl = normalizeComfyUiFormUrl(_0x42d60e.apiUrl, COMFYUI_LOCAL_DEFAULT_URL);
        _0x42d60e.cloudApiUrl = normalizeComfyUiFormUrl(elementById3?.value || "");
      }
      if (map.has(_0xb91a2)) {
        Object.assign(_0x42d60e, map.get(_0xb91a2).collect(_0x42d60e));
      }
      _0x31be17[_0xb91a2] = _0x42d60e;
    });
    RUNNINGHUB_SETTINGS_PROVIDER_IDS.forEach(_0xb210e9 => {
      const elementById = element_50ad60.getElementById("providerKey-" + _0xb210e9 + "-model");
      if (!elementById) {
        return;
      }
      _0x31be17[_0xb210e9] = _0x31be17[_0xb210e9] || {};
      _0x31be17[_0xb210e9].modelApiKey = _0x18d38b(elementById.value);
    });
    API_PROVIDER_IDS.forEach(_0x14006c => {
      _0x31be17[_0x14006c] = reconcileProviderConnectionVerification(_0x29ca4c?.providers?.[_0x14006c] || {}, _0x31be17[_0x14006c] || {}, _0x14006c);
    });
    const _0x31f2e1 = {
      ...(_0x29ca4c || {}),
      providers: _0x31be17
    };
    return _0x287e45?.applyToConfig(_0x31f2e1) || _0x31f2e1;
  }
  function _0x412cb9(_0x2ba5e4) {
    const providers = _0x2ba5e4?.providers || {};
    return API_PROVIDER_IDS.filter(_0x32a104 => {
      const _0x1d91fd = providers[_0x32a104] || {};
      if (_0x32a104 === "comfyui") {
        return !!String(_0x1d91fd.apiUrl || _0x1d91fd.cloudApiUrl || "").trim();
      }
      return !!String(_0x1d91fd.apiKey || _0x1d91fd.modelApiKey || "").trim();
    });
  }
  function _0x53788b(_0x56ba8c, _0x43e8da) {
    const _0x351bd3 = _0x56ba8c?.providers?.[_0x43e8da] || {};
    if (_0x43e8da === "comfyui") {
      return Number(Boolean(String(_0x351bd3.apiUrl || _0x351bd3.cloudApiUrl || "").trim()));
    }
    if (RUNNINGHUB_SETTINGS_PROVIDER_IDS.includes(_0x43e8da)) {
      return Number(Boolean(String(_0x351bd3.apiKey || "").trim())) + Number(Boolean(String(_0x351bd3.modelApiKey || "").trim()));
    }
    return Number(Boolean(String(_0x351bd3.apiKey || "").trim()));
  }
  function _0x1d917d(_0x23e827) {
    const providers = _0x23e827?.providers || {};
    return Object.keys(providers).filter(_0x29a46c => {
      const _0x1f6e44 = providers[_0x29a46c] || {};
      if (_0x29a46c === "comfyui") {
        return !!String(_0x1f6e44.apiUrl || _0x1f6e44.cloudApiUrl || "").trim();
      }
      return !!String(_0x1f6e44.apiKey || _0x1f6e44.modelApiKey || "").trim();
    });
  }
  function _0x53cee2(_0x51cf73, _0x3c8d36) {
    const _0xda7595 = _0x51cf73?.providers?.[_0x3c8d36] || {};
    if (_0x3c8d36 === "comfyui") {
      return !!String(_0xda7595.apiUrl || _0xda7595.cloudApiUrl || "").trim();
    }
    return !!String(_0xda7595.apiKey || _0xda7595.modelApiKey || "").trim();
  }
  function _0x46a080(_0x9845d3, _0x2b8b42 = "") {
    const comfyUiConnectionTarget = normalizeComfyUiConnectionTarget(_0x2b8b42);
    const _0x59fc0e = _0x9845d3 === "comfyui" ? getComfyUiStatusElementId(comfyUiConnectionTarget) : "providerTestStatus-" + _0x9845d3;
    const elementById = element_50ad60.getElementById(_0x59fc0e);
    providerStatusTooltipController.bind(elementById);
    return elementById;
  }
  function _0x96c62f(_0x190e90) {
    const elementById = element_50ad60.getElementById("providerBalance-" + _0x190e90);
    providerStatusTooltipController.bind(elementById);
    return elementById;
  }
  function _0xf29880(_0x17b5d0, _0x5cc358 = "") {
    const comfyUiConnectionTarget = normalizeComfyUiConnectionTarget(_0x5cc358);
    if (_0x17b5d0 === "comfyui" && !comfyUiConnectionTarget) {
      _0xf29880(_0x17b5d0, "local");
      _0xf29880(_0x17b5d0, "cloud");
      return;
    }
    const element_5292a9 = _0x46a080(_0x17b5d0, comfyUiConnectionTarget);
    if (element_5292a9) {
      providerStatusTooltipController.hide(element_5292a9);
      element_5292a9.hidden = true;
      element_5292a9.textContent = "";
      element_5292a9.removeAttribute("title");
      element_5292a9.removeAttribute("data-tooltip");
      element_5292a9.removeAttribute("data-tooltip-source");
      element_5292a9.removeAttribute("data-native-title");
      element_5292a9.removeAttribute("data-provider-test-tooltip");
      element_5292a9.removeAttribute("aria-label");
      element_5292a9.removeAttribute("tabindex");
      element_5292a9.setAttribute("aria-busy", "false");
      element_5292a9.classList.remove(...PROVIDER_TEST_STATUS_CLASSES);
    }
    _0x401c30(_0x17b5d0);
  }
  function _0x5110c3(_0x2fffb7, _0x386908, _0x127407, _0x29e386 = "", _0x1449ac = "") {
    const comfyUiConnectionTarget = normalizeComfyUiConnectionTarget(_0x1449ac);
    if (_0x2fffb7 === "comfyui" && !comfyUiConnectionTarget) {
      _0x5110c3(_0x2fffb7, _0x386908, _0x127407, _0x29e386, "local");
      _0x5110c3(_0x2fffb7, _0x386908, _0x127407, _0x29e386, "cloud");
      return;
    }
    const element_1e8ac6 = _0x46a080(_0x2fffb7, comfyUiConnectionTarget);
    if (!element_1e8ac6) {
      return;
    }
    const _0x5bf404 = String(_0x127407 || "").trim();
    const _0x59a124 = String(_0x29e386 || "").trim();
    element_1e8ac6.hidden = false;
    element_1e8ac6.textContent = _0x5bf404;
    element_1e8ac6.setAttribute("aria-busy", String(_0x386908 === "testing"));
    element_1e8ac6.removeAttribute("title");
    element_1e8ac6.removeAttribute("data-tooltip");
    element_1e8ac6.removeAttribute("data-tooltip-source");
    element_1e8ac6.removeAttribute("data-native-title");
    if (_0x59a124 && _0x59a124 !== _0x5bf404) {
      element_1e8ac6.setAttribute("data-provider-test-tooltip", _0x59a124);
      element_1e8ac6.setAttribute("aria-label", _0x59a124);
      element_1e8ac6.setAttribute("tabindex", "0");
    } else {
      providerStatusTooltipController.hide(element_1e8ac6);
      element_1e8ac6.removeAttribute("data-provider-test-tooltip");
      element_1e8ac6.removeAttribute("aria-label");
      element_1e8ac6.removeAttribute("tabindex");
    }
    element_1e8ac6.classList.remove(...PROVIDER_TEST_STATUS_CLASSES);
    if (_0x386908 === "success") {
      element_1e8ac6.classList.add("settings-provider-status--success");
    } else if (_0x386908 === "testing") {
      element_1e8ac6.classList.add("settings-provider-status--testing");
    } else if (_0x386908 === "partial") {
      element_1e8ac6.classList.add("settings-provider-status--partial");
    } else if (_0x386908 === "configured") {
      element_1e8ac6.classList.add("settings-provider-status--configured");
    } else if (_0x386908 === "unconfigured") {
      element_1e8ac6.classList.add("settings-provider-status--unconfigured");
    } else {
      element_1e8ac6.classList.add("settings-provider-status--danger");
    }
  }
  function _0x59a2fe(_0x65bc61, _0x338838) {
    if (_0x338838 === "comfyui") {
      getComfyUiEndpointStatusEntries(_0x65bc61).forEach(({
        target: _0x5d1492,
        tone: _0x65a4e5,
        textKey: _0x525837
      }) => {
        _0x5110c3("comfyui", _0x65a4e5, trApiInput(_0x525837), "", _0x5d1492);
      });
      return;
    }
    const _0xeaf2ac = _0x53788b(_0x65bc61, _0x338838);
    const _0x2df2b2 = RUNNINGHUB_SETTINGS_PROVIDER_IDS.includes(_0x338838) ? 2 : 1;
    if (_0xeaf2ac > 0) {
      if (isProviderConnectionVerified(_0x65bc61, _0x338838)) {
        _0x5110c3(_0x338838, "success", trApiInput("diagnostics.passed"));
        return;
      }
      if (_0x65bc61?.providers?.[_0x338838]?.connectionVerification?.status === "partial") {
        _0x5110c3(_0x338838, "partial", trApiInput("diagnostics.partialPassed"));
        return;
      }
      _0x5110c3(_0x338838, "configured", _0x2df2b2 > 1 ? trApiInput("statuses.configuredCount", {
        count: _0xeaf2ac,
        total: _0x2df2b2
      }) : trApiInput("statuses.configured"));
      return;
    }
    _0x5110c3(_0x338838, "unconfigured", trApiInput("statuses.unconfigured"));
  }
  function _0xadece6(_0x4a3b6f) {
    API_PROVIDER_IDS.forEach(_0x5b230e => {
      _0x59a2fe(_0x4a3b6f, _0x5b230e);
    });
  }
  function _0x369069(_0x4c5b2d) {
    const elementById = element_50ad60.getElementById("modelServiceReadinessSummary");
    const elementById2 = element_50ad60.getElementById("modelServiceReadinessDesc");
    const elementById3 = element_50ad60.getElementById("modelServiceReadinessStatus");
    if (!elementById || !elementById2 || !elementById3) {
      return;
    }
    const _0x49b2fd = _0x1d917d(_0x4c5b2d).length;
    elementById.dataset.state = _0x49b2fd > 0 ? "ready" : "empty";
    elementById2.textContent = trApiInput(_0x49b2fd > 0 ? "readiness.ready" : "readiness.empty", {
      count: _0x49b2fd
    });
    elementById3.textContent = trApiInput(_0x49b2fd > 0 ? "readiness.readyShort" : "readiness.emptyShort", {
      count: _0x49b2fd
    });
  }
  function _0x401c30(_0x221d38) {
    const element_c8d128 = _0x96c62f(_0x221d38);
    if (!element_c8d128) {
      return;
    }
    providerStatusTooltipController.hide(element_c8d128);
    element_c8d128.hidden = true;
    element_c8d128.textContent = "";
    element_c8d128.removeAttribute("aria-label");
    element_c8d128.removeAttribute("data-provider-test-tooltip");
  }
  function _0x181cf5(_0x3b2a61, _0x40e799 = null) {
    const element_118163 = _0x96c62f(_0x3b2a61);
    if (!element_118163) {
      return;
    }
    const _0x194509 = String(_0x40e799?.displayText || "").trim();
    if (!_0x194509) {
      _0x401c30(_0x3b2a61);
      return;
    }
    const _0x500f4f = String(_0x40e799?.detailText || _0x194509).trim();
    element_118163.hidden = false;
    element_118163.textContent = _0x194509;
    element_118163.setAttribute("aria-label", _0x500f4f);
    element_118163.setAttribute("data-provider-test-tooltip", _0x500f4f);
  }
  function _0x3ef56c(_0x5a653d) {
    const _0x23acef = Number(_0x5a653d);
    if (!Number.isFinite(_0x23acef) || _0x23acef <= 0) {
      return null;
    }
    return Math.max(1, Math.floor(_0x23acef));
  }
  function _0x12efdb(_0x385f8d, _0x45166a = null) {
    if (!_0x45166a || typeof _0x45166a !== "object") {
      return null;
    }
    const _0x19ecb7 = String(_0x385f8d || "").trim().toLowerCase();
    if (RUNNINGHUB_SETTINGS_PROVIDER_IDS.includes(_0x19ecb7)) {
      const _0x3d31a0 = _0x3ef56c(_0x45166a.workflowConcurrentLimit);
      const _0xb8e16b = _0x3ef56c(_0x45166a.modelConcurrentLimit);
      const _0x292ebb = {};
      if (_0x3d31a0 !== null) {
        _0x292ebb.workflowConcurrentLimit = _0x3d31a0;
      }
      if (_0xb8e16b !== null) {
        _0x292ebb.modelConcurrentLimit = _0xb8e16b;
      }
      if (_0x45166a.workflowApiKeyType) {
        _0x292ebb.workflowApiKeyType = String(_0x45166a.workflowApiKeyType || "").trim();
      }
      if (_0x45166a.modelApiKeyType) {
        _0x292ebb.modelApiKeyType = String(_0x45166a.modelApiKeyType || "").trim();
      }
      if (Object.keys(_0x292ebb).length) {
        return _0x292ebb;
      } else {
        return null;
      }
    }
    const _0x159aee = _0x3ef56c(_0x45166a.concurrentLimit);
    if (_0x159aee === null) {
      return null;
    } else {
      return {
        concurrentLimit: _0x159aee
      };
    }
  }
  function _0x5baee7(_0x55bf1a = {}) {
    return formatProviderDiagnosticDetail(_0x55bf1a, {
      skipped: trApiInput("diagnostics.skipped"),
      passed: trApiInput("diagnostics.passed"),
      failed: trApiInput("diagnostics.failed"),
      step: trApiInput("diagnostics.step")
    });
  }
  function _0x179df1(response_39face = {}) {
    if (response_39face.partial) {
      return "partial";
    }
    if (response_39face.ok) {
      return "success";
    }
    return "danger";
  }
  function _0x1c4b51(response_4833c2 = {}) {
    if (response_4833c2.partial) {
      return trApiInput("diagnostics.partialPassed");
    }
    if (response_4833c2.ok) {
      return trApiInput("diagnostics.passed");
    }
    return trApiInput("diagnostics.notPassed");
  }
  function _0x3a4348() {
    API_PROVIDER_IDS.forEach(_0xf29880);
  }
  function _0x1ba785() {
    const _0x1e99d2 = _0x44b4bd => {
      const _0x54ada3 = _0x167079();
      _0xf29880(_0x44b4bd);
      _0x59a2fe(_0x54ada3, _0x44b4bd);
      _0x369069(_0x54ada3);
      _0x3acf88?.schedule();
    };
    const _0x405945 = (_0x37ae74, _0x4209d8) => {
      _0x37ae74?.addEventListener("input", () => {
        _0x4b4d05(_0x37ae74);
        _0x1e99d2(_0x4209d8);
      });
      _0x37ae74?.addEventListener("change", () => {
        _0x4b4d05(_0x37ae74);
        _0x3acf88?.persist().catch(() => {});
      });
    };
    API_PROVIDER_IDS.forEach(_0xa77f25 => {
      const elementById = element_50ad60.getElementById("providerUrl-" + _0xa77f25);
      const elementById2 = element_50ad60.getElementById("providerKey-" + _0xa77f25);
      _0x405945(elementById, _0xa77f25);
      _0x405945(elementById2, _0xa77f25);
    });
    _0x405945(element_50ad60.getElementById("providerUrl-comfyui-cloud"), "comfyui");
    map.forEach((_0x5e7875, _0x385325) => {
      _0x5e7875.bind(() => {
        _0x4b4d05("providerRoute-" + _0x385325);
        _0x1e99d2(_0x385325);
      });
    });
    RUNNINGHUB_SETTINGS_PROVIDER_IDS.forEach(_0xe5da99 => {
      _0x405945(element_50ad60.getElementById("providerKey-" + _0xe5da99 + "-model"), _0xe5da99);
    });
  }
  async function _0xc31df5(_0x2eb8c8, _0x51ea29 = {}) {
    if (typeof testConnections !== "function") {
      element_d96ce0.showToast?.(trApiInput("diagnostics.testUnsupported"), "error");
      return;
    }
    const _0x86405d = await _0x3acf88?.persist();
    if (!_0x86405d) {
      return;
    }
    const _0x380514 = String(_0x51ea29?.providerId || "").trim().toLowerCase();
    const _0x215882 = _0x380514 === "comfyui" ? normalizeComfyUiConnectionTarget(_0x51ea29?.comfyUiTarget) : "";
    const _0x3f7b3b = _0x380514 ? [_0x380514] : _0x412cb9(_0x86405d);
    if (_0x380514) {
      _0xf29880(_0x380514, _0x215882);
    } else {
      _0x3a4348();
    }
    const _0x2d2aa0 = _0x215882 ? isComfyUiEndpointConfigured(_0x86405d, _0x215882) : true;
    if (_0x380514 && (!_0x53cee2(_0x86405d, _0x380514) || !_0x2d2aa0)) {
      _0x59a2fe(_0x86405d, _0x380514);
      element_d96ce0.showToast?.(trApiInput(_0x380514 === "comfyui" ? "diagnostics.fillProviderUrl" : "diagnostics.fillProviderKey"), "warn");
      return;
    }
    if (_0x3f7b3b.length === 0) {
      _0xadece6(_0x86405d);
      _0x369069(_0x86405d);
      element_d96ce0.showToast?.(trApiInput("diagnostics.fillOneProviderKey"), "warn");
      return;
    }
    _0x3f7b3b.forEach(_0x20ef71 => _0x5110c3(_0x20ef71, "testing", trApiInput("diagnostics.testing"), "", _0x20ef71 === "comfyui" ? _0x215882 : ""));
    const _0x7dc6f4 = _0x2eb8c8?.querySelector?.(".settings-btn-label");
    const textContent = _0x7dc6f4?.textContent || _0x2eb8c8?.textContent || trApiInput("testConnection");
    if (_0x2eb8c8) {
      _0x2eb8c8.disabled = true;
      if (_0x7dc6f4) {
        _0x7dc6f4.textContent = trApiInput("diagnostics.testingBusy");
      } else {
        _0x2eb8c8.textContent = trApiInput("diagnostics.testingBusy");
      }
    }
    const _0x20a3b8 = {};
    const _0x55fd20 = [];
    const _0x44daa6 = [];
    let _0x52d464 = [];
    const map2 = new Map();
    try {
      await Promise.all(_0x3f7b3b.map(async _0x1fe536 => {
        try {
          const _0x27fcfe = await testConnections(_0x86405d, [_0x1fe536], _0x1fe536 === "comfyui" && _0x215882 ? {
            target: _0x215882
          } : {});
          _0x20a3b8[_0x1fe536] = _0x27fcfe?.[_0x1fe536];
        } catch (error_354258) {
          _0x20a3b8[_0x1fe536] = {
            ok: false,
            label: _0x1fe536,
            error: error_354258?.message || trApiInput("diagnostics.testFailed")
          };
        }
        const _0x1315d5 = _0x20a3b8[_0x1fe536];
        _0x181cf5(_0x1fe536, _0x1315d5?.balance);
        const _0x1acb09 = _0x12efdb(_0x1fe536, _0x1315d5?.balance);
        if (_0x1acb09) {
          map2.set(_0x1fe536, _0x1acb09);
        }
        if (shouldPersistProviderConnectionResult(_0x1fe536, _0x1315d5)) {
          _0x44daa6.push(_0x1fe536);
        }
        if (!_0x1315d5?.ok) {
          _0x55fd20.push({
            id: _0x1fe536,
            label: _0x1315d5?.label || _0x1fe536,
            error: _0x1315d5?.suggestion || _0x1315d5?.summary || _0x1315d5?.error || trApiInput("diagnostics.testNotPassed")
          });
        }
      }));
      if (_0x44daa6.length > 0) {
        const _0x38834b = _0x167079(typeof getConfigSnapshot === "function" ? getConfigSnapshot() : _0x4fcbd4);
        const _0x48b1db = mergeCurrentProviderConnectionResults(_0x38834b, _0x86405d, _0x44daa6, map2, {
          connectionCapabilities: _0x215882 ? {
            comfyui: _0x215882
          } : {},
          providerResults: _0x20a3b8
        });
        _0x52d464 = _0x48b1db.staleProviderIds;
        _0x52d464.forEach(_0x22f097 => {
          _0x401c30(_0x22f097);
          _0x59a2fe(_0x48b1db.config, _0x22f097);
        });
        try {
          if (_0x48b1db.appliedProviderIds.length > 0) {
            await saveConfig(_0x48b1db.config);
            _0x2b288c(_0x48b1db.config);
            _0x369069(_0x48b1db.config);
            refreshManifestModelNodeUis?.();
          }
        } catch (error_5bc901) {
          console.warn("[API Config] provider diagnostics save failed:", error_5bc901);
          const _0x58c7a0 = _0x167079(typeof getConfigSnapshot === "function" ? getConfigSnapshot() : _0x4fcbd4);
          _0x3f7b3b.forEach(_0x383e3d => {
            _0x401c30(_0x383e3d);
            _0x59a2fe(_0x58c7a0, _0x383e3d);
          });
          _0x369069(_0x58c7a0);
          element_d96ce0.showToast?.(trApiInput("diagnostics.saveFailed", {
            error: error_5bc901?.message || trApiInput("diagnostics.unknownError")
          }), "error");
          return;
        }
      }
      _0x3f7b3b.filter(_0x86b782 => !_0x52d464.includes(_0x86b782)).forEach(_0x53962b => {
        const _0xef6ce5 = _0x20a3b8[_0x53962b];
        _0x5110c3(_0x53962b, _0xef6ce5?.ok ? "success" : _0x179df1(_0xef6ce5), _0xef6ce5?.ok ? trApiInput("diagnostics.passed") : _0x1c4b51(_0xef6ce5), _0x5baee7(_0xef6ce5) || (_0xef6ce5?.ok ? trApiInput("diagnostics.testPassed") : _0xef6ce5?.error || trApiInput("diagnostics.testNotPassed")), _0x53962b === "comfyui" ? _0x215882 : "");
      });
      const _0x547316 = _0x55fd20.filter(({
        id: _0x220d8f
      }) => !_0x52d464.includes(_0x220d8f));
      if (_0x547316.length === 0 && _0x52d464.length === 0) {
        const _0x2112e9 = _0x20a3b8[_0x3f7b3b[0]];
        const _0x41ce0e = _0x380514 ? trApiInput("diagnostics.providerPassed", {
          label: _0x2112e9?.label || _0x380514
        }) : trApiInput("diagnostics.allPassed");
        element_d96ce0.showToast?.(_0x41ce0e, "success");
      } else if (_0x547316.length > 0) {
        const _0x8d22cc = _0x547316[0];
        element_d96ce0.showToast?.(trApiInput("diagnostics.providerFailed", {
          label: _0x8d22cc.label,
          error: _0x8d22cc.error
        }), "error", 9000);
      }
    } catch (error_3b9c07) {
      _0x3f7b3b.forEach(_0x173204 => _0x5110c3(_0x173204, "danger", trApiInput("diagnostics.notPassed"), error_3b9c07?.message || trApiInput("diagnostics.testFailed"), _0x173204 === "comfyui" ? _0x215882 : ""));
      element_d96ce0.showToast?.(trApiInput("diagnostics.testFailedWithDetail", {
        error: error_3b9c07?.message || trApiInput("diagnostics.unknownError")
      }), "error");
    } finally {
      if (_0x2eb8c8) {
        _0x2eb8c8.disabled = false;
        if (_0x7dc6f4) {
          _0x7dc6f4.textContent = textContent;
        } else {
          _0x2eb8c8.textContent = textContent;
        }
      }
    }
  }
  function _0x4a60d8() {
    const elementById = element_50ad60.getElementById("btnApiSave");
    const apiConfigSavePresentation = createApiConfigSavePresentation();
    dreaminaLoginSessionController.syncDevVisibility();
    _0x3acf88 = createApiConfigAutoSaveController({
      beforePersist: () => _0x3ad40e,
      collectConfig: _0x167079,
      saveConfig: saveConfig,
      onStateChange: apiConfigSavePresentation.update,
      onSaved: (_0x4707f7, {
        showSuccess = false
      } = {}) => {
        _0x2b288c(_0x4707f7);
        _0xadece6(_0x4707f7);
        _0x369069(_0x4707f7);
        refreshManifestModelNodeUis?.();
        if (showSuccess) {
          element_d96ce0.showToast?.(trApiInput("diagnostics.saveSuccess"));
        }
      },
      onError: _0x42194f => element_d96ce0.showToast?.(trApiInput("diagnostics.saveFailed", {
        error: _0x42194f?.message || trApiInput("diagnostics.unknownError")
      }), "error")
    });
    hardenApiCredentialInputs(element_50ad60);
    _0x287e45?.destroy?.();
    _0x287e45 = createRunningHubDefaultSiteSettings({
      root: element_50ad60,
      onSelectionChange: () => {
        _0x4b4d05("runninghub-default-site");
        _0x3acf88?.persist().catch(() => {});
      }
    });
    _0x287e45.bind();
    bindModelCatalogProviderCardVisibility({
      store: _0x4549e7,
      card: element_50ad60.querySelector("[data-subscription-provider-card=\"binghuo\"]"),
      providerId: "binghuo"
    });
    _0x3ad40e = Promise.resolve().then(() => fetchConfig()).then(_0x201a29 => {
      if (!_0x201a29 || _0x201a29.error) {
        return;
      }
      _0x2b288c(_0x201a29 || {});
      _0x287e45?.loadConfig(_0x4fcbd4);
      const providers = _0x201a29.providers || {};
      API_PROVIDER_IDS.forEach(_0x3b07ee => {
        const elementById2 = element_50ad60.getElementById("providerUrl-" + _0x3b07ee);
        const elementById3 = element_50ad60.getElementById("providerKey-" + _0x3b07ee);
        const _0xb59fa3 = providers[_0x3b07ee] || {};
        if (_0x5ba888(elementById2) && _0xb59fa3.apiUrl) {
          elementById2.value = _0xb59fa3.apiUrl;
        }
        if (_0x3b07ee === "comfyui" && _0x5ba888(elementById2) && !_0xb59fa3.apiUrl) {
          elementById2.value = COMFYUI_LOCAL_DEFAULT_URL;
        }
        if (_0x5ba888(elementById3) && _0xb59fa3.apiKey) {
          elementById3.value = _0xb59fa3.apiKey;
        }
      });
      const elementById2 = element_50ad60.getElementById("providerUrl-comfyui-cloud");
      if (_0x5ba888(elementById2)) {
        elementById2.value = providers.comfyui?.cloudApiUrl || "";
      }
      map.forEach((_0xa85ba9, _0x1c81db) => {
        if (!set.has("providerRoute-" + _0x1c81db)) {
          _0xa85ba9.hydrate(providers[_0x1c81db] || {});
        }
      });
      RUNNINGHUB_SETTINGS_PROVIDER_IDS.forEach(_0x158f5e => {
        const elementById3 = element_50ad60.getElementById("providerKey-" + _0x158f5e + "-model");
        if (_0x5ba888(elementById3) && providers[_0x158f5e]?.modelApiKey) {
          elementById3.value = providers[_0x158f5e].modelApiKey;
        }
      });
      if (!providers.grsai?.apiKey && _0x201a29.apiKey) {
        const elementById3 = element_50ad60.getElementById("providerKey-grsai");
        if (_0x5ba888(elementById3) && !elementById3.value) {
          elementById3.value = _0x201a29.apiKey;
        }
      }
      _0x1bab9a.syncEditorCredentials(providers);
      _0x1bab9a.syncDefaults(providers);
      if (set.size) {
        _0x2b288c(_0x167079(_0x201a29));
      }
      _0xadece6(_0x4fcbd4);
      _0x369069(_0x4fcbd4);
      refreshManifestModelNodeUis?.();
    }).catch(_0x310f22 => {
      console.error("[API Config] 加载失败:", _0x310f22);
      _0xadece6({});
      _0x369069({});
      showError?.(trApiInput("diagnostics.loadFailed", {
        error: _0x310f22.message || trApiInput("diagnostics.unknownError")
      }));
    }).finally(() => {
      if (dreaminaLoginSessionController.syncDevVisibility()) {
        dreaminaLoginSessionController.refreshStatus({
          force: true,
          silent: true
        }).catch(() => {});
      }
    });
    if (elementById) {
      elementById.addEventListener("click", () => {
        _0x3acf88.persist({
          showSuccess: true
        }).then(_0xf969d3 => {
          if (!_0xf969d3) {
            return;
          }
          dreaminaLoginSessionController.refreshStatus({
            force: true,
            silent: true
          }).catch(() => {});
        });
      });
    }
    element_d96ce0.addEventListener("settings-panel-closed", () => {
      _0x3acf88?.flush().catch(() => {});
    });
    element_50ad60.querySelectorAll("[data-provider-test]").forEach(element_37afc0 => {
      const _0x2592a4 = String(element_37afc0.dataset.providerTest || "").trim();
      if (!_0x2592a4) {
        return;
      }
      element_37afc0.addEventListener("click", () => {
        _0xc31df5(element_37afc0, {
          providerId: _0x2592a4,
          comfyUiTarget: element_37afc0.dataset.comfyuiTestTarget
        }).catch(() => {});
      });
    });
    _0x1ba785();
    bindProviderApiKeyGuideTriggers(element_50ad60);
    bindVolcengineSpeechApiKeyGuideTriggers(element_50ad60);
    bindRunningHubApiKeyGuideTriggers(element_50ad60);
    _0x1bab9a.init();
    dreaminaLoginSessionController.init();
  }
  return {
    destroy() {
      dreaminaLoginSessionController.destroy();
      _0x287e45?.destroy?.();
    },
    init: _0x4a60d8,
    syncModelServiceReadinessSummary: _0x369069
  };
}
