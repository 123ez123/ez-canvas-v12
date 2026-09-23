import { normalizeProviderId, resolveModelExecution } from "../../manifests/index.js";
export { buildImageGenerationAsyncTaskPatch as buildAsyncTaskPatch, buildImageGenerationDreaminaTaskPatch as buildDreaminaTaskPatch, buildImageGenerationRunningHubTaskPatch as buildRunningHubTaskPatch } from "../../core/generationTaskProtocolState.js";
function resolveTaskModelExecution(_0xfb91d9, _0x3c093e) {
  const providerId = normalizeProviderId(_0x3c093e);
  return resolveModelExecution(_0xfb91d9, {
    providerHint: providerId
  }) || resolveModelExecution(_0xfb91d9);
}
function resolveTaskProviderIds(_0x34d6ba, _0x103b84) {
  const taskModelExecution = resolveTaskModelExecution(_0x34d6ba, _0x103b84);
  return [normalizeProviderId(_0x103b84), normalizeProviderId(taskModelExecution?.modelManifest?.provider), normalizeProviderId(taskModelExecution?.executionManifest?.provider)].filter(Boolean);
}
export const isRunningHubTaskModel = (_0x43d593, _0x371455) => {
  const taskProviderIds = resolveTaskProviderIds(_0x43d593, _0x371455);
  return taskProviderIds.includes("runninghub") || taskProviderIds.includes("runninghubwf");
};
export const isRunningHubModelApiTaskModel = (_0xd0f9a5, _0x932ecd) => {
  const taskModelExecution = resolveTaskModelExecution(_0xd0f9a5, _0x932ecd);
  const taskProviderIds = resolveTaskProviderIds(_0xd0f9a5, _0x932ecd);
  return taskProviderIds.includes("runninghub") && taskModelExecution?.modelManifest?.adapterType === "modelApi" && taskModelExecution?.executionManifest?.adapterType === "modelApi";
};
export const isDreaminaTaskModel = (_0x57cda7, _0xede801) => {
  return resolveTaskProviderIds(_0x57cda7, _0xede801).includes("dreamina");
};
export const persistRunningHubResumeCache = () => {
  try {
    window._triggerLocalCacheSave?.();
  } catch {}
};
