import { getModelProvider } from "../config/modelConfig.js";
import { normalizeProviderId, resolveModelExecution, resolveModelProvider } from "../manifests/index.js";
const RUNNINGHUB_TASK_PROVIDERS = new Set(["runninghub", "runninghubwf"]);
function addProviderId(_0x2d452e, _0x4a24fe) {
  const providerId = normalizeProviderId(_0x4a24fe);
  if (providerId) {
    _0x2d452e.add(providerId);
  }
}
export function resolveImageTaskExecution(_0x405e62, _0x2d8cf8 = "") {
  const providerId = normalizeProviderId(_0x2d8cf8);
  return resolveModelExecution(_0x405e62, {
    providerHint: providerId
  }) || resolveModelExecution(_0x405e62);
}
export function getImageTaskProviderIds(_0x2517f2, _0x3e08b9 = "") {
  const set = new Set();
  addProviderId(set, _0x3e08b9);
  addProviderId(set, resolveModelProvider(_0x2517f2, _0x3e08b9, {
    allowPrefixInference: false
  }));
  const imageTaskExecution = resolveImageTaskExecution(_0x2517f2, _0x3e08b9);
  addProviderId(set, imageTaskExecution?.modelManifest?.provider);
  addProviderId(set, imageTaskExecution?.executionManifest?.provider);
  return set;
}
export function resolveImageTaskProvider(_0x2db834, _0x4362a1 = "", _0x3b97fe = "grsai") {
  const providerId = normalizeProviderId(_0x4362a1);
  if (providerId) {
    return providerId;
  }
  const modelProvider = resolveModelProvider(_0x2db834, "", {
    allowProviderHint: false,
    allowPrefixInference: false
  });
  if (modelProvider) {
    return modelProvider;
  }
  return normalizeProviderId(getModelProvider(String(_0x2db834 || "").trim())) || normalizeProviderId(_0x3b97fe);
}
export function isRunningHubImageTaskModel(_0x470855, _0x282ee4 = "") {
  const imageTaskProviderIds = getImageTaskProviderIds(_0x470855, _0x282ee4);
  return [...imageTaskProviderIds].some(_0x74ea7 => RUNNINGHUB_TASK_PROVIDERS.has(_0x74ea7));
}
export function isDreaminaImageTaskModel(_0x4b9fc1, _0x3a2021 = "") {
  return getImageTaskProviderIds(_0x4b9fc1, _0x3a2021).has("dreamina");
}
export function isRunningHubModelApiImageTask(_0x3943cb, _0x35a4c0 = "") {
  const imageTaskProviderIds = getImageTaskProviderIds(_0x3943cb, _0x35a4c0);
  if (!imageTaskProviderIds.has("runninghub")) {
    return false;
  }
  const imageTaskExecution = resolveImageTaskExecution(_0x3943cb, _0x35a4c0);
  return imageTaskExecution?.modelManifest?.adapterType === "modelApi" && imageTaskExecution?.executionManifest?.adapterType === "modelApi";
}
export function shouldUseRunningHubOpenapiQuery(_0xdc8b80, _0x52e746 = "") {
  if (!isRunningHubImageTaskModel(_0xdc8b80, _0x52e746)) {
    return false;
  }
  if (isRunningHubModelApiImageTask(_0xdc8b80, _0x52e746)) {
    return true;
  }
  const executionManifest = resolveImageTaskExecution(_0xdc8b80, _0x52e746)?.executionManifest;
  return executionManifest?.queryMode === "openapi-v2-query" || executionManifest?.submitMode === "openapi-v2-ai-app";
}
