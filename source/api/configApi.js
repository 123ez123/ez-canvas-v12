import { PROVIDERS_META, resolveProviderApiRoute } from "../src/modules/providers.js";
import { getRunningHubWorkflowDefaultProfileId } from "../src/modules/runningHubProviderProfiles.js";
import { desktopBridge } from "../src/services/desktopBridge.js";
import { get, post } from "./apiBase.js";
import { OBJECT_STORAGE_PROVIDER_IDS } from "./objectStorageProfiles.js";
let apiConfig = null;
let lastPersistedApiConfig = null;
let apiConfigLoadPromise = null;
let apiConfigSaveQueue = Promise.resolve();
let apiConfigSavePendingCount = 0;
let apiConfigSaveRevision = 0;
export const API_CONFIG_CHANGED_EVENT = "aicanvas:api-config-changed";
const SECURE_PROVIDER_FIELDS = ["apiKey", "modelApiKey"];
const SECURE_OBJECT_STORAGE_FIELDS = ["accessKeyId", "secretAccessKey", "sessionToken"];
const LEGACY_GRSAI_KEY_FIELDS = ["apiKey", "apiKeyInput"];
const DEFAULT_SECURE_PROVIDER_IDS = Object.freeze([...new Set([...Object.keys(PROVIDERS_META || {}), "grsai", "openai", "ppio", "apimart", "agnes", "runninghub", "aicanvas"])]);
export function clearApiConfig() {
  apiConfig = null;
  lastPersistedApiConfig = null;
  apiConfigLoadPromise = null;
  apiConfigSaveRevision += 1;
}
export function isApiConfigLoaded() {
  return apiConfig !== null;
}
export function getApiConfigSnapshot() {
  return cloneConfig(apiConfig || {});
}
function notifyApiConfigChanged(_0x3f7a61 = "updated") {
  const window = globalThis.window;
  if (!window || typeof window.dispatchEvent !== "function") {
    return;
  }
  const _0x1e684f = {
    reason: _0x3f7a61
  };
  const _0x17065d = typeof globalThis.CustomEvent === "function" ? new globalThis.CustomEvent(API_CONFIG_CHANGED_EVENT, {
    detail: _0x1e684f
  }) : {
    type: API_CONFIG_CHANGED_EVENT,
    detail: _0x1e684f
  };
  window.dispatchEvent(_0x17065d);
}
function isPlainObject(_0x2cda2c) {
  return !!_0x2cda2c && typeof _0x2cda2c === "object" && !Array.isArray(_0x2cda2c);
}
function cloneConfig(_0x45dda4) {
  if (isPlainObject(_0x45dda4)) {
    return JSON.parse(JSON.stringify(_0x45dda4));
  } else {
    return {};
  }
}
function normalizeProviderId(_0x462516) {
  return String(_0x462516 || "").trim().replace(/[^A-Za-z0-9_-]/g, "");
}
function normalizeComfyUiBaseUrl(_0x4abfa5, _0x1c51a9 = "") {
  const _0x16b003 = String(_0x4abfa5 || _0x1c51a9 || "").trim();
  if (!_0x16b003) {
    return "";
  }
  const _0x19ba85 = /^[a-z][a-z0-9+.-]*:\/\//i.test(_0x16b003);
  try {
    const uRL = new URL(_0x19ba85 ? _0x16b003 : "http://" + _0x16b003);
    uRL.search = "";
    uRL.hash = "";
    return uRL.toString().replace(/\/+$/, "");
  } catch {
    const _0xbe881e = _0x16b003.replace(/[?#].*$/, "").replace(/\/+$/, "");
    if (!_0xbe881e) {
      return "";
    }
    if (_0x19ba85) {
      return _0xbe881e;
    } else {
      return "http://" + _0xbe881e;
    }
  }
}
function buildProviderSecureKey(_0x21ae26, _0x396e0b) {
  const providerId = normalizeProviderId(_0x21ae26);
  const _0x20afa5 = String(_0x396e0b || "").trim();
  if (!providerId || !SECURE_PROVIDER_FIELDS.includes(_0x20afa5)) {
    return "";
  }
  return "apiConfig.providers." + providerId + "." + _0x20afa5;
}
function buildObjectStorageSecureKey(_0xce6b36, _0x741727 = "") {
  const _0x23627a = String(_0xce6b36 || "").trim();
  if (!SECURE_OBJECT_STORAGE_FIELDS.includes(_0x23627a)) {
    return "";
  }
  const providerId = normalizeProviderId(_0x741727);
  if (providerId) {
    return "apiConfig.objectStorage.profiles." + providerId + "." + _0x23627a;
  }
  return "apiConfig.objectStorage." + _0x23627a;
}
function getSecureSettingsApi() {
  if (!desktopBridge.isElectron && !desktopBridge.isChromeShell) {
    const routes = {
      get: "/api/v2/desktop/secure-settings/get",
      set: "/api/v2/desktop/secure-settings/set",
      delete: "/api/v2/desktop/secure-settings/delete"
    };
    const call = async (operation, payload) => {
      const response = await post(routes[operation], payload);
      return response.success ? response.data : { available: false, ok: false };
    };
    return {
      get: payload => call("get", payload),
      set: payload => call("set", payload),
      delete: payload => call("delete", payload)
    };
  }
  const secureSettings = desktopBridge.secureSettings;
  if (secureSettings && typeof secureSettings.get === "function" && typeof secureSettings.set === "function" && typeof secureSettings.delete === "function") {
    return secureSettings;
  }
  return null;
}
function collectProviderIds(_0x37d8bb = {}) {
  const set = new Set(DEFAULT_SECURE_PROVIDER_IDS);
  if (isPlainObject(_0x37d8bb.providers)) {
    Object.keys(_0x37d8bb.providers).forEach(_0x31ee51 => {
      const providerId = normalizeProviderId(_0x31ee51);
      if (providerId) {
        set.add(providerId);
      }
    });
  }
  return [...set];
}
function collectSecureKeys(_0x1fea57 = {}) {
  const _0x19ac07 = [];
  collectProviderIds(_0x1fea57).forEach(_0x2053e0 => {
    SECURE_PROVIDER_FIELDS.forEach(_0x5b3754 => {
      const providerSecureKey = buildProviderSecureKey(_0x2053e0, _0x5b3754);
      if (providerSecureKey) {
        _0x19ac07.push(providerSecureKey);
      }
    });
  });
  SECURE_OBJECT_STORAGE_FIELDS.forEach(_0x1872cd => {
    const objectStorageSecureKey = buildObjectStorageSecureKey(_0x1872cd);
    if (objectStorageSecureKey) {
      _0x19ac07.push(objectStorageSecureKey);
    }
  });
  const set = new Set(OBJECT_STORAGE_PROVIDER_IDS);
  if (isPlainObject(_0x1fea57?.objectStorage?.profiles)) {
    Object.keys(_0x1fea57.objectStorage.profiles).forEach(_0x1cf321 => {
      const providerId = normalizeProviderId(_0x1cf321);
      if (providerId) {
        set.add(providerId);
      }
    });
  }
  set.forEach(_0x1b1877 => {
    SECURE_OBJECT_STORAGE_FIELDS.forEach(_0x3aa0fd => {
      const objectStorageSecureKey = buildObjectStorageSecureKey(_0x3aa0fd, _0x1b1877);
      if (objectStorageSecureKey) {
        _0x19ac07.push(objectStorageSecureKey);
      }
    });
  });
  return _0x19ac07;
}
function stripSensitiveConfigValues(_0x1cf6d2 = {}) {
  const _0x3570e6 = cloneConfig(_0x1cf6d2);
  if (isPlainObject(_0x3570e6.providers)) {
    Object.values(_0x3570e6.providers).forEach(_0x296a95 => {
      if (!isPlainObject(_0x296a95)) {
        return;
      }
      SECURE_PROVIDER_FIELDS.forEach(_0xb85567 => {
        delete _0x296a95[_0xb85567];
      });
    });
  }
  if (isPlainObject(_0x3570e6.objectStorage)) {
    SECURE_OBJECT_STORAGE_FIELDS.forEach(_0x197d3e => {
      delete _0x3570e6.objectStorage[_0x197d3e];
    });
    if (isPlainObject(_0x3570e6.objectStorage.profiles)) {
      Object.values(_0x3570e6.objectStorage.profiles).forEach(_0x52913 => {
        if (!isPlainObject(_0x52913)) {
          return;
        }
        SECURE_OBJECT_STORAGE_FIELDS.forEach(_0x5ee5ab => {
          delete _0x52913[_0x5ee5ab];
        });
      });
    }
  }
  LEGACY_GRSAI_KEY_FIELDS.forEach(_0x55a14c => {
    delete _0x3570e6[_0x55a14c];
  });
  return _0x3570e6;
}
function normalizeConfigForStorage(_0x5848ac = {}) {
  const _0x3096c0 = cloneConfig(_0x5848ac);
  const comfyui = _0x3096c0.providers?.comfyui;
  if (isPlainObject(comfyui)) {
    if (Object.prototype.hasOwnProperty.call(comfyui, "apiUrl") || Object.prototype.hasOwnProperty.call(comfyui, "baseUrl")) {
      comfyui.apiUrl = normalizeComfyUiBaseUrl(comfyui.apiUrl || comfyui.baseUrl || "");
    }
    if (Object.prototype.hasOwnProperty.call(comfyui, "cloudApiUrl") || Object.prototype.hasOwnProperty.call(comfyui, "cloudBaseUrl")) {
      comfyui.cloudApiUrl = normalizeComfyUiBaseUrl(comfyui.cloudApiUrl || comfyui.cloudBaseUrl || "");
    }
  }
  return _0x3096c0;
}
function extractPlaintextSecureValues(_0x411905 = {}) {
  const map = new Map();
  const _0x17cdbb = isPlainObject(_0x411905.providers) ? _0x411905.providers : {};
  Object.entries(_0x17cdbb).forEach(([_0x5609d1, _0x57376e]) => {
    if (!isPlainObject(_0x57376e)) {
      return;
    }
    SECURE_PROVIDER_FIELDS.forEach(_0x41f180 => {
      if (!Object.prototype.hasOwnProperty.call(_0x57376e, _0x41f180)) {
        return;
      }
      const providerSecureKey = buildProviderSecureKey(_0x5609d1, _0x41f180);
      if (!providerSecureKey) {
        return;
      }
      map.set(providerSecureKey, String(_0x57376e[_0x41f180] || ""));
    });
  });
  if (isPlainObject(_0x411905.objectStorage)) {
    SECURE_OBJECT_STORAGE_FIELDS.forEach(_0x3aa8ba => {
      if (!Object.prototype.hasOwnProperty.call(_0x411905.objectStorage, _0x3aa8ba)) {
        return;
      }
      const objectStorageSecureKey = buildObjectStorageSecureKey(_0x3aa8ba);
      if (!objectStorageSecureKey) {
        return;
      }
      map.set(objectStorageSecureKey, String(_0x411905.objectStorage[_0x3aa8ba] || ""));
    });
    if (isPlainObject(_0x411905.objectStorage.profiles)) {
      Object.entries(_0x411905.objectStorage.profiles).forEach(([_0x52a725, _0x382e11]) => {
        if (!isPlainObject(_0x382e11)) {
          return;
        }
        SECURE_OBJECT_STORAGE_FIELDS.forEach(_0x32c454 => {
          if (!Object.prototype.hasOwnProperty.call(_0x382e11, _0x32c454)) {
            return;
          }
          const objectStorageSecureKey = buildObjectStorageSecureKey(_0x32c454, _0x52a725);
          if (!objectStorageSecureKey) {
            return;
          }
          map.set(objectStorageSecureKey, String(_0x382e11[_0x32c454] || ""));
        });
      });
    }
  }
  const _0x1782ac = !!String(_0x17cdbb?.grsai?.apiKey || "").trim();
  if (!_0x1782ac) {
    for (const _0x460caa of LEGACY_GRSAI_KEY_FIELDS) {
      if (!Object.prototype.hasOwnProperty.call(_0x411905, _0x460caa)) {
        continue;
      }
      const _0x51ef75 = String(_0x411905[_0x460caa] || "");
      if (_0x51ef75) {
        map.set(buildProviderSecureKey("grsai", "apiKey"), _0x51ef75);
      }
    }
  }
  return map;
}
function mergeSecureValuesIntoConfig(_0x650f18 = {}, _0x11c626 = {}) {
  const _0x242d2e = stripSensitiveConfigValues(_0x650f18);
  Object.entries(_0x11c626 || {}).forEach(([_0x167f04, _0xd27e0c]) => {
    const _0x914b77 = String(_0x167f04 || "").match(/^apiConfig\.objectStorage\.profiles\.([A-Za-z0-9_-]+)\.(accessKeyId|secretAccessKey|sessionToken)$/);
    if (_0x914b77) {
      const _0x142beb = String(_0xd27e0c || "");
      if (!_0x142beb) {
        return;
      }
      const _0xb6f6b0 = _0x914b77[1];
      const _0x5d65b2 = _0x914b77[2];
      if (!isPlainObject(_0x242d2e.objectStorage)) {
        _0x242d2e.objectStorage = {};
      }
      if (!isPlainObject(_0x242d2e.objectStorage.profiles)) {
        _0x242d2e.objectStorage.profiles = {};
      }
      if (!isPlainObject(_0x242d2e.objectStorage.profiles[_0xb6f6b0])) {
        _0x242d2e.objectStorage.profiles[_0xb6f6b0] = {};
      }
      _0x242d2e.objectStorage.profiles[_0xb6f6b0][_0x5d65b2] = _0x142beb;
      return;
    }
    const _0x140427 = String(_0x167f04 || "").match(/^apiConfig\.objectStorage\.(accessKeyId|secretAccessKey|sessionToken)$/);
    if (_0x140427) {
      const _0x31a44d = String(_0xd27e0c || "");
      if (!_0x31a44d) {
        return;
      }
      if (!isPlainObject(_0x242d2e.objectStorage)) {
        _0x242d2e.objectStorage = {};
      }
      _0x242d2e.objectStorage[_0x140427[1]] = _0x31a44d;
      return;
    }
    const _0x1e1d3c = String(_0x167f04 || "").match(/^apiConfig\.providers\.([A-Za-z0-9_-]+)\.(apiKey|modelApiKey)$/);
    if (!_0x1e1d3c) {
      return;
    }
    const _0x594515 = _0x1e1d3c[1];
    const _0x2c9539 = _0x1e1d3c[2];
    const _0x507674 = String(_0xd27e0c || "");
    if (!_0x507674) {
      return;
    }
    if (!isPlainObject(_0x242d2e.providers)) {
      _0x242d2e.providers = {};
    }
    if (!isPlainObject(_0x242d2e.providers[_0x594515])) {
      _0x242d2e.providers[_0x594515] = {};
    }
    _0x242d2e.providers[_0x594515][_0x2c9539] = _0x507674;
  });
  return _0x242d2e;
}
function hasProviderConfigValue(_0xb92405 = {}) {
  if (!isPlainObject(_0xb92405)) {
    return false;
  }
  return ["apiUrl", "cloudApiUrl", "apiKey", "modelApiKey", "routeId", "concurrentLimit", "workflowConcurrentLimit", "modelConcurrentLimit"].some(_0x18d80a => {
    const _0x296987 = _0xb92405[_0x18d80a];
    return _0x296987 !== undefined && _0x296987 !== null && String(_0x296987).trim() !== "";
  });
}
async function readSecureValues(_0x209572 = {}) {
  const secureSettingsApi = getSecureSettingsApi();
  if (!secureSettingsApi) {
    return {
      available: false,
      values: {}
    };
  }
  try {
    const _0x475e7f = await secureSettingsApi.get({
      keys: collectSecureKeys(_0x209572)
    });
    if (!_0x475e7f?.available) {
      return {
        available: false,
        values: {}
      };
    }
    return {
      available: true,
      values: isPlainObject(_0x475e7f.values) ? _0x475e7f.values : {}
    };
  } catch {
    return {
      available: false,
      values: {}
    };
  }
}
async function writeSecureValues(_0xc8243f) {
  const secureSettingsApi = getSecureSettingsApi();
  if (!secureSettingsApi || !(_0xc8243f instanceof Map)) {
    return {
      available: false,
      changed: false
    };
  }
  const _0x123434 = await secureSettingsApi.get({
    keys: []
  }).catch(() => null);
  if (!_0x123434?.available) {
    return {
      available: false,
      changed: false
    };
  }
  let _0xa7a0ef = false;
  let _0x4a80f6 = false;
  for (const [_0x52bf8e, _0x9c4703] of _0xc8243f.entries()) {
    if (!_0x52bf8e) {
      continue;
    }
    const _0x420755 = String(_0x9c4703 || "");
    if (_0x420755) {
      const _0x36fc64 = await secureSettingsApi.set({
        key: _0x52bf8e,
        value: _0x420755
      });
      if (_0x36fc64?.ok) {
        _0xa7a0ef = true;
      } else {
        _0x4a80f6 = true;
      }
    } else {
      const _0x782f16 = await secureSettingsApi.delete({
        key: _0x52bf8e
      });
      if (_0x782f16?.ok) {
        _0xa7a0ef = true;
      } else {
        _0x4a80f6 = true;
      }
    }
  }
  return {
    available: true,
    changed: _0xa7a0ef,
    failed: _0x4a80f6
  };
}
async function hydrateConfigFromSecureStorage(_0x35f755 = {}) {
  const plaintextSecureValues = extractPlaintextSecureValues(_0x35f755);
  const {
    available: available,
    values: values
  } = await readSecureValues(_0x35f755);
  if (!available) {
    return _0x35f755;
  }
  let _0x20fc9b = {
    ...values
  };
  if (plaintextSecureValues.size > 0) {
    const _0x3fb769 = await writeSecureValues(plaintextSecureValues);
    if (_0x3fb769.available && !_0x3fb769.failed) {
      plaintextSecureValues.forEach((_0xc9f553, _0x2754a5) => {
        if (String(_0xc9f553 || "")) {
          _0x20fc9b[_0x2754a5] = String(_0xc9f553 || "");
        } else {
          delete _0x20fc9b[_0x2754a5];
        }
      });
      const _0x4300f4 = stripSensitiveConfigValues(_0x35f755);
      await post("/api/config", _0x4300f4).catch(() => null);
    }
  }
  return mergeSecureValuesIntoConfig(_0x35f755, _0x20fc9b);
}
function _syncLegacyWindowApiKeys(_0x53679c) {
  if (typeof window === "undefined") {
    return;
  }
  const providers = _0x53679c?.providers || {};
  const apiKey = _0x53679c?.apiKey || "";
  window._appApiKey = providers.grsai?.apiKey || apiKey || "";
  window._runningHubApiKey = providers.runninghub?.apiKey || "";
  window._runningHubModelApiKey = providers.runninghub?.modelApiKey || "";
}
export async function fetchApiConfigFromServer() {
  if (apiConfigLoadPromise) {
    return apiConfigLoadPromise;
  }
  const _0x5db757 = (async () => {
    const _0x5ea5ea = await get("/api/config");
    if (!_0x5ea5ea.success) {
      throw new Error(_0x5ea5ea.error || "获取配置失败");
    }
    apiConfig = await hydrateConfigFromSecureStorage(_0x5ea5ea.data || {});
    lastPersistedApiConfig = cloneConfig(apiConfig);
    _syncLegacyWindowApiKeys(apiConfig);
    notifyApiConfigChanged("loaded");
    return apiConfig;
  })();
  apiConfigLoadPromise = _0x5db757;
  try {
    return await _0x5db757;
  } finally {
    if (apiConfigLoadPromise === _0x5db757) {
      apiConfigLoadPromise = null;
    }
  }
}
async function persistApiConfigToServer(_0x2fd03b, _0x544dfc) {
  const configForStorage = normalizeConfigForStorage(_0x2fd03b || {});
  const plaintextSecureValues = extractPlaintextSecureValues(configForStorage);
  const _0x1febad = await writeSecureValues(plaintextSecureValues);
  const _0x1c7dbc = [...plaintextSecureValues.keys()].some(_0x4d6505 => String(_0x4d6505 || "").startsWith("apiConfig.objectStorage."));
  if (_0x1c7dbc && (!_0x1febad.available || _0x1febad.failed)) {
    throw new Error("安全存储不可用，无法保存对象存储访问密钥");
  }
  const _0x267e32 = _0x1febad.available && !_0x1febad.failed ? stripSensitiveConfigValues(configForStorage) : configForStorage;
  const _0x1c019f = await post("/api/config", _0x267e32);
  if (!_0x1c019f.success) {
    throw new Error(_0x1c019f.error || "保存配置失败");
  }
  lastPersistedApiConfig = cloneConfig(configForStorage);
  if (_0x544dfc === apiConfigSaveRevision) {
    apiConfig = cloneConfig(configForStorage);
    _syncLegacyWindowApiKeys({
      providers: configForStorage?.providers || {}
    });
    notifyApiConfigChanged("saved");
  }
  return _0x1c019f.data;
}
export function saveApiConfigToServer(_0x255c10) {
  const configForStorage = normalizeConfigForStorage(_0x255c10 || {});
  const _0x163732 = ++apiConfigSaveRevision;
  apiConfig = cloneConfig(configForStorage);
  _syncLegacyWindowApiKeys({
    providers: configForStorage?.providers || {}
  });
  notifyApiConfigChanged("save-pending");
  apiConfigSavePendingCount += 1;
  const _0x532cb7 = apiConfigSaveQueue.catch(() => {}).then(() => persistApiConfigToServer(configForStorage, _0x163732)).catch(_0x56f766 => {
    if (_0x163732 === apiConfigSaveRevision) {
      apiConfig = lastPersistedApiConfig === null ? null : cloneConfig(lastPersistedApiConfig);
      _syncLegacyWindowApiKeys({
        providers: apiConfig?.providers || {}
      });
      notifyApiConfigChanged("save-failed");
    }
    throw _0x56f766;
  }).finally(() => {
    apiConfigSavePendingCount = Math.max(0, apiConfigSavePendingCount - 1);
  });
  apiConfigSaveQueue = _0x532cb7;
  return _0x532cb7;
}
export async function ensureConfig() {
  if (apiConfigSavePendingCount > 0) {
    await apiConfigSaveQueue.catch(() => {});
  }
  if (apiConfig) {
    return;
  }
  await fetchApiConfigFromServer();
}
export function getProviderConfig(_0x475dbf) {
  if (_0x475dbf === "runninghubwf") {
    const runningHubWorkflowDefaultProfileId = getRunningHubWorkflowDefaultProfileId(apiConfig || {});
    const _0x572f16 = PROVIDERS_META[runningHubWorkflowDefaultProfileId];
    const defaultUrl = _0x572f16?.defaultUrl || "https://www.runninghub.cn";
    const _0xa7e442 = apiConfig?.providers?.[runningHubWorkflowDefaultProfileId] || {};
    return {
      ..._0xa7e442,
      apiUrl: (_0xa7e442.apiUrl || defaultUrl).replace(/\/+$/, ""),
      apiKey: _0xa7e442.apiKey || "",
      modelApiKey: "",
      providerProfileId: runningHubWorkflowDefaultProfileId,
      rhProviderProfileId: runningHubWorkflowDefaultProfileId
    };
  }
  const _0x1f9d94 = PROVIDERS_META[_0x475dbf];
  const defaultUrl = _0x1f9d94?.defaultUrl || "https://grsai.dakka.com.cn";
  const _0x276f62 = apiConfig?.providers?.[_0x475dbf];
  if (hasProviderConfigValue(_0x276f62)) {
    const providerApiRoute = resolveProviderApiRoute(_0x475dbf, _0x276f62);
    if (providerApiRoute) {
      return {
        ..._0x276f62,
        ...providerApiRoute,
        apiKey: _0x276f62.apiKey || "",
        modelApiKey: _0x276f62.modelApiKey || ""
      };
    }
    if (_0x475dbf === "comfyui") {
      return {
        ..._0x276f62,
        apiUrl: normalizeComfyUiBaseUrl(_0x276f62.apiUrl || _0x276f62.baseUrl, defaultUrl),
        cloudApiUrl: normalizeComfyUiBaseUrl(_0x276f62.cloudApiUrl || _0x276f62.cloudBaseUrl || ""),
        apiKey: _0x276f62.apiKey || "",
        modelApiKey: _0x276f62.modelApiKey || ""
      };
    }
    return {
      ..._0x276f62,
      apiUrl: (_0x276f62.apiUrl || defaultUrl).replace(/\/+$/, ""),
      apiKey: _0x276f62.apiKey || "",
      modelApiKey: _0x276f62.modelApiKey || ""
    };
  }
  if (_0x475dbf === "grsai") {
    return {
      apiUrl: (apiConfig?.apiUrlInput || apiConfig?.apiUrl || defaultUrl).replace(/\/+$/, ""),
      apiKey: apiConfig?.apiKeyInput || apiConfig?.apiKey || "",
      modelApiKey: ""
    };
  }
  const providerApiRoute = resolveProviderApiRoute(_0x475dbf);
  if (providerApiRoute) {
    return {
      ...providerApiRoute,
      apiKey: "",
      modelApiKey: ""
    };
  }
  return {
    apiUrl: defaultUrl,
    apiKey: "",
    modelApiKey: ""
  };
}
export async function resolveRunningHubWorkflowAccess(_0x270476 = "") {
  await ensureConfig();
  const _0x27e489 = String(_0x270476 || "").trim();
  const providerConfig = getProviderConfig(_0x27e489 || "runninghubwf");
  return {
    apiKey: String(providerConfig?.apiKey || "").trim(),
    apiUrl: String(providerConfig?.apiUrl || "").trim().replace(/\/+$/, ""),
    providerProfileId: String(_0x27e489 || providerConfig?.providerProfileId || "").trim()
  };
}
export function getObjectStorageConfig() {
  return cloneConfig(isPlainObject(apiConfig?.objectStorage) ? apiConfig.objectStorage : {});
}
