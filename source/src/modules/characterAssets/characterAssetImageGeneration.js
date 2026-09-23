import { resolveModelProvider, sanitizeModelUiSchemaParams } from "../../manifests/index.js";
function normalizeText(_0x3358a7) {
  return String(_0x3358a7 ?? "").trim();
}
export function normalizeCharacterAssetImageGenerationParams(_0x4da8ce, _0x558f3c = {}) {
  const _0x1dd84a = sanitizeModelUiSchemaParams(_0x4da8ce, _0x558f3c, {
    includeDefaults: true
  });
  if (Object.prototype.hasOwnProperty.call(_0x1dd84a, "batchSize")) {
    _0x1dd84a.batchSize = 1;
  }
  return _0x1dd84a;
}
export function buildCharacterAssetImageGenerationPayload({
  prompt = "",
  modelId = "",
  provider = "",
  providerProfileId = "",
  generationParams = {},
  referenceImageUrls = []
} = {}) {
  const text = normalizeText(modelId);
  const characterAssetImageGenerationParams = normalizeCharacterAssetImageGenerationParams(text, generationParams);
  return {
    model: text,
    provider: resolveModelProvider(text, provider),
    ...(normalizeText(providerProfileId) ? {
      providerProfileId: normalizeText(providerProfileId)
    } : {}),
    prompt: normalizeText(prompt),
    inputUrls: [...new Set((Array.isArray(referenceImageUrls) ? referenceImageUrls : []).map(normalizeText).filter(Boolean))],
    generationParams: characterAssetImageGenerationParams,
    aspectRatio: characterAssetImageGenerationParams.aspectRatio || "1:1",
    imageSize: characterAssetImageGenerationParams.imageSize || "2K",
    batchSize: 1
  };
}
