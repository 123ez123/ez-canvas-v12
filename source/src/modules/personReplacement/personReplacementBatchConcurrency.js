import { isRunningHubWorkflowQueueTarget } from "../../../api/runningHubWorkflowQueue.js";
import { resolveModelExecution } from "../../manifests/index.js";
const DEFAULT_NON_RUNNINGHUB_CHARACTER_IMAGE_BATCH_CONCURRENCY = 2;
function normalizeTargetCount(_0x1fb08e) {
  return Math.max(1, Math.trunc(Number(_0x1fb08e) || 1));
}
export function resolvePersonReplacementCharacterImageBatchConcurrency({
  targetCount = 1,
  modelId = "",
  provider = "",
  providerProfileId = ""
} = {}) {
  const targetCount2 = normalizeTargetCount(targetCount);
  const modelExecution = resolveModelExecution(modelId, {
    providerHint: provider
  });
  const executionManifest = modelExecution?.executionManifest;
  const _0x531d4a = {
    model: String(modelId || "").trim(),
    provider: String(provider || "").trim(),
    providerProfileId: String(providerProfileId || "").trim()
  };
  if (isRunningHubWorkflowQueueTarget({
    providerId: modelExecution?.modelManifest?.provider || provider,
    adapterType: executionManifest?.adapterType,
    executionManifest: executionManifest,
    payload: _0x531d4a
  })) {
    return targetCount2;
  }
  return Math.min(targetCount2, DEFAULT_NON_RUNNINGHUB_CHARACTER_IMAGE_BATCH_CONCURRENCY);
}
