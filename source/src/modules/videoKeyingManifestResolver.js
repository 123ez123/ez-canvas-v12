import { RH_VIDEO_MATTING_MODEL_ID, getModelManifest } from "../manifests/index.js";
export function getVideoKeyingExtension() {
  const videoKeying = getModelManifest(RH_VIDEO_MATTING_MODEL_ID)?.extensions?.videoKeying;
  if (!videoKeying) {
    throw new Error("Video keying manifest extension missing");
  }
  return videoKeying;
}
export function getVideoKeyingModelId() {
  return getVideoKeyingExtension().modelId || RH_VIDEO_MATTING_MODEL_ID;
}
export function getVideoKeyingExecutionId(_0x46ab21) {
  if (_0x46ab21 === "remove") {
    return getVideoKeyingExtension().removeExecutionId;
  } else {
    return getVideoKeyingExtension().keyingExecutionId;
  }
}
export function isVideoKeyingModel(_0xade4d9) {
  return String(_0xade4d9 || "").trim() === getVideoKeyingModelId() || !!getModelManifest(_0xade4d9)?.extensions?.videoKeying;
}
