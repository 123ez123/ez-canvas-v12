import { resolveMinimaxH3Request } from "./minimaxH3VideoResolverShared.js";
function createMediaContent(_0x201594, _0x14274b, _0x426faf) {
  return {
    type: _0x201594,
    [_0x201594]: {
      url: _0x426faf
    },
    role: _0x14274b
  };
}
export function minimaxH3Video({
  currentBody: _0x1e5a99,
  inputImages = [],
  inputVideos = [],
  inputAudios = [],
  payload = {},
  finalPrompt = "",
  finalUrlsBySlot = {}
}) {
  const minimaxH3Request = resolveMinimaxH3Request({
    currentBody: _0x1e5a99,
    inputImages: inputImages,
    inputVideos: inputVideos,
    inputAudios: inputAudios,
    payload: payload,
    finalPrompt: finalPrompt,
    finalUrlsBySlot: finalUrlsBySlot,
    modeFieldId: "minimax_h3_mode",
    providerLabel: "MiniMAX"
  });
  const _0x35da51 = [{
    type: "text",
    text: minimaxH3Request.prompt
  }];
  if (minimaxH3Request.mode === "reference") {
    minimaxH3Request.referenceImages.forEach(_0x41f04f => {
      _0x35da51.push(createMediaContent("image_url", "reference_image", _0x41f04f));
    });
    minimaxH3Request.referenceVideos.forEach(_0x4031f1 => {
      _0x35da51.push(createMediaContent("video_url", "reference_video", _0x4031f1));
    });
    minimaxH3Request.referenceAudios.forEach(_0x7c5884 => {
      _0x35da51.push(createMediaContent("audio_url", "reference_audio", _0x7c5884));
    });
  } else {
    if (minimaxH3Request.firstFrameImage) {
      _0x35da51.push(createMediaContent("image_url", "first_frame", minimaxH3Request.firstFrameImage));
    }
    if (minimaxH3Request.lastFrameImage) {
      _0x35da51.push(createMediaContent("image_url", "last_frame", minimaxH3Request.lastFrameImage));
    }
  }
  return {
    model: String(_0x1e5a99?.model || "MiniMax-H3").trim() || "MiniMax-H3",
    content: _0x35da51,
    resolution: minimaxH3Request.resolution,
    duration: minimaxH3Request.duration,
    ratio: minimaxH3Request.ratio,
    aigc_watermark: minimaxH3Request.watermark
  };
}
