import { PERSON_REPLACEMENT_DEFAULT_VIDEO_MODEL_ID, PERSON_REPLACEMENT_DEFAULT_VIDEO_PROMPT, PERSON_REPLACEMENT_VIDEO_INPUT_MODE_CHARACTER_REFERENCE, resolvePersonReplacementVideoGenerationFps, resolvePersonReplacementVideoImageInput, resolvePersonReplacementVideoParameterPolicy } from "./personReplacementProject.js";
import { buildPersonReplacementVideoSlotPayloadPatch, resolvePersonReplacementVideoSlotState } from "./personReplacementVideoInputs.js";
import { buildModelUiSchemaDefaultParams } from "../../components/aigenImage/uiSchemaRenderer.js";
import { resolveModelExecution, resolveModelProvider } from "../../manifests/index.js";
import { applyVideoAdaptiveAspectRatio } from "../videoAspectRatioExecution.js";
const normalizeText = _0x5bc4f8 => String(_0x5bc4f8 ?? "").trim();
export function buildPersonReplacementVideoRequest({
  currentProject: _0x4e8a63,
  shot: _0x109f8c,
  modelId = _0x4e8a63.settings.replacementModelId || PERSON_REPLACEMENT_DEFAULT_VIDEO_MODEL_ID,
  provider = resolveModelProvider(modelId),
  providerProfileId = _0x4e8a63.settings.replacementVideoProviderProfileId,
  resolvedExecution = resolveModelExecution(modelId),
  installId = "",
  imageInput = resolvePersonReplacementVideoImageInput(_0x4e8a63, _0x109f8c),
  slotState = resolvePersonReplacementVideoSlotState(_0x4e8a63, _0x109f8c)
} = {}) {
  const _0x2b4dc4 = (Array.isArray(_0x109f8c.people) ? _0x109f8c.people : []).filter(_0x1554e4 => _0x1554e4.targetCharacterId).length;
  const _0x2a581b = imageInput.mode === PERSON_REPLACEMENT_VIDEO_INPUT_MODE_CHARACTER_REFERENCE;
  const personReplacementVideoParameterPolicy = resolvePersonReplacementVideoParameterPolicy({
    modelId: modelId,
    inputMode: imageInput.mode,
    generationParams: _0x4e8a63.settings.replacementVideoGenerationParams
  });
  const _0x4284eb = {
    rhVideoResolution: 1024,
    rhVideoFrames: 0,
    rhScail2PersonCount: _0x2a581b ? 1 : Math.max(1, _0x2b4dc4),
    rhScailDetectPrompt: "person",
    ...buildModelUiSchemaDefaultParams(modelId),
    ...personReplacementVideoParameterPolicy.generationParams,
    rhVideoFps: resolvePersonReplacementVideoGenerationFps(_0x4e8a63.settings),
    ...(_0x2a581b ? {
      rhScail2PersonCount: 1
    } : {})
  };
  const {
    payloadPatch: payloadPatch
  } = buildPersonReplacementVideoSlotPayloadPatch({
    project: _0x4e8a63,
    shot: _0x109f8c,
    generationParams: _0x4284eb
  });
  if (payloadPatch.maskVideoUrl && _0x4284eb.rhSubtractSubject === true) {
    _0x4284eb.rhSubtractSubject = false;
    payloadPatch.subtractSubject = false;
  }
  if (payloadPatch.rhBerniniFunction) {
    _0x4284eb.rhBerniniFunction = payloadPatch.rhBerniniFunction;
  }
  const _0x5d534e = {
    model: modelId,
    provider: provider,
    providerProfileId: providerProfileId,
    ...(installId ? {
      installId: installId
    } : {}),
    prompt: normalizeText(_0x109f8c.videoPrompt) || (resolvedExecution?.modelManifest?.prompt?.emptyPolicy === "allow" ? "" : PERSON_REPLACEMENT_DEFAULT_VIDEO_PROMPT),
    videoUrl: slotState.slotEntries.sourceVideo.url,
    inputUrls: [imageInput.imageRef],
    ...payloadPatch,
    generationParams: _0x4284eb
  };
  applyVideoAdaptiveAspectRatio(_0x5d534e, {
    nodeData: {
      generationParams: _0x4284eb
    },
    modelManifest: resolvedExecution?.modelManifest,
    provider: provider,
    model: modelId,
    sourceWidth: Number(_0x109f8c.frame?.width) || 0,
    sourceHeight: Number(_0x109f8c.frame?.height) || 0
  });
  return _0x5d534e;
}
