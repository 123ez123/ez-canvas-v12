import { ensureConfig, getProviderConfig, isApiConfigLoaded } from "../../api/configApi.js";
import { fetchCliProviderStatuses, getCachedCliProviderStatus } from "../../api/cliProviderApi.js";
import { fetchDreaminaCliStatusFromServer, getCachedDreaminaCliStatus } from "../../api/dreaminaCliApi.js";
import { normalizeProviderId, resolveModelExecution, resolveModelProvider } from "../manifests/index.js";
import { PROVIDERS_META } from "../modules/providers.js";
import { normalizeModelProviderProfileId } from "../modules/modelProviderProfileSelection.js";
import { resolveRunningHubModelApiProfileId } from "../modules/runningHubProviderProfiles.js";
import { autoVerifyProviderConnection, getProviderConnectionFailureDetail } from "./providerConnectionAutoVerification.js";
const CREDENTIAL_FREE_PROVIDERS = new Set(["aicanvas", "claude-cli"]);
const KNOWN_CONFIGURABLE_PROVIDERS = new Set(Object.keys(PROVIDERS_META || {}));
const CLI_STATUS_REQUESTS = new Map();
function normalizeAdapterType(_0x1fa626) {
  const _0x3ddc1f = String(_0x1fa626 || "").trim().toLowerCase();
  if (["modelapi", "model-api", "model_api"].includes(_0x3ddc1f)) {
    return "modelApi";
  }
  if (["localruntime", "local-runtime", "local_runtime"].includes(_0x3ddc1f)) {
    return "localRuntime";
  }
  if (_0x3ddc1f === "workflow") {
    return "workflow";
  } else {
    return "";
  }
}
function normalizeProfileId(_0x12be36) {
  return String(_0x12be36 || "").trim().toLowerCase();
}
function getResolvedManifestContext(payload = {}) {
  const _0x32151c = String(payload.modelId || payload.model || "").trim();
  const _0x30b9f0 = String(payload.provider || "").trim();
  const _0x209ae0 = payload.modelManifest && payload.executionManifest ? {
    modelManifest: payload.modelManifest,
    executionManifest: payload.executionManifest
  } : resolveModelExecution(_0x32151c) || (_0x30b9f0 ? resolveModelExecution(_0x32151c, {
    providerHint: _0x30b9f0
  }) : null);
  return {
    modelId: _0x32151c,
    modelManifest: _0x209ae0?.modelManifest || payload.modelManifest || null,
    executionManifest: _0x209ae0?.executionManifest || payload.executionManifest || null
  };
}
function resolveProviderId(_0xfa5441, execution) {
  return normalizeProviderId(execution.modelManifest?.provider || execution.executionManifest?.provider || _0xfa5441.provider || resolveModelProvider(execution.modelId));
}
function resolveConfigProviderId({
  providerId: _0x3b944a,
  adapterType: _0x3a3961,
  providerProfileId: _0x263af
}) {
  const profileId = normalizeProfileId(_0x263af);
  if (profileId && KNOWN_CONFIGURABLE_PROVIDERS.has(profileId)) {
    return profileId;
  }
  if (_0x3b944a === "runninghub" && (profileId === "runninghub" || profileId === "runninghub-international")) {
    return profileId;
  }
  if (_0x3b944a === "runninghub-international") {
    return "runninghub-international";
  }
  if (_0x3b944a === "runninghubwf") {
    if (["runninghub", "runninghub-international"].includes(profileId)) {
      return profileId;
    } else {
      return "runninghub";
    }
  }
  if (_0x3a3961 === "workflow" && _0x3b944a === "runninghub") {
    return profileId || "runninghub";
  }
  return _0x3b944a;
}
function getCustomProviderDisplayName(_0x583dce, _0x45c761) {
  return String(_0x583dce?.extensions?.customProvider?.displayName || PROVIDERS_META[_0x45c761]?.label || _0x45c761 || "当前模型服务").trim();
}
function resolveCliProviderId(_0x255733, execution) {
  const providerId = normalizeProviderId(execution.executionManifest?.extensions?.cliProvider);
  if (providerId) {
    return providerId;
  }
  if (_0x255733 === "dreamina") {
    return "dreamina";
  }
  if (["openai-cli", "codex-cli"].includes(_0x255733)) {
    return "codex";
  }
  return "";
}
function getCliLoginFieldIds(_0x3887da) {
  if (_0x3887da === "dreamina") {
    return ["btnDreaminaAuth", "dreaminaSettingsCard"];
  }
  if (_0x3887da === "codex") {
    return ["btnCodexCliLogin", "codexCliSettingsCard"];
  }
  return [];
}
function getCliProviderLabel(_0x49f8b2, _0x44290c) {
  if (_0x49f8b2 === "dreamina") {
    return "即梦 CLI";
  }
  if (_0x49f8b2 === "codex") {
    return "OpenAI CLI";
  }
  return _0x44290c;
}
function getCredentialFieldIds({
  providerId: _0x3ba4ec,
  configProviderId: _0x1ded5f,
  credentialField: _0x397eee,
  connectionCapability: _0x5d6786
}) {
  if (_0x3ba4ec === "comfyui") {
    if (_0x5d6786 === "cloud") {
      return ["providerUrl-comfyui-cloud"];
    } else {
      return ["providerUrl-comfyui"];
    }
  }
  if (_0x3ba4ec === "runninghub" || _0x3ba4ec === "runninghubwf") {
    if (_0x397eee === "modelApiKey") {
      return ["providerKey-" + _0x1ded5f + "-model", "providerKey-" + _0x1ded5f];
    } else {
      return ["providerKey-" + _0x1ded5f, "providerKey-" + _0x1ded5f + "-model"];
    }
  }
  if (/^custom_[a-z0-9_-]+$/i.test(_0x3ba4ec)) {
    return ["customProviderApiKey"];
  }
  return ["providerKey-" + (_0x1ded5f || _0x3ba4ec)];
}
function getModelAuthorizationCapability(execution = {}) {
  return String(execution.modelManifest?.extensions?.credentialAuthorization?.capability || "").trim();
}
function getComfyUiConnectionCapability(_0x26d332, execution = {}) {
  if (_0x26d332 !== "comfyui") {
    return "";
  }
  const _0x5431ed = String(execution.executionManifest?.extensions?.comfyui?.baseUrlMode || execution.modelManifest?.extensions?.comfyUiWorkflow?.baseUrlMode || "local").trim().toLowerCase();
  if (_0x5431ed === "cloud") {
    return "cloud";
  } else {
    return "local";
  }
}
export function resolveModelCredentialRequirement(_0x1005d8 = {}) {
  const resolvedManifestContext = getResolvedManifestContext(_0x1005d8);
  const providerId = resolveProviderId(_0x1005d8, resolvedManifestContext);
  const adapterType = normalizeAdapterType(_0x1005d8.adapterType || resolvedManifestContext.executionManifest?.adapterType || resolvedManifestContext.modelManifest?.adapterType);
  const _0x59e788 = Boolean(resolvedManifestContext.modelManifest || resolvedManifestContext.executionManifest);
  const profileId = normalizeProfileId(_0x1005d8.providerProfileId || _0x1005d8.rhProviderProfileId || _0x1005d8.payload?.providerProfileId || _0x1005d8.payload?.rhProviderProfileId);
  const _0x216d01 = profileId || (providerId === "runninghubwf" && adapterType === "workflow" ? normalizeProfileId(getProviderConfig("runninghubwf")?.providerProfileId) : "");
  const modelProviderProfileId = normalizeModelProviderProfileId(resolvedManifestContext.modelManifest || resolvedManifestContext.modelId, _0x216d01);
  const _0x485d7f = modelProviderProfileId || (providerId === "runninghub" && adapterType === "modelApi" ? resolveRunningHubModelApiProfileId(resolvedManifestContext.modelManifest?.modelId || resolvedManifestContext.modelId, _0x216d01) : _0x59e788 ? "" : _0x216d01);
  const configProviderId = resolveConfigProviderId({
    providerId: providerId,
    adapterType: adapterType,
    providerProfileId: _0x485d7f
  });
  const customProviderDisplayName = getCustomProviderDisplayName(resolvedManifestContext.modelManifest, configProviderId || providerId);
  const cliProviderId = resolveCliProviderId(providerId, resolvedManifestContext);
  if (_0x1005d8.credentialRequired === false || !providerId) {
    return {
      required: false,
      adapterType: adapterType,
      providerId: providerId,
      configProviderId: configProviderId,
      providerLabel: customProviderDisplayName,
      modelId: resolvedManifestContext.modelId,
      credentialField: "",
      fieldIds: []
    };
  }
  if (cliProviderId) {
    return {
      required: true,
      requirementType: "cliLogin",
      adapterType: adapterType,
      providerId: providerId,
      configProviderId: "",
      providerLabel: getCliProviderLabel(cliProviderId, customProviderDisplayName),
      cliProviderId: cliProviderId,
      modelId: resolvedManifestContext.modelId,
      credentialField: "cliLogin",
      keyType: "cliLogin",
      fieldIds: getCliLoginFieldIds(cliProviderId)
    };
  }
  if (adapterType === "localRuntime" || CREDENTIAL_FREE_PROVIDERS.has(providerId)) {
    return {
      required: false,
      adapterType: adapterType,
      providerId: providerId,
      configProviderId: configProviderId,
      providerLabel: customProviderDisplayName,
      modelId: resolvedManifestContext.modelId,
      credentialField: "",
      fieldIds: []
    };
  }
  const _0xedd76b = /^custom_[a-z0-9_-]+$/i.test(providerId);
  if (!_0x59e788 && !_0xedd76b && !KNOWN_CONFIGURABLE_PROVIDERS.has(providerId)) {
    return {
      required: false,
      adapterType: adapterType,
      providerId: providerId,
      configProviderId: configProviderId,
      providerLabel: customProviderDisplayName,
      modelId: resolvedManifestContext.modelId,
      credentialField: "",
      fieldIds: []
    };
  }
  const _0x309cba = providerId === "comfyui" ? "apiUrl" : ["runninghub", "runninghub-international"].includes(providerId) && adapterType === "modelApi" ? "modelApiKey" : "apiKey";
  const _0x42171d = _0x309cba === "modelApiKey" ? "modelApi" : _0x309cba === "apiKey" ? adapterType : "endpoint";
  const modelAuthorizationCapability = getModelAuthorizationCapability(resolvedManifestContext);
  const comfyUiConnectionCapability = getComfyUiConnectionCapability(providerId, resolvedManifestContext);
  return {
    required: true,
    ...(modelAuthorizationCapability ? {
      requirementType: "modelAuthorization",
      authorizationCapability: modelAuthorizationCapability
    } : {}),
    adapterType: adapterType,
    providerId: providerId,
    configProviderId: configProviderId,
    providerLabel: customProviderDisplayName,
    providerProfileId: _0x485d7f,
    modelId: resolvedManifestContext.modelId,
    credentialField: _0x309cba,
    keyType: _0x42171d,
    ...(comfyUiConnectionCapability ? {
      connectionCapability: comfyUiConnectionCapability
    } : {}),
    verificationRequired: !_0xedd76b && KNOWN_CONFIGURABLE_PROVIDERS.has(configProviderId || providerId),
    fieldIds: getCredentialFieldIds({
      providerId: providerId,
      configProviderId: configProviderId,
      credentialField: _0x309cba,
      connectionCapability: comfyUiConnectionCapability
    })
  };
}
function readCredentialValue(_0xebccc4, _0x28701e = {}) {
  const payload = _0x28701e.payload || {};
  const providerConfig = _0x28701e.providerConfig || {};
  if (_0xebccc4.credentialField === "apiUrl") {
    const _0x4281f0 = _0xebccc4.connectionCapability === "cloud" ? providerConfig.cloudApiUrl : providerConfig.apiUrl;
    const _0x52bcf0 = _0xebccc4.connectionCapability === "cloud" ? "" : PROVIDERS_META?.comfyui?.defaultUrl;
    return String(_0x4281f0 || payload.apiUrl || payload.baseUrl || _0x52bcf0 || "").trim();
  }
  if (_0xebccc4.credentialField === "modelApiKey") {
    return String(providerConfig.modelApiKey || payload.modelApiKey || payload.apiKey || "").trim();
  }
  return String(providerConfig.apiKey || payload.apiKey || "").trim();
}
function buildMissingCredentialMessage(_0x543cba) {
  if (_0x543cba.credentialField === "cliLogin") {
    return "请先登录 " + _0x543cba.providerLabel;
  }
  if (_0x543cba.credentialField === "apiUrl") {
    return "请先配置 " + _0x543cba.providerLabel + " 服务地址";
  }
  if (_0x543cba.credentialField === "modelApiKey") {
    return "请先配置 " + _0x543cba.providerLabel + " 模型 API Key";
  }
  if (_0x543cba.adapterType === "workflow") {
    return "请先配置 " + _0x543cba.providerLabel + " 工作流 API Key";
  }
  return "请先配置 " + _0x543cba.providerLabel + " API Key";
}
function getProviderConnectionStatus(_0x4d48d5 = {}) {
  return String(_0x4d48d5?.connectionVerification?.status || "").trim().toLowerCase();
}
function isProviderConnectionVerified(_0x25d1fa = {}) {
  return getProviderConnectionStatus(_0x25d1fa) === "passed";
}
function getProviderConnectionCapability(_0x796294 = {}) {
  const profileId = normalizeProfileId(_0x796294.configProviderId);
  if (profileId === "comfyui") {
    if (["local", "cloud"].includes(_0x796294.connectionCapability)) {
      return _0x796294.connectionCapability;
    } else {
      return "local";
    }
  }
  if (!["runninghub", "runninghub-international"].includes(profileId)) {
    return "";
  }
  if (_0x796294.credentialField === "modelApiKey") {
    return "modelApi";
  } else if (_0x796294.credentialField === "apiKey") {
    return "workflow";
  } else {
    return "";
  }
}
function getProviderConnectionCapabilityStatus(_0x2e2f1a, _0x33cb3b = {}) {
  return String(_0x33cb3b?.connectionVerification?.capabilities?.[_0x2e2f1a]?.status || "").trim().toLowerCase();
}
function isProviderConnectionCapabilityVerified(_0x2825ca, _0x226b87 = {}) {
  return getProviderConnectionCapabilityStatus(_0x2825ca, _0x226b87) === "passed";
}
function getConnectionCapabilityLabel(_0x36483a = "") {
  if (_0x36483a === "workflow") {
    return "工作流 API Key";
  } else if (_0x36483a === "modelApi") {
    return "模型 API Key";
  } else if (_0x36483a === "cloud") {
    return "云端连接";
  } else if (_0x36483a === "local") {
    return "本地连接";
  } else {
    return "API 连接";
  }
}
function buildUnverifiedConnectionMessage(_0x4dd5b3, _0x329a7b = "") {
  return "请先验证 " + _0x4dd5b3.providerLabel + " " + getConnectionCapabilityLabel(_0x329a7b);
}
function isModelAuthorizationVerified(_0x515fa9, _0x5ece2c = {}) {
  const _0x328d62 = String(_0x515fa9?.authorizationCapability || "").trim();
  if (!_0x328d62) {
    return false;
  }
  return String(_0x5ece2c?.connectionVerification?.capabilities?.[_0x328d62]?.status || "").trim().toLowerCase() === "passed";
}
function getModelAuthorizationStatus(_0x31038c, _0x40e7c2 = {}) {
  const _0x3c75e3 = String(_0x31038c?.authorizationCapability || "").trim();
  if (_0x3c75e3) {
    return getProviderConnectionCapabilityStatus(_0x3c75e3, _0x40e7c2);
  } else {
    return "";
  }
}
export function evaluateModelGenerationReadiness(_0x53d8a5 = {}) {
  const requirement = _0x53d8a5.requirement || resolveModelCredentialRequirement(_0x53d8a5);
  if (!requirement.required) {
    return {
      ready: true,
      status: "ready",
      reason: "credential-not-required",
      ...requirement,
      message: ""
    };
  }
  if (requirement.credentialField === "cliLogin") {
    const cliStatus = _0x53d8a5.cliStatus;
    if (!cliStatus || typeof cliStatus !== "object" || Array.isArray(cliStatus)) {
      return {
        ready: false,
        status: "loading",
        reason: "cli-status-loading",
        ...requirement,
        message: ""
      };
    }
    if (cliStatus.loggedIn === true) {
      return {
        ready: true,
        status: "ready",
        reason: "cli-login-present",
        ...requirement,
        message: ""
      };
    }
    return {
      ready: false,
      status: "missing",
      reason: "cli-login-missing",
      ...requirement,
      message: buildMissingCredentialMessage(requirement)
    };
  }
  if (_0x53d8a5.configLoaded === false && !_0x53d8a5.providerConfig && !_0x53d8a5.payload) {
    return {
      ready: false,
      status: "loading",
      reason: "config-loading",
      ...requirement,
      message: ""
    };
  }
  const credentialValue = readCredentialValue(requirement, _0x53d8a5);
  if (credentialValue) {
    const providerConfig = _0x53d8a5.providerConfig && typeof _0x53d8a5.providerConfig === "object" && !Array.isArray(_0x53d8a5.providerConfig);
    const _0x5e67df = providerConfig ? Boolean(readCredentialValue(requirement, {
      providerConfig: _0x53d8a5.providerConfig,
      payload: {}
    })) : false;
    if (requirement.requirementType === "modelAuthorization") {
      if (providerConfig && isModelAuthorizationVerified(requirement, _0x53d8a5.providerConfig)) {
        return {
          ready: true,
          status: "ready",
          reason: "model-authorization-verified",
          ...requirement,
          message: ""
        };
      }
      if (!_0x5e67df) {
        return {
          ready: true,
          status: "ready",
          reason: "credential-present",
          ...requirement,
          message: ""
        };
      }
      if (getModelAuthorizationStatus(requirement, _0x53d8a5.providerConfig) === "failed") {
        return {
          ready: false,
          status: "missing",
          reason: "model-authorization-missing",
          ...requirement,
          message: "请在设置中重新测试 " + requirement.providerLabel + "，确认当前模型服务已开通"
        };
      }
      return {
        ready: true,
        status: "unverified",
        reason: "model-authorization-unverified",
        ...requirement,
        message: requirement.providerLabel + " 将在首次生成时自动验证"
      };
    }
    const providerConnectionCapability = getProviderConnectionCapability(requirement);
    if (requirement.verificationRequired && providerConfig && _0x5e67df) {
      const _0x5c4ce9 = providerConnectionCapability ? isProviderConnectionCapabilityVerified(providerConnectionCapability, _0x53d8a5.providerConfig) : isProviderConnectionVerified(_0x53d8a5.providerConfig);
      if (!_0x5c4ce9) {
        const _0x609be = providerConnectionCapability ? getProviderConnectionCapabilityStatus(providerConnectionCapability, _0x53d8a5.providerConfig) : getProviderConnectionStatus(_0x53d8a5.providerConfig);
        if (_0x609be === "failed") {
          if (normalizeProfileId(requirement.configProviderId) === "comfyui" && ["local", "cloud"].includes(providerConnectionCapability)) {
            return {
              ready: true,
              status: "unverified",
              reason: "connection-capability-retry-required",
              ...requirement,
              message: buildUnverifiedConnectionMessage(requirement, providerConnectionCapability) + "失败；本次生成将重新验证"
            };
          }
          return {
            ready: false,
            status: "missing",
            reason: "connection-validation-failed",
            ...requirement,
            message: providerConnectionCapability ? requirement.providerLabel + " " + getConnectionCapabilityLabel(providerConnectionCapability) + " 验证失败，请检查 Key 后重试" : requirement.providerLabel + " API 验证失败，请检查 Key 后重试"
          };
        }
        return {
          ready: true,
          status: "unverified",
          reason: providerConnectionCapability ? "connection-capability-unverified" : "connection-unverified",
          ...requirement,
          message: buildUnverifiedConnectionMessage(requirement, providerConnectionCapability) + "；首次生成时将自动验证"
        };
      }
    }
    return {
      ready: true,
      status: "ready",
      reason: requirement.verificationRequired && providerConfig ? providerConnectionCapability ? "connection-capability-verified" : "connection-verified" : "credential-present",
      ...requirement,
      message: ""
    };
  }
  return {
    ready: false,
    status: "missing",
    reason: "credential-missing",
    ...requirement,
    message: buildMissingCredentialMessage(requirement)
  };
}
export function getModelGenerationReadiness(_0x1ebcf8 = {}) {
  const modelCredentialRequirement = resolveModelCredentialRequirement(_0x1ebcf8);
  if (modelCredentialRequirement.credentialField === "cliLogin") {
    const _0xc006aa = modelCredentialRequirement.cliProviderId === "dreamina" ? getCachedDreaminaCliStatus() : getCachedCliProviderStatus(modelCredentialRequirement.cliProviderId);
    return evaluateModelGenerationReadiness({
      ..._0x1ebcf8,
      requirement: modelCredentialRequirement,
      cliStatus: _0xc006aa
    });
  }
  const isApiConfigLoaded2 = isApiConfigLoaded();
  const _0x3b4d4d = isApiConfigLoaded2 ? getProviderConfig(modelCredentialRequirement.configProviderId || modelCredentialRequirement.providerId) : null;
  return evaluateModelGenerationReadiness({
    ..._0x1ebcf8,
    requirement: modelCredentialRequirement,
    configLoaded: isApiConfigLoaded2,
    providerConfig: _0x3b4d4d
  });
}
async function ensureCliProviderStatus(_0x4d7311) {
  const _0x454f25 = _0x4d7311 === "dreamina" ? getCachedDreaminaCliStatus() : getCachedCliProviderStatus(_0x4d7311);
  if (_0x454f25) {
    return _0x454f25;
  }
  if (CLI_STATUS_REQUESTS.has(_0x4d7311)) {
    return CLI_STATUS_REQUESTS.get(_0x4d7311);
  }
  const _0x199788 = _0x4d7311 === "dreamina" ? fetchDreaminaCliStatusFromServer({
    refresh: true
  }) : fetchCliProviderStatuses().then(() => getCachedCliProviderStatus(_0x4d7311));
  CLI_STATUS_REQUESTS.set(_0x4d7311, _0x199788);
  try {
    return await _0x199788;
  } finally {
    CLI_STATUS_REQUESTS.delete(_0x4d7311);
  }
}
export async function ensureModelGenerationReadiness(_0x5d1d4b = {}) {
  const modelCredentialRequirement = resolveModelCredentialRequirement(_0x5d1d4b);
  if (modelCredentialRequirement.credentialField === "cliLogin") {
    await ensureCliProviderStatus(modelCredentialRequirement.cliProviderId);
    return getModelGenerationReadiness(_0x5d1d4b);
  }
  await ensureConfig();
  const modelGenerationReadiness = getModelGenerationReadiness(_0x5d1d4b);
  if (_0x5d1d4b.autoVerify !== true || modelGenerationReadiness.status !== "unverified") {
    return modelGenerationReadiness;
  }
  let _0x5212c4;
  try {
    _0x5212c4 = await autoVerifyProviderConnection(modelCredentialRequirement);
  } catch (error_11e013) {
    _0x5212c4 = {
      ok: false,
      error: error_11e013?.message || "API 连接验证失败"
    };
  }
  const modelGenerationReadiness2 = getModelGenerationReadiness(_0x5d1d4b);
  if (modelGenerationReadiness2.ready && modelGenerationReadiness2.status !== "unverified") {
    return modelGenerationReadiness2;
  }
  return {
    ...modelGenerationReadiness2,
    ready: false,
    status: "missing",
    reason: "connection-validation-failed",
    message: modelCredentialRequirement.providerLabel + " 自动验证未通过：" + getProviderConnectionFailureDetail(_0x5212c4),
    validationResult: _0x5212c4
  };
}
export function createMissingModelCredentialError(_0x1457c3) {
  const _0x3cb505 = _0x1457c3?.status === "missing" ? _0x1457c3 : evaluateModelGenerationReadiness(_0x1457c3 || {});
  const error = new Error(_0x3cb505.message || "当前模型缺少可用的 API Key");
  error.name = "ModelCredentialMissingError";
  error.code = "MODEL_CREDENTIAL_MISSING";
  error.provider = _0x3cb505.providerId;
  error.providerId = _0x3cb505.configProviderId || _0x3cb505.providerId;
  error.keyType = _0x3cb505.keyType;
  error.adapterType = _0x3cb505.adapterType;
  error.model = _0x3cb505.modelId;
  error.fieldIds = _0x3cb505.fieldIds;
  return error;
}
