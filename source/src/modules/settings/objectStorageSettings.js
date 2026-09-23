import { API_CONFIG_CHANGED_EVENT, getApiConfigSnapshot, getObjectStorageConfig, saveApiConfigToServer } from "../../../api/configApi.js";
import { normalizeObjectStorageConfig, testObjectStorageConnection, validateObjectStorageConfig } from "../../../api/objectStorageApi.js";
import { getObjectStorageProviderProfile, isObjectStorageProviderVerified, markObjectStorageProviderVerified, normalizeObjectStorageSettings, serializeObjectStorageSettings, updateObjectStorageProviderProfile } from "../../../api/objectStorageProfiles.js";
import { t } from "../../i18n/index.js";
const FIELD_IDS = Object.freeze(["objectStorageEndpoint", "objectStorageRegion", "objectStorageBucket", "objectStorageAccessKeyId", "objectStorageSecretAccessKey", "objectStoragePublicBaseUrl"]);
const OBJECT_STORAGE_TUTORIAL_URL = "https://i1etb6xynr.feishu.cn/wiki/Q9fdwIl99iqi4LkkKbQcTpvznQ2#share-P1pKdIuWXoB8XNxMaBuc1zYDnFc";
const PROVIDER_UI = Object.freeze({
  "cloudflare-r2": Object.freeze({
    i18nKey: "cloudflareR2",
    badge: "R2",
    consoleUrl: "https://dash.cloudflare.com/?to=%2F%3Aaccount%2Fr2%2Foverview",
    tutorialUrl: OBJECT_STORAGE_TUTORIAL_URL,
    showEndpoint: true,
    showRegion: false,
    showAddressingStyle: false,
    endpointPlaceholder: "https://<account-id>.r2.cloudflarestorage.com",
    regionPlaceholder: "auto",
    bucketPlaceholder: "aicanvas-assets",
    publicUrlPlaceholder: "https://assets.example.com"
  }),
  "tencent-cos": Object.freeze({
    i18nKey: "tencentCos",
    badge: "COS",
    consoleUrl: "https://console.cloud.tencent.com/cos",
    tutorialUrl: OBJECT_STORAGE_TUTORIAL_URL,
    showEndpoint: false,
    showRegion: true,
    showAddressingStyle: false,
    endpointPlaceholder: "",
    regionPlaceholder: "ap-guangzhou",
    bucketPlaceholder: "examplebucket-1250000000",
    publicUrlPlaceholder: "https://examplebucket-1250000000.cos.ap-guangzhou.myqcloud.com"
  }),
  "aliyun-oss": Object.freeze({
    i18nKey: "aliyunOss",
    badge: "OSS",
    consoleUrl: "https://oss.console.aliyun.com/overview",
    tutorialUrl: OBJECT_STORAGE_TUTORIAL_URL,
    showEndpoint: false,
    showRegion: true,
    showAddressingStyle: false,
    endpointPlaceholder: "",
    regionPlaceholder: "cn-hangzhou",
    bucketPlaceholder: "aicanvas-assets",
    publicUrlPlaceholder: "https://aicanvas-assets.oss-cn-hangzhou.aliyuncs.com"
  }),
  "s3-compatible": Object.freeze({
    i18nKey: "s3Compatible",
    badge: "S3",
    consoleUrl: "",
    tutorialUrl: "",
    showEndpoint: true,
    showRegion: true,
    showAddressingStyle: true,
    endpointPlaceholder: "https://storage.example.com",
    regionPlaceholder: "us-east-1",
    bucketPlaceholder: "aicanvas-assets",
    publicUrlPlaceholder: "https://assets.example.com"
  })
});
function tr(_0x520d14, _0x61e4d5 = {}) {
  let _0x287c2b = t("settings.objectStorage." + _0x520d14);
  Object.entries(_0x61e4d5).forEach(([_0x1ed5c4, _0x9ef318]) => {
    _0x287c2b = _0x287c2b.split("{" + _0x1ed5c4 + "}").join(String(_0x9ef318 ?? ""));
  });
  return _0x287c2b;
}
function getElements(element_207e4c = globalThis.document) {
  if (!element_207e4c) {
    return {};
  }
  const _0x2544d5 = {
    card: element_207e4c.getElementById("objectStorageConfigCard"),
    enabledOn: element_207e4c.getElementById("btnObjectStorageEnabledOn"),
    enabledOff: element_207e4c.getElementById("btnObjectStorageEnabledOff"),
    test: element_207e4c.getElementById("btnObjectStorageTest"),
    status: element_207e4c.getElementById("objectStorageStatus"),
    providerButtons: Array.from(element_207e4c.querySelectorAll?.("[data-object-storage-provider]") || []),
    providerBadge: element_207e4c.getElementById("objectStorageProviderBadge"),
    providerTitle: element_207e4c.getElementById("objectStorageProviderTitle"),
    providerConsole: element_207e4c.getElementById("objectStorageProviderConsole"),
    providerTutorial: element_207e4c.getElementById("objectStorageProviderTutorial"),
    providerDescription: element_207e4c.getElementById("objectStorageProviderDescription"),
    endpointField: element_207e4c.getElementById("objectStorageEndpointField"),
    regionField: element_207e4c.getElementById("objectStorageRegionField"),
    addressingStyleField: element_207e4c.getElementById("objectStorageAddressingStyleField"),
    addressingPath: element_207e4c.getElementById("objectStorageAddressingPath"),
    addressingVirtualHosted: element_207e4c.getElementById("objectStorageAddressingVirtualHosted"),
    accessKeyIdLabel: element_207e4c.getElementById("objectStorageAccessKeyIdLabel"),
    secretAccessKeyLabel: element_207e4c.getElementById("objectStorageSecretAccessKeyLabel")
  };
  FIELD_IDS.forEach(_0x88b58f => {
    _0x2544d5[_0x88b58f] = element_207e4c.getElementById(_0x88b58f);
  });
  return _0x2544d5;
}
function setToggleButtonState(element_440afc, _0x523cb1) {
  if (!element_440afc) {
    return;
  }
  element_440afc.classList?.toggle("active", _0x523cb1);
  element_440afc.setAttribute?.("aria-pressed", _0x523cb1 ? "true" : "false");
}
function isObjectStorageBusy(_0x548438) {
  return _0x548438.card?.dataset?.objectStorageToggleBusy === "true";
}
export function setObjectStorageFormEnabled(_0x20cf04, _0x11d8b8) {
  const _0x36a074 = _0x11d8b8 === true;
  setToggleButtonState(_0x20cf04.enabledOn, _0x36a074);
  setToggleButtonState(_0x20cf04.enabledOff, !_0x36a074);
  FIELD_IDS.forEach(_0x131569 => {
    if (_0x20cf04[_0x131569]) {
      _0x20cf04[_0x131569].disabled = isObjectStorageBusy(_0x20cf04);
    }
  });
  if (_0x20cf04.test) {
    _0x20cf04.test.disabled = isObjectStorageBusy(_0x20cf04);
  }
  if (_0x20cf04.card?.dataset) {
    _0x20cf04.card.dataset.objectStorageEnabled = _0x36a074 ? "true" : "false";
  }
}
function setStatus(response_4e5ecf, _0x174d75, _0x2444a4) {
  const status = response_4e5ecf.status;
  if (!status) {
    return;
  }
  status.textContent = String(_0x2444a4 || "");
  status.classList?.toggle("is-success", _0x174d75 === "success");
  status.classList?.toggle("is-error", _0x174d75 === "error");
  status.classList?.toggle("is-warning", _0x174d75 === "warning");
}
function setObjectStorageToggleBusy(_0xb0e939, _0x2920a6) {
  const _0x5d127a = _0x2920a6 === true;
  if (_0xb0e939.enabledOn) {
    _0xb0e939.enabledOn.disabled = _0x5d127a;
  }
  if (_0xb0e939.enabledOff) {
    _0xb0e939.enabledOff.disabled = _0x5d127a;
  }
  FIELD_IDS.forEach(_0x14ce95 => {
    if (_0xb0e939[_0x14ce95]) {
      _0xb0e939[_0x14ce95].disabled = _0x5d127a;
    }
  });
  _0xb0e939.providerButtons?.forEach(_0x2c98f => {
    _0x2c98f.disabled = _0x5d127a;
  });
  if (_0xb0e939.addressingPath) {
    _0xb0e939.addressingPath.disabled = _0x5d127a;
  }
  if (_0xb0e939.addressingVirtualHosted) {
    _0xb0e939.addressingVirtualHosted.disabled = _0x5d127a;
  }
  if (_0xb0e939.test) {
    _0xb0e939.test.disabled = _0x5d127a;
  }
  if (_0xb0e939.card?.dataset) {
    _0xb0e939.card.dataset.objectStorageToggleBusy = _0x5d127a ? "true" : "false";
  }
  if (_0x5d127a) {
    _0xb0e939.card?.setAttribute?.("aria-busy", "true");
  } else {
    _0xb0e939.card?.removeAttribute?.("aria-busy");
  }
}
function getSelectedProviderId(_0x400554, _0x36c805 = {}) {
  const _0xaec240 = _0x400554.providerButtons?.find(element_c7dbc3 => element_c7dbc3.classList?.contains("is-active") || element_c7dbc3.getAttribute?.("aria-pressed") === "true");
  if (_0xaec240?.dataset?.objectStorageProvider) {
    return _0xaec240.dataset.objectStorageProvider;
  }
  return normalizeObjectStorageSettings(_0x36c805).providerId;
}
function setProviderButtonState(_0x1bb0e5, _0x25cf42, _0x1ed14a) {
  _0x1bb0e5.providerButtons?.forEach(element_45eb35 => {
    const objectStorageProvider = element_45eb35.dataset?.objectStorageProvider;
    const _0x2cb0d3 = objectStorageProvider === _0x25cf42;
    const isObjectStorageProviderVerified2 = isObjectStorageProviderVerified(_0x1ed14a, objectStorageProvider);
    const _0x64514a = PROVIDER_UI[objectStorageProvider];
    element_45eb35.classList?.toggle("is-active", _0x2cb0d3);
    element_45eb35.classList?.toggle("is-verified", isObjectStorageProviderVerified2);
    element_45eb35.setAttribute?.("aria-pressed", _0x2cb0d3 ? "true" : "false");
    if (element_45eb35.dataset) {
      element_45eb35.dataset.objectStorageVerified = isObjectStorageProviderVerified2 ? "true" : "false";
    }
    if (_0x64514a) {
      const _0x1dd412 = tr("providers." + _0x64514a.i18nKey + ".title");
      element_45eb35.setAttribute?.("aria-label", isObjectStorageProviderVerified2 ? _0x1dd412 + "，" + tr("status.ready") : _0x1dd412);
    }
  });
}
function setAddressingStyleState(_0x1e8744, _0xe2711b) {
  const _0x3c88bd = _0xe2711b === "virtual-hosted";
  setToggleButtonState(_0x1e8744.addressingPath, !_0x3c88bd);
  setToggleButtonState(_0x1e8744.addressingVirtualHosted, _0x3c88bd);
}
function getAddressingStyle(_0x2e77a5) {
  if (_0x2e77a5.addressingVirtualHosted?.classList?.contains("active")) {
    return "virtual-hosted";
  } else {
    return "path";
  }
}
function setHidden(_0x3c7162, _0x29e533) {
  if (_0x3c7162) {
    _0x3c7162.hidden = _0x29e533 === true;
  }
}
function setPlaceholder(element_c6c64d, _0x5603a1) {
  if (!element_c6c64d) {
    return;
  }
  element_c6c64d.placeholder = String(_0x5603a1 || "");
  element_c6c64d.removeAttribute?.("data-i18n-placeholder");
}
function renderProviderPresentation(_0x51a2cd, _0x5e44b8, _0x94137b) {
  const _0x1cf52d = PROVIDER_UI[_0x5e44b8] || PROVIDER_UI["cloudflare-r2"];
  const _0xc13b53 = "providers." + _0x1cf52d.i18nKey;
  if (_0x51a2cd.providerBadge) {
    _0x51a2cd.providerBadge.textContent = _0x1cf52d.badge;
  }
  if (_0x51a2cd.providerTitle) {
    _0x51a2cd.providerTitle.textContent = tr(_0xc13b53 + ".title");
    _0x51a2cd.providerTitle.setAttribute?.("data-i18n", "settings.objectStorage." + _0xc13b53 + ".title");
  }
  if (_0x51a2cd.providerDescription) {
    _0x51a2cd.providerDescription.textContent = tr(_0xc13b53 + ".desc");
    _0x51a2cd.providerDescription.setAttribute?.("data-i18n", "settings.objectStorage." + _0xc13b53 + ".desc");
  }
  [["accessKeyIdLabel", _0x51a2cd.accessKeyIdLabel], ["secretAccessKeyLabel", _0x51a2cd.secretAccessKeyLabel]].forEach(([_0x196bfb, element_5698ff]) => {
    if (!element_5698ff) {
      return;
    }
    element_5698ff.textContent = tr(_0xc13b53 + "." + _0x196bfb);
    element_5698ff.setAttribute?.("data-i18n", "settings.objectStorage." + _0xc13b53 + "." + _0x196bfb);
  });
  if (_0x51a2cd.providerConsole) {
    setHidden(_0x51a2cd.providerConsole, !_0x1cf52d.consoleUrl);
    _0x51a2cd.providerConsole.dataset.externalUrl = _0x1cf52d.consoleUrl;
    _0x51a2cd.providerConsole.setAttribute?.("data-external-url", _0x1cf52d.consoleUrl);
    if (_0x1cf52d.consoleUrl) {
      _0x51a2cd.providerConsole.textContent = tr(_0xc13b53 + ".console");
      _0x51a2cd.providerConsole.setAttribute?.("data-i18n", "settings.objectStorage." + _0xc13b53 + ".console");
    } else {
      _0x51a2cd.providerConsole.textContent = "";
      _0x51a2cd.providerConsole.removeAttribute?.("data-i18n");
    }
  }
  if (_0x51a2cd.providerTutorial) {
    setHidden(_0x51a2cd.providerTutorial, !_0x1cf52d.tutorialUrl);
    _0x51a2cd.providerTutorial.dataset.externalUrl = _0x1cf52d.tutorialUrl;
    _0x51a2cd.providerTutorial.setAttribute?.("data-external-url", _0x1cf52d.tutorialUrl);
  }
  setHidden(_0x51a2cd.endpointField, !_0x1cf52d.showEndpoint);
  setHidden(_0x51a2cd.regionField, !_0x1cf52d.showRegion);
  setHidden(_0x51a2cd.addressingStyleField, !_0x1cf52d.showAddressingStyle);
  setPlaceholder(_0x51a2cd.objectStorageEndpoint, _0x1cf52d.endpointPlaceholder);
  setPlaceholder(_0x51a2cd.objectStorageRegion, _0x1cf52d.regionPlaceholder);
  setPlaceholder(_0x51a2cd.objectStorageBucket, _0x1cf52d.bucketPlaceholder);
  setPlaceholder(_0x51a2cd.objectStoragePublicBaseUrl, _0x1cf52d.publicUrlPlaceholder);
  setAddressingStyleState(_0x51a2cd, _0x94137b.addressingStyle);
}
export function collectObjectStorageFormConfig(_0x180372, _0x3cac28 = getObjectStorageConfig()) {
  const objectStorageSettings = normalizeObjectStorageSettings(_0x3cac28);
  const selectedProviderId = getSelectedProviderId(_0x180372, objectStorageSettings);
  const objectStorageProviderProfile = getObjectStorageProviderProfile(objectStorageSettings, selectedProviderId);
  const _0x445300 = updateObjectStorageProviderProfile(objectStorageSettings, selectedProviderId, {
    endpoint: _0x180372.objectStorageEndpoint?.value,
    region: _0x180372.objectStorageRegion?.value,
    bucket: _0x180372.objectStorageBucket?.value,
    accessKeyId: _0x180372.objectStorageAccessKeyId?.value,
    secretAccessKey: _0x180372.objectStorageSecretAccessKey?.value,
    sessionToken: objectStorageProviderProfile.sessionToken,
    publicBaseUrl: _0x180372.objectStoragePublicBaseUrl?.value,
    addressingStyle: getAddressingStyle(_0x180372)
  });
  return serializeObjectStorageSettings({
    ..._0x445300,
    enabled: _0x180372.enabledOn?.classList?.contains("active") === true
  });
}
export function renderObjectStorageForm(_0x457d52, _0x33cecd = {}) {
  const objectStorageSettings = normalizeObjectStorageSettings(_0x33cecd);
  const objectStorageProviderProfile = getObjectStorageProviderProfile(objectStorageSettings, objectStorageSettings.providerId);
  setProviderButtonState(_0x457d52, objectStorageSettings.providerId, objectStorageSettings);
  renderProviderPresentation(_0x457d52, objectStorageSettings.providerId, objectStorageProviderProfile);
  if (_0x457d52.objectStorageEndpoint) {
    _0x457d52.objectStorageEndpoint.value = objectStorageProviderProfile.endpoint;
  }
  if (_0x457d52.objectStorageRegion) {
    _0x457d52.objectStorageRegion.value = objectStorageProviderProfile.region;
  }
  if (_0x457d52.objectStorageBucket) {
    _0x457d52.objectStorageBucket.value = objectStorageProviderProfile.bucket;
  }
  if (_0x457d52.objectStorageAccessKeyId) {
    _0x457d52.objectStorageAccessKeyId.value = objectStorageProviderProfile.accessKeyId;
  }
  if (_0x457d52.objectStorageSecretAccessKey) {
    _0x457d52.objectStorageSecretAccessKey.value = objectStorageProviderProfile.secretAccessKey;
  }
  if (_0x457d52.objectStoragePublicBaseUrl) {
    _0x457d52.objectStoragePublicBaseUrl.value = objectStorageProviderProfile.publicBaseUrl;
  }
  setObjectStorageFormEnabled(_0x457d52, objectStorageSettings.enabled);
  setStatus(_0x457d52, objectStorageSettings.enabled ? "warning" : "", objectStorageSettings.enabled ? tr("status.enabled") : tr("status.disabled"));
}
function setTestButtonBusy(element_4b356b, _0x3cbb2c, _0xf9dd5f, _0x36c8b9) {
  if (!element_4b356b) {
    return;
  }
  element_4b356b.classList?.toggle("is-testing", _0x3cbb2c === true);
  element_4b356b.setAttribute?.("aria-busy", _0x3cbb2c ? "true" : "false");
  element_4b356b.textContent = _0x3cbb2c ? _0xf9dd5f : _0x36c8b9;
}
export async function saveObjectStorageEnabledState(_0x216648, _0x213dba, {
  getCurrentConfig = getObjectStorageConfig,
  getCurrentSnapshot = getApiConfigSnapshot,
  saveConfig = saveApiConfigToServer
} = {}) {
  if (isObjectStorageBusy(_0x216648)) {
    return {
      ok: false,
      ignored: true
    };
  }
  const currentConfig = getCurrentConfig();
  setObjectStorageFormEnabled(_0x216648, _0x213dba);
  const objectStorageFormConfig = collectObjectStorageFormConfig(_0x216648, currentConfig);
  if (_0x213dba && !isObjectStorageProviderVerified(objectStorageFormConfig, objectStorageFormConfig.providerId)) {
    const _0xc5f68f = serializeObjectStorageSettings({
      ...objectStorageFormConfig,
      enabled: false
    });
    renderObjectStorageForm(_0x216648, _0xc5f68f);
    const _0xf6909e = tr("status.testRequired");
    setStatus(_0x216648, "warning", _0xf6909e);
    return {
      ok: false,
      blocked: true,
      message: _0xf6909e,
      objectStorage: _0xc5f68f
    };
  }
  setObjectStorageToggleBusy(_0x216648, true);
  setStatus(_0x216648, "warning", tr("actions.saving"));
  try {
    const _0x140420 = _0x213dba ? serializeObjectStorageSettings({
      ...objectStorageFormConfig,
      enabled: true
    }) : serializeObjectStorageSettings({
      ...objectStorageFormConfig,
      enabled: false
    });
    if (_0x213dba) {
      validateObjectStorageConfig(_0x140420);
    }
    await saveConfig({
      ...getCurrentSnapshot(),
      objectStorage: _0x140420
    });
    const _0x14a810 = _0x213dba ? tr("status.savedEnabled") : tr("status.savedDisabled");
    setStatus(_0x216648, _0x213dba ? "success" : "", _0x14a810);
    return {
      ok: true,
      message: _0x14a810,
      objectStorage: _0x140420
    };
  } catch (error_5a2a86) {
    renderObjectStorageForm(_0x216648, currentConfig);
    const _0x27140c = tr("status.saveFailed", {
      error: error_5a2a86?.message || tr("status.unknownError")
    });
    setStatus(_0x216648, "error", _0x27140c);
    return {
      ok: false,
      error: error_5a2a86,
      message: _0x27140c
    };
  } finally {
    setObjectStorageToggleBusy(_0x216648, false);
  }
}
export async function saveObjectStorageFieldChanges(_0x3940ef, {
  getCurrentConfig = getObjectStorageConfig,
  getCurrentSnapshot = getApiConfigSnapshot,
  saveConfig = saveApiConfigToServer
} = {}) {
  if (isObjectStorageBusy(_0x3940ef)) {
    return {
      ok: false,
      ignored: true
    };
  }
  const currentConfig = getCurrentConfig();
  const enabled = normalizeObjectStorageSettings(currentConfig).enabled;
  setObjectStorageToggleBusy(_0x3940ef, true);
  setStatus(_0x3940ef, "warning", tr("actions.saving"));
  try {
    const objectStorageFormConfig = collectObjectStorageFormConfig(_0x3940ef, currentConfig);
    const _0x37b171 = enabled && !objectStorageFormConfig.enabled;
    if (objectStorageFormConfig.enabled) {
      validateObjectStorageConfig(objectStorageFormConfig);
    }
    await saveConfig({
      ...getCurrentSnapshot(),
      objectStorage: objectStorageFormConfig
    });
    renderObjectStorageForm(_0x3940ef, objectStorageFormConfig);
    const _0x2e65d7 = _0x37b171 ? tr("status.changedRequiresRetest") : tr("status.saveSuccess");
    setStatus(_0x3940ef, _0x37b171 ? "warning" : "success", _0x2e65d7);
    return {
      ok: true,
      disabledAfterChange: _0x37b171,
      message: _0x2e65d7,
      objectStorage: objectStorageFormConfig
    };
  } catch (error_18b868) {
    renderObjectStorageForm(_0x3940ef, currentConfig);
    const _0x436e51 = tr("status.saveFailed", {
      error: error_18b868?.message || tr("status.unknownError")
    });
    setStatus(_0x3940ef, "error", _0x436e51);
    return {
      ok: false,
      error: error_18b868,
      message: _0x436e51
    };
  } finally {
    setObjectStorageToggleBusy(_0x3940ef, false);
  }
}
export async function saveObjectStorageProviderSelection(_0x3fe43b, _0x34557b, {
  getCurrentConfig = getObjectStorageConfig,
  getCurrentSnapshot = getApiConfigSnapshot,
  saveConfig = saveApiConfigToServer
} = {}) {
  if (isObjectStorageBusy(_0x3fe43b) || !Object.prototype.hasOwnProperty.call(PROVIDER_UI, _0x34557b)) {
    return {
      ok: false,
      ignored: true
    };
  }
  const currentConfig = getCurrentConfig();
  const enabled = normalizeObjectStorageSettings(currentConfig).enabled;
  const objectStorageFormConfig = collectObjectStorageFormConfig(_0x3fe43b, currentConfig);
  if (objectStorageFormConfig.providerId === _0x34557b) {
    return {
      ok: true,
      ignored: true,
      objectStorage: objectStorageFormConfig
    };
  }
  let _0x52092f = serializeObjectStorageSettings({
    ...objectStorageFormConfig,
    providerId: _0x34557b,
    enabled: enabled
  });
  let _0x3a86f6 = enabled && !_0x52092f.enabled;
  if (_0x52092f.enabled) {
    try {
      validateObjectStorageConfig(_0x52092f);
    } catch {
      _0x52092f = serializeObjectStorageSettings({
        ..._0x52092f,
        enabled: false
      });
      _0x3a86f6 = true;
    }
  }
  renderObjectStorageForm(_0x3fe43b, _0x52092f);
  setObjectStorageToggleBusy(_0x3fe43b, true);
  setStatus(_0x3fe43b, "warning", tr("actions.saving"));
  try {
    await saveConfig({
      ...getCurrentSnapshot(),
      objectStorage: _0x52092f
    });
    renderObjectStorageForm(_0x3fe43b, _0x52092f);
    const _0x5dc679 = PROVIDER_UI[_0x34557b];
    const _0x52a900 = tr("providers." + _0x5dc679.i18nKey + ".title");
    const _0xa9dbfd = _0x3a86f6 ? tr("status.providerSelectedDisabled", {
      provider: _0x52a900
    }) : tr("status.providerSelected", {
      provider: _0x52a900
    });
    setStatus(_0x3fe43b, _0x3a86f6 ? "warning" : "success", _0xa9dbfd);
    return {
      ok: true,
      disabledAfterSelection: _0x3a86f6,
      message: _0xa9dbfd,
      objectStorage: _0x52092f
    };
  } catch (error_26df49) {
    renderObjectStorageForm(_0x3fe43b, currentConfig);
    const _0x550826 = tr("status.saveFailed", {
      error: error_26df49?.message || tr("status.unknownError")
    });
    setStatus(_0x3fe43b, "error", _0x550826);
    return {
      ok: false,
      error: error_26df49,
      message: _0x550826
    };
  } finally {
    setObjectStorageToggleBusy(_0x3fe43b, false);
  }
}
export async function verifyObjectStorageConnection(_0x4c9bd5, {
  getCurrentConfig = getObjectStorageConfig,
  getCurrentSnapshot = getApiConfigSnapshot,
  testConnection = testObjectStorageConnection,
  saveConfig = saveApiConfigToServer,
  now = Date.now
} = {}) {
  if (isObjectStorageBusy(_0x4c9bd5)) {
    return {
      ok: false,
      ignored: true
    };
  }
  const _0x574890 = tr("actions.test");
  const currentConfig = getCurrentConfig();
  let _0x2408b8;
  try {
    _0x2408b8 = collectObjectStorageFormConfig(_0x4c9bd5, currentConfig);
    validateObjectStorageConfig(_0x2408b8, {
      requireEnabled: false
    });
    setObjectStorageToggleBusy(_0x4c9bd5, true);
    setTestButtonBusy(_0x4c9bd5.test, true, tr("actions.testing"), _0x574890);
    setStatus(_0x4c9bd5, "warning", tr("status.testing"));
    const _0x538adb = await testConnection(_0x2408b8);
    const _0xfc3b5e = serializeObjectStorageSettings(markObjectStorageProviderVerified(_0x2408b8, _0x2408b8.providerId, {
      verifiedAt: now()
    }));
    await saveConfig({
      ...getCurrentSnapshot(),
      objectStorage: _0xfc3b5e
    });
    renderObjectStorageForm(_0x4c9bd5, _0xfc3b5e);
    const _0x3721af = _0x538adb?.cleanupOk === false ? " " + tr("status.testCleanupWarning") : "";
    const _0x489528 = "" + tr("status.testSuccess") + _0x3721af;
    setStatus(_0x4c9bd5, "success", _0x489528);
    return {
      ok: true,
      message: _0x489528,
      objectStorage: _0xfc3b5e,
      result: _0x538adb
    };
  } catch (error_525685) {
    const _0x5c4e5e = tr("status.testFailed", {
      error: error_525685?.message || tr("status.unknownError")
    });
    setStatus(_0x4c9bd5, "error", _0x5c4e5e);
    return {
      ok: false,
      error: error_525685,
      message: _0x5c4e5e,
      objectStorage: _0x2408b8
    };
  } finally {
    setTestButtonBusy(_0x4c9bd5.test, false, tr("actions.testing"), _0x574890);
    setObjectStorageToggleBusy(_0x4c9bd5, false);
  }
}
function showToast(_0x28c563, _0x3d14c6 = "") {
  globalThis.window?.showToast?.(_0x28c563, _0x3d14c6);
}
export function initObjectStorageSettings({
  documentObject = globalThis.document,
  windowObject = globalThis.window
} = {}) {
  const elements = getElements(documentObject);
  if (!elements.card || elements.card.dataset?.objectStorageBound === "true") {
    return false;
  }
  elements.card.dataset.objectStorageBound = "true";
  renderObjectStorageForm(elements, getObjectStorageConfig());
  const _0x463be2 = async _0x43dffd => {
    const response_584938 = await saveObjectStorageEnabledState(elements, _0x43dffd);
    if (response_584938.ignored) {
      return;
    }
    showToast(response_584938.ok ? tr("status.saveSuccess") : response_584938.message, response_584938.ok ? "" : response_584938.blocked ? "warning" : "error");
  };
  elements.enabledOn?.addEventListener("click", () => {
    _0x463be2(true);
  });
  elements.enabledOff?.addEventListener("click", () => {
    _0x463be2(false);
  });
  elements.providerButtons?.forEach(element_11324f => {
    element_11324f.addEventListener?.("click", async () => {
      const response_2d8cde = await saveObjectStorageProviderSelection(elements, element_11324f.dataset?.objectStorageProvider);
      if (!response_2d8cde.ok && !response_2d8cde.ignored) {
        showToast(response_2d8cde.message, "error");
      }
    });
  });
  FIELD_IDS.forEach(_0x3300f0 => {
    elements[_0x3300f0]?.addEventListener("change", async () => {
      const response_1d5c5a = await saveObjectStorageFieldChanges(elements);
      if (!response_1d5c5a.ok && !response_1d5c5a.ignored) {
        showToast(response_1d5c5a.message, "error");
      }
    });
  });
  const _0x3d96b4 = _0x12f15f => {
    setAddressingStyleState(elements, _0x12f15f);
    saveObjectStorageFieldChanges(elements).then(response_144c94 => {
      if (!response_144c94.ok && !response_144c94.ignored) {
        showToast(response_144c94.message, "error");
      }
    });
  };
  elements.addressingPath?.addEventListener("click", () => {
    _0x3d96b4("path");
  });
  elements.addressingVirtualHosted?.addEventListener("click", () => {
    _0x3d96b4("virtual-hosted");
  });
  elements.test?.addEventListener("click", async () => {
    const response_347cdd = await verifyObjectStorageConnection(elements);
    if (response_347cdd.ignored) {
      return;
    }
    showToast(response_347cdd.message, response_347cdd.ok ? "" : "error");
  });
  windowObject?.addEventListener?.(API_CONFIG_CHANGED_EVENT, () => {
    renderObjectStorageForm(elements, getObjectStorageConfig());
  });
  return true;
}
export const __objectStorageSettingsForTest = Object.freeze({
  FIELD_IDS: FIELD_IDS,
  PROVIDER_UI: PROVIDER_UI,
  getElements: getElements
});
