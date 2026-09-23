import { APIMART_VIDEO_MODELS } from "./apimartVideoModelApiManifests.js";
import { BAILIAN_VIDEO_MODELS } from "./bailianVideoModelApiManifests.js";
import { GRSAI_VIDEO_MODELS } from "./grsaiVideoModelApiManifests.js";
import { MINIMAX_VIDEO_MODELS } from "./minimaxVideoModelApiManifests.js";
import { RUNNINGHUB_HAILUO_H3_VIDEO_MODELS } from "./runningHubHailuoH3VideoModelApiManifests.js";
import { RUNNINGHUB_VIDEO_MODELS } from "./runningHubVideoModelApiManifests.js";
import { VOLCENGINE_VIDEO_MODELS } from "./volcengineVideoModelApiManifests.js";
import { AGNES_VIDEO_MODELS } from "./agnesVideoModelApiManifests.js";
import { getRunningHubModelApiProfileIds } from "../../../modules/runningHubProviderProfiles.js";
import { APIMART_VIDEO_RESPONSE_MAPPING, APIMART_VIDEO_TASK_POLLING, SEEDANCE_VIDEO_RATIO_POLICY, VIDEO_SIZE_RATIO_POLICY, createVideoExecutionManifest, createVideoModelApiManifest } from "./vendorVideoModelApiShared.js";
const VENDOR_VIDEO_MODELS = Object.freeze([...BAILIAN_VIDEO_MODELS, ...GRSAI_VIDEO_MODELS, ...APIMART_VIDEO_MODELS, ...MINIMAX_VIDEO_MODELS, ...RUNNINGHUB_HAILUO_H3_VIDEO_MODELS, ...RUNNINGHUB_VIDEO_MODELS, ...VOLCENGINE_VIDEO_MODELS, ...AGNES_VIDEO_MODELS]);
function isSeedanceVideoManifest(_0x406f07) {
  return _0x406f07?.endpointMode === "seedance-video-generation" || _0x406f07?.executionExtensions?.bodyResolver === "volcengineSeedance2Video";
}
function getVideoManifestRatioPolicy(_0x21ea56) {
  if (_0x21ea56?.ratioPolicy) {
    return _0x21ea56.ratioPolicy;
  }
  if (isSeedanceVideoManifest(_0x21ea56)) {
    return SEEDANCE_VIDEO_RATIO_POLICY;
  } else {
    return VIDEO_SIZE_RATIO_POLICY;
  }
}
export const vendorVideoModelApiModelManifests = Object.freeze(VENDOR_VIDEO_MODELS.map(payload => createVideoModelApiManifest({
  modelId: payload.modelId,
  executionId: payload.executionId,
  displayName: payload.displayName,
  provider: payload.provider || "apimart",
  vip: payload.vip === true,
  aliases: payload.aliases,
  icon: payload.icon || "AM",
  description: payload.description,
  fields: payload.fields,
  inputSlots: payload.inputSlots,
  prompt: payload.prompt,
  help: payload.help,
  footerPlacementOrder: payload.footerPlacementOrder,
  extensions: Object.freeze({
    ...(payload.extensions || {}),
    ...(payload.provider === "runninghub" ? {
      providerProfiles: getRunningHubModelApiProfileIds(payload.modelId)
    } : {}),
    ratioPolicy: getVideoManifestRatioPolicy(payload)
  }),
  ratioPolicy: getVideoManifestRatioPolicy(payload)
})));
export const vendorVideoModelApiExecutionManifests = Object.freeze(VENDOR_VIDEO_MODELS.map(payload => createVideoExecutionManifest({
  id: payload.executionId,
  model: payload.model,
  provider: payload.provider || "apimart",
  endpoint: payload.endpoint || "/v1/videos/generations",
  endpointMode: payload.endpointMode,
  extensions: payload.executionExtensions,
  bodyMapping: payload.bodyMapping,
  modeModels: payload.modeModels,
  responseMapping: payload.responseMapping || APIMART_VIDEO_RESPONSE_MAPPING,
  taskPolling: Object.prototype.hasOwnProperty.call(payload, "taskPolling") ? payload.taskPolling : APIMART_VIDEO_TASK_POLLING,
  resultTaskIdPath: payload.resultTaskIdPath || "task_id"
})));
