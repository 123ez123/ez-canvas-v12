import { translateMinimaxH3EditorAssetMentions } from "../minimaxH3Prompt.js";
import { appendRunningHubReferenceMediaInputs, normalizeRunningHubReferenceMediaUrls } from "./runningHubReferenceMediaResolverShared.js";
import { resolveRunningHubHailuoH3OmniDimensions } from "./runningHubHailuoH3OmniResolver.js";
function getPlainObject(_0x1ea697) {
  if (_0x1ea697 && typeof _0x1ea697 === "object" && !Array.isArray(_0x1ea697)) {
    return _0x1ea697;
  } else {
    return {};
  }
}
function getPayloadParam(_0x13c8e2, _0x4e4588, _0x29c0be) {
  const plainObject = getPlainObject(_0x13c8e2?.generationParams);
  if (Object.prototype.hasOwnProperty.call(plainObject, _0x4e4588)) {
    return plainObject[_0x4e4588];
  }
  if (Object.prototype.hasOwnProperty.call(_0x13c8e2 || {}, _0x4e4588)) {
    return _0x13c8e2[_0x4e4588];
  }
  return _0x29c0be;
}
function mergeReferenceInputs(..._0x510347) {
  return normalizeRunningHubReferenceMediaUrls(_0x510347.flatMap(_0x25d302 => Array.isArray(_0x25d302) ? _0x25d302 : [_0x25d302]));
}
export async function resolveRunningHubHailuoH3AudioDrivenPayload({
  executionManifest: _0x43156f,
  payload: _0x1d732e,
  finalPrompt: _0xc1e438,
  apiKey: _0x830b3a,
  ctx: _0x5e8083,
  helpers: _0x3922bb
}) {
  const mapping = _0x43156f.mapping || {};
  const referenceNode = mapping.referenceNode || {};
  const referenceLimits = mapping.referenceLimits || {};
  const _0x4ea74d = [];
  const plainObject = getPlainObject(_0x1d732e?.inputUrlsBySlot);
  const _0x33d542 = {
    ..._0x1d732e,
    inputImages: mergeReferenceInputs(_0x1d732e?.inputImages),
    inputVideos: mergeReferenceInputs(_0x1d732e?.inputVideos, _0x1d732e?.videoUrl),
    inputAudios: mergeReferenceInputs(_0x1d732e?.inputAudios, plainObject.audio, _0x1d732e?.audioUrl)
  };
  await appendRunningHubReferenceMediaInputs({
    payload: _0x33d542,
    apiKey: _0x830b3a,
    ctx: _0x5e8083,
    helpers: _0x3922bb,
    nodeInfoList: _0x4ea74d,
    specs: [{
      kind: "image",
      payloadField: "inputImages",
      loaderNodes: mapping.imageLoaderNodes,
      referenceNodeId: referenceNode.nodeId,
      referenceFieldPrefixes: [referenceNode.imageFieldPrefix],
      slotCount: Number(referenceLimits.image) || 4,
      maxCount: Number(referenceLimits.image) || 4,
      maxCountMessage: "海螺H3音频驱动最多支持 4 张图片",
      mappingMissingMessage: "海螺H3音频驱动图片节点映射不完整",
      uploadFailedMessage: "海螺H3音频驱动图片上传失败"
    }, {
      kind: "video",
      payloadField: "inputVideos",
      loaderNodes: mapping.videoLoaderNodes,
      referenceNodeId: referenceNode.nodeId,
      referenceFieldPrefixes: [referenceNode.videoFieldPrefix],
      slotCount: Number(referenceLimits.video) || 1,
      maxCount: Number(referenceLimits.video) || 1,
      maxCountMessage: "海螺H3音频驱动最多支持 1 个视频",
      mappingMissingMessage: "海螺H3音频驱动视频节点映射不完整",
      uploadFailedMessage: "海螺H3音频驱动视频上传失败"
    }, {
      kind: "audio",
      payloadField: "inputAudios",
      loaderNodes: mapping.audioLoaderNodes,
      referenceNodeId: referenceNode.nodeId,
      referenceFieldPrefixes: [referenceNode.audioFieldPrefix],
      slotCount: Number(referenceLimits.audio) || 1,
      maxCount: Number(referenceLimits.audio) || 1,
      minCount: 1,
      maxCountMessage: "海螺H3音频驱动只允许 1 个音频参考",
      minCountMessage: "海螺H3音频驱动必须接入音频参考",
      mappingMissingMessage: "海螺H3音频驱动音频节点映射不完整",
      uploadFailedMessage: "海螺H3音频驱动音频上传失败"
    }]
  });
  _0x3922bb.pushManifestNode(_0x4ea74d, mapping.promptNode, translateMinimaxH3EditorAssetMentions(_0xc1e438));
  const runningHubHailuoH3OmniDimensions = resolveRunningHubHailuoH3OmniDimensions(_0x1d732e, mapping);
  _0x3922bb.pushManifestNode(_0x4ea74d, mapping.widthNode, runningHubHailuoH3OmniDimensions.width);
  _0x3922bb.pushManifestNode(_0x4ea74d, mapping.heightNode, runningHubHailuoH3OmniDimensions.height);
  _0x3922bb.pushManifestNode(_0x4ea74d, mapping.accelerationNode, _0x3922bb.getMappedValue(getPayloadParam(_0x1d732e, mapping.accelerationNode?.field, mapping.accelerationNode?.defaultValue), mapping.accelerationNode));
  return _0x3922bb.buildTaskCreateVideoWorkflowRequest({
    executionManifest: _0x43156f,
    payload: _0x1d732e,
    apiKey: _0x830b3a,
    nodeInfoList: _0x4ea74d
  });
}
