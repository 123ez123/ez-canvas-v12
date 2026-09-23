import { generateImage } from "../../../../api/aiImageApi.js";
import { resolveCanvasImageSourceUrl } from "../../../services/canvasMediaLocalService.js";
import { getImageGenerationResultError } from "../../aigenImage/imageGenerationResultRenderer.js";
import { resolveModelExecution, sanitizeModelUiSchemaParams } from "../../../manifests/index.js";
import { RH_IMAGE_DEPTH_MODEL_ID } from "../../../manifests/image/runninghub/runningHubImageDepthManifest.js";
import { showProviderApiKeyMissingToast } from "../../../modules/providerApiKeyMissingToast.js";
import { t } from "../../../i18n/index.js";
export const IMAGE_DEPTH_TASK_TYPE = "image-depth";
export const imageDepthText = _0x3fdd62 => t("nodeToolbar.imageDepth." + _0x3fdd62);
export async function submitImageDepthTask(_0x9aa6a4, _0x4cbb2a, node, _0x55c375) {
  const {
    store: store,
    ensureConfig: ensureConfig,
    getProviderConfig: getProviderConfig,
    submitTask: submitTask,
    generateId: generateId,
    calcSafeSpawnPosNearNode: calcSafeSpawnPosNearNode,
    calcDisplaySizeByMedia: calcDisplaySizeByMedia,
    buildSourceMediaNodePayload: buildSourceMediaNodePayload,
    buildImageGenerationResultPatch: buildImageGenerationResultPatch,
    buildImageGenerationFailurePatch: buildImageGenerationFailurePatch,
    cancelRunningHubRemoteTaskQuietly: cancelRunningHubRemoteTaskQuietly,
    notifyImageToolbarTaskChange: notifyImageToolbarTaskChange,
    generateImage: _0x476bfd = generateImage
  } = _0x9aa6a4;
  const canvasImageSourceUrl = resolveCanvasImageSourceUrl(node.images?.[node.mainImageIndex || 0] || node);
  if (!canvasImageSourceUrl) {
    throw new Error(imageDepthText("missingImage"));
  }
  const modelExecution = resolveModelExecution(RH_IMAGE_DEPTH_MODEL_ID);
  if (!modelExecution) {
    throw new Error(imageDepthText("missingWorkflow"));
  }
  const {
    modelManifest: modelManifest,
    executionManifest: executionManifest
  } = modelExecution;
  const _0x2e10e4 = sanitizeModelUiSchemaParams(modelManifest.modelId, _0x4cbb2a.generationParams);
  await ensureConfig();
  if (!_0x55c375()) {
    return null;
  }
  const providerConfig = getProviderConfig(_0x4cbb2a.providerProfileId || modelManifest.provider) || {};
  const providerProfileId = _0x4cbb2a.providerProfileId || providerConfig.providerProfileId;
  if (!String(providerConfig.apiKey || "").trim()) {
    showProviderApiKeyMissingToast(imageDepthText("missingKey"), {
      providerId: providerProfileId || modelManifest.provider
    });
    return null;
  }
  const _0x23569f = calcDisplaySizeByMedia(node.width || 300, node.height || 300);
  const _0x1c5a38 = calcSafeSpawnPosNearNode((store.getStateRaw?.() || store.getState()).nodes, node, _0x23569f.width, _0x23569f.height);
  const id = generateId("source-image-depth");
  return submitTask({
    sourceNodeId: node.id,
    trigger: "toolbar",
    taskType: IMAGE_DEPTH_TASK_TYPE,
    provider: modelManifest.provider,
    adapterType: modelManifest.adapterType,
    modelId: modelManifest.modelId,
    executionId: executionManifest.id,
    payload: {
      model: modelManifest.modelId,
      provider: modelManifest.provider,
      providerProfileId: providerProfileId,
      apiKey: providerConfig.apiKey,
      runningHubApiUrl: providerConfig.apiUrl,
      inputUrls: [canvasImageSourceUrl],
      prompt: "",
      generationParams: _0x2e10e4,
      ..._0x2e10e4
    },
    cancellable: true,
    resumable: true,
    pauseOnAbort: "afterTaskId",
    onTaskChange: notifyImageToolbarTaskChange,
    createTargetNode: ({
      startPatch: _0x479441,
      protocolPatch: _0xba3b80
    }) => buildSourceMediaNodePayload({
      id: id,
      type: "source-image",
      ..._0x1c5a38,
      ..._0x23569f,
      name: imageDepthText("processing"),
      src: "",
      localPath: "",
      provider: modelManifest.provider,
      model: modelManifest.modelId,
      rhTaskUseOpenapiQuery: true,
      ..._0x479441,
      ..._0xba3b80
    }),
    submit: async (_0x2e1605, _0x102ba9) => {
      if (_0x55c375()) {
        store.setSelectedNodes([_0x102ba9.targetNodeId]);
      }
      const _0x35ae71 = await _0x476bfd(_0x2e1605, {
        signal: _0x102ba9.signal,
        runningHubWorkflowQueueLease: _0x102ba9.runningHubWorkflowQueueLease,
        onRunningHubWorkflowQueueChange: _0x102ba9.onRunningHubWorkflowQueueChange,
        onTaskMeta: ({
          taskId: _0x549aa3
        }) => _0x102ba9.onTaskId?.(_0x549aa3)
      });
      const imageGenerationResultError = getImageGenerationResultError(_0x35ae71);
      if (imageGenerationResultError) {
        throw new Error(imageGenerationResultError);
      }
      return _0x35ae71;
    },
    cancel: ({
      taskId: _0x44cf8b
    }) => cancelRunningHubRemoteTaskQuietly({
      taskId: _0x44cf8b,
      apiKey: providerConfig.apiKey,
      providerProfileId: providerProfileId,
      label: "ImageDepth"
    }),
    resultBuilder: (_0x100bdf, _0x3b8316) => ({
      ...buildImageGenerationResultPatch(_0x100bdf, {
        startedAt: _0x3b8316.startedAt
      }),
      name: imageDepthText("result"),
      needsAutoResize: true
    }),
    failureBuilder: (_0x5b53a8, _0xb6736c) => ({
      ...buildImageGenerationFailurePatch({
        error: _0x5b53a8.message || String(_0x5b53a8),
        startedAt: _0xb6736c.startedAt
      }),
      name: imageDepthText("failed")
    }),
    cancelledBuilder: () => ({
      name: imageDepthText("cancelled")
    })
  }, {
    store: store,
    isTargetCurrent: _0x55c375
  });
}
