import { isAdaptiveRatioLabel, pickClosestRatioForProviderModel, resolveAdaptiveSourceSize } from "../../../api/imageRatioPolicy.js";
import { resolveModelProvider } from "../../manifests/index.js";
import { normalizeCharacterAssetImageGenerationParams } from "../characterAssets/characterAssetImageGeneration.js";
import { applyWorkspaceCharacterAssetPromptPreset, WORKSPACE_CHARACTER_ASSET_PROMPT_PRESET_NONE_ID, WORKSPACE_CHARACTER_ASSET_PROMPT_PRESETS } from "../workspaceAssetPromptPresets.js";
import { getPersonReplacementImageResults, resolvePersonReplacementImageSourceRef, resolvePersonReplacementImageResultRef } from "./personReplacementProject.js";
import { buildPersonReplacementPromptPackage } from "./personReplacementPromptCompiler.js";
import { composePersonReplacementImagePrompt, PERSON_REPLACEMENT_PROMPT_MODE_TEST } from "./personReplacementPromptMode.js";
import { localPathToUrl } from "../../utils/localMediaPath.js";
import { getPersonReplacementPromptReferenceReviewMessage } from "./personReplacementPromptReferenceReview.js";
import { resolvePersonReplacementPromptMentionRef } from "./personReplacementPromptMentions.js";
import { resolvePromptTextWithTextRefs, sanitizePromptHtmlForCommit } from "../nodePromptShared.js";
import { getRecoverablePersonReplacementGenerationTask, isPersonReplacementGenerationTaskActive, normalizePersonReplacementGenerationTaskIdentity } from "./personReplacementGenerationTaskIdentity.js";
export const PERSON_REPLACEMENT_CHARACTER_ASSET_PROMPT_PRESETS = Object.freeze(WORKSPACE_CHARACTER_ASSET_PROMPT_PRESETS.filter(_0xec067e => [WORKSPACE_CHARACTER_ASSET_PROMPT_PRESET_NONE_ID, "character-three-view", "character-three-view-face"].includes(_0xec067e.id)));
const PERSON_REPLACEMENT_DEFAULT_ASSET_PROMPT_PRESET_ID = PERSON_REPLACEMENT_CHARACTER_ASSET_PROMPT_PRESETS.find(_0x304629 => _0x304629.id === "character-three-view")?.id || PERSON_REPLACEMENT_CHARACTER_ASSET_PROMPT_PRESETS[0]?.id || "character-three-view";
const PERSON_REPLACEMENT_IMAGE_GENERATION_STATUSES = new Set(["idle", "queued", "submitting", "running", "succeeded", "failed"]);
function normalizeText(_0x2e8f12) {
  return String(_0x2e8f12 ?? "").trim();
}
function normalizePromptEnhancementSnapshot(_0x522cfa = {}) {
  const _0xb6be3c = _0x522cfa && typeof _0x522cfa === "object" && !Array.isArray(_0x522cfa) ? _0x522cfa : {};
  const text = normalizeText(_0xb6be3c.prompt);
  if (!text) {
    return null;
  }
  return {
    prompt: text,
    modelId: normalizeText(_0xb6be3c.modelId),
    provider: normalizeText(_0xb6be3c.provider),
    providerProfileId: normalizeText(_0xb6be3c.providerProfileId),
    createdAt: normalizeText(_0xb6be3c.createdAt),
    analysis: _0xb6be3c.analysis && typeof _0xb6be3c.analysis === "object" && !Array.isArray(_0xb6be3c.analysis) ? _0xb6be3c.analysis : {}
  };
}
function getPositiveSize(node = {}) {
  const _0x1e42ef = Number(node?.width);
  const _0x11a805 = Number(node?.height);
  if (Number.isFinite(_0x1e42ef) && _0x1e42ef > 0 && Number.isFinite(_0x11a805) && _0x11a805 > 0) {
    return {
      width: _0x1e42ef,
      height: _0x11a805
    };
  } else {
    return null;
  }
}
function stableSerialize(_0xc4c459) {
  if (_0xc4c459 === null || typeof _0xc4c459 !== "object") {
    return JSON.stringify(_0xc4c459);
  }
  if (Array.isArray(_0xc4c459)) {
    return "[" + _0xc4c459.map(_0x5ea956 => stableSerialize(_0x5ea956)).join(",") + "]";
  }
  return "{" + Object.keys(_0xc4c459).filter(_0x235cd7 => _0xc4c459[_0x235cd7] !== undefined).sort().map(_0x235747 => JSON.stringify(_0x235747) + ":" + stableSerialize(_0xc4c459[_0x235747])).join(",") + "}";
}
export function createPersonReplacementImagePromptRequestResolver({
  documentObject = null
} = {}) {
  return ({
    project = {},
    shot = {},
    promptPackage = {}
  } = {}) => {
    const personReplacementPromptReferenceReviewMessage = getPersonReplacementPromptReferenceReviewMessage(shot, promptPackage);
    if (personReplacementPromptReferenceReviewMessage) {
      throw new Error(personReplacementPromptReferenceReviewMessage);
    }
    const text = normalizeText(shot.imagePrompt);
    const element_6e17b8 = text ? (documentObject || globalThis.document)?.createElement?.("div") : null;
    const _0x151d35 = [];
    let _0x93f1fc = text;
    if (element_6e17b8) {
      element_6e17b8.innerHTML = sanitizePromptHtmlForCommit(text);
      element_6e17b8.querySelectorAll?.(".ref-pill").forEach(_0x59a957 => {
        const personReplacementPromptMentionRef = resolvePersonReplacementPromptMentionRef(_0x59a957, {
          project: project,
          promptPackage: promptPackage,
          shot: shot
        });
        const _0x401c4c = _0x149e80 => (localPathToUrl(_0x149e80.ref) || _0x149e80.ref) === personReplacementPromptMentionRef?.url;
        const _0x4e33ff = promptPackage.referenceImages?.find(_0x40e74c => _0x40e74c.slot === personReplacementPromptMentionRef?.referenceSlot) || promptPackage.referenceImages?.find(_0x4c876e => _0x401c4c(_0x4c876e) && (_0x4c876e.targetCharacterId || _0x4c876e.targetSceneId) === personReplacementPromptMentionRef?.assetId) || promptPackage.referenceImages?.find(_0x401c4c);
        if (_0x4e33ff) {
          _0x59a957.replaceWith(element_6e17b8.ownerDocument.createTextNode("图" + _0x4e33ff.slot));
        }
      });
      _0x93f1fc = resolvePromptTextWithTextRefs({
        promptEl: element_6e17b8,
        assetInputRefs: _0x151d35,
        assetMediaCounts: {
          image: promptPackage.referenceImages?.length || 0,
          video: 0,
          audio: 0
        },
        allowedAssetTypes: ["image"],
        resolveAssetMentionRef: _0x403043 => resolvePersonReplacementPromptMentionRef(_0x403043, {
          project: project,
          promptPackage: promptPackage,
          shot: shot
        }),
        dedupeAssetMentions: true
      });
    }
    return {
      savedPrompt: text,
      requestPrompt: composePersonReplacementImagePrompt(promptPackage, _0x93f1fc),
      promptAssetRefs: _0x151d35
    };
  };
}
export function createPersonReplacementImageGenerationMappingRevision({
  project = {},
  shot = {}
} = {}) {
  const personReplacementPromptPackage = buildPersonReplacementPromptPackage({
    project: project,
    shot: shot
  });
  return stableSerialize({
    shot: {
      id: normalizeText(shot.id),
      keyframeRef: normalizeText(shot.keyframeRef),
      imageSourceRef: resolvePersonReplacementImageSourceRef(shot),
      frame: shot.frame,
      sceneReference: shot.sceneReference,
      people: (Array.isArray(shot.people) ? shot.people : []).map(_0x438ec7 => ({
        id: normalizeText(_0x438ec7.id),
        sourceCharacterId: normalizeText(_0x438ec7.sourceCharacterId),
        targetCharacterId: normalizeText(_0x438ec7.targetCharacterId),
        targetAppearanceId: normalizeText(_0x438ec7.targetAppearanceId),
        label: normalizeText(_0x438ec7.label),
        replacementScope: normalizeText(_0x438ec7.replacementScope),
        bbox: _0x438ec7.locator?.bbox || _0x438ec7.bbox
      }))
    },
    prompt: {
      mode: personReplacementPromptPackage.promptMode,
      bindingPrompt: personReplacementPromptPackage.bindingPrompt,
      references: personReplacementPromptPackage.referenceImages.map(_0x4ee864 => ({
        role: normalizeText(_0x4ee864.role),
        ref: normalizeText(_0x4ee864.ref),
        targetCharacterId: normalizeText(_0x4ee864.targetCharacterId),
        targetAppearanceId: normalizeText(_0x4ee864.targetAppearanceId),
        targetSceneId: normalizeText(_0x4ee864.targetSceneId),
        targetSceneAppearanceId: normalizeText(_0x4ee864.targetSceneAppearanceId)
      })),
      unmappedPersonIds: personReplacementPromptPackage.unmappedPersonIds,
      missingLocatorPersonIds: personReplacementPromptPackage.missingLocatorPersonIds,
      unresolvedOrientationPersonIds: personReplacementPromptPackage.unresolvedOrientationPersonIds,
      overflowPersonIds: personReplacementPromptPackage.overflowPersonIds
    }
  });
}
export function createPersonReplacementImageGenerationRequestRevision({
  project = {},
  shot = {},
  payload = {},
  sourceImageSize = {}
} = {}) {
  const _0x2c6bb4 = shot.replacementPromptMode === "positioning" ? buildPersonReplacementPromptPackage({
    project: project,
    shot: shot
  }) : null;
  const locationGuideSlot = _0x2c6bb4?.locationGuideSlot || 0;
  const ref = _0x2c6bb4?.referenceImages[locationGuideSlot - 1]?.ref || "";
  return stableSerialize({
    mappingRevision: createPersonReplacementImageGenerationMappingRevision({
      project: project,
      shot: shot
    }),
    payload: shot.replacementPromptMode === PERSON_REPLACEMENT_PROMPT_MODE_TEST && payload.inputUrls?.length ? {
      ...payload,
      inputUrls: [resolvePersonReplacementImageSourceRef(shot), ...payload.inputUrls.slice(1)]
    } : locationGuideSlot && payload.inputUrls?.length ? {
      ...payload,
      inputUrls: payload.inputUrls.map((_0x18d68c, _0x3fa751) => _0x3fa751 === locationGuideSlot - 1 ? ref : _0x18d68c)
    } : payload,
    sourceImageSize: getPositiveSize(sourceImageSize)
  });
}
export function appendPersonReplacementImageResult(_0x527d70 = {}, _0x2739 = {}) {
  const personReplacementImageResults = getPersonReplacementImageResults(_0x527d70);
  const personReplacementImageResultRef = resolvePersonReplacementImageResultRef(_0x2739);
  const index = personReplacementImageResults.findIndex(_0x52dc98 => resolvePersonReplacementImageResultRef(_0x52dc98) === personReplacementImageResultRef);
  if (index >= 0) {
    return {
      results: personReplacementImageResults,
      activeIndex: index
    };
  }
  return {
    results: [...personReplacementImageResults, {
      ..._0x2739
    }],
    activeIndex: personReplacementImageResults.length
  };
}
export function normalizePersonReplacementAssetPromptPresetId(_0x1cb87e = "") {
  const _0x2961ac = PERSON_REPLACEMENT_CHARACTER_ASSET_PROMPT_PRESETS.find(_0x2bd13c => _0x2bd13c.id === normalizeText(_0x1cb87e));
  return _0x2961ac?.id || PERSON_REPLACEMENT_DEFAULT_ASSET_PROMPT_PRESET_ID;
}
export function applyPersonReplacementCharacterAssetPromptPreset(_0x3f60f6 = "", _0x48a93f = "") {
  const text = normalizeText(_0x48a93f);
  const text2 = normalizeText(_0x3f60f6);
  if (!PERSON_REPLACEMENT_CHARACTER_ASSET_PROMPT_PRESETS.some(_0x61fd63 => _0x61fd63.id === text2)) {
    return text;
  }
  return applyWorkspaceCharacterAssetPromptPreset(text2, text, {
    hasImageInput: true
  });
}
export function resolveGeneratedPersonReplacementAppearanceName(_0x1e6e39 = "", _0x54a935 = 1) {
  const _0x5a324 = PERSON_REPLACEMENT_CHARACTER_ASSET_PROMPT_PRESETS.find(_0x1468ed => _0x1468ed.id === normalizeText(_0x1e6e39));
  const _0x37aa3e = "形象 " + Math.max(1, Number(_0x54a935) || 1);
  if (_0x5a324?.template) {
    return normalizeText(_0x5a324.label) || _0x37aa3e;
  } else {
    return _0x37aa3e;
  }
}
export function normalizePersonReplacementImageGenerationState(_0x57d687 = {}, _0x3b3e1f = "") {
  const response_259538 = _0x57d687 && typeof _0x57d687 === "object" && !Array.isArray(_0x57d687) ? _0x57d687 : {};
  const _0x10d050 = normalizeText(response_259538.status).toLowerCase();
  const text = normalizeText(response_259538.requestId);
  const personReplacementGenerationTaskIdentity = normalizePersonReplacementGenerationTaskIdentity(response_259538);
  const promptEnhancementSnapshot = normalizePromptEnhancementSnapshot(response_259538.promptEnhancement);
  return {
    status: PERSON_REPLACEMENT_IMAGE_GENERATION_STATUSES.has(_0x10d050) ? _0x10d050 : "idle",
    shotId: normalizeText(response_259538.shotId) || normalizeText(_0x3b3e1f),
    error: normalizeText(response_259538.error),
    ...(text ? {
      requestId: text
    } : {}),
    ...(promptEnhancementSnapshot ? {
      promptEnhancement: promptEnhancementSnapshot
    } : {}),
    ...personReplacementGenerationTaskIdentity
  };
}
export function getRecoverablePersonReplacementImageTask(_0x4a5d6 = {}) {
  const personReplacementImageGenerationState = normalizePersonReplacementImageGenerationState(_0x4a5d6);
  const recoverablePersonReplacementGenerationTask = getRecoverablePersonReplacementGenerationTask(personReplacementImageGenerationState);
  if (recoverablePersonReplacementGenerationTask && personReplacementImageGenerationState.promptEnhancement) {
    return {
      ...recoverablePersonReplacementGenerationTask,
      promptEnhancement: personReplacementImageGenerationState.promptEnhancement
    };
  } else {
    return recoverablePersonReplacementGenerationTask;
  }
}
export function normalizePersonReplacementImageGenerationsByShotId(_0x32d21c = {}, _0x564546 = [], _0x611912 = {}) {
  const set = new Set((Array.isArray(_0x564546) ? _0x564546 : []).map(_0x1659ca => normalizeText(_0x1659ca?.id)).filter(Boolean));
  const _0x58d522 = _0x32d21c && typeof _0x32d21c === "object" && !Array.isArray(_0x32d21c) ? _0x32d21c : {};
  const _0x588558 = Object.fromEntries(Object.entries(_0x58d522).flatMap(([_0xb77bf0, _0x1c3c74]) => {
    const text = normalizeText(_0xb77bf0);
    if (!set.has(text)) {
      return [];
    }
    return [[text, normalizePersonReplacementImageGenerationState(_0x1c3c74, text)]];
  }));
  const personReplacementImageGenerationState = normalizePersonReplacementImageGenerationState(_0x611912);
  if (set.has(personReplacementImageGenerationState.shotId) && !_0x588558[personReplacementImageGenerationState.shotId]) {
    _0x588558[personReplacementImageGenerationState.shotId] = personReplacementImageGenerationState;
  }
  return _0x588558;
}
export function resolvePersonReplacementImageGenerationState(_0x5adea9 = {}, _0xd4a393 = "") {
  const text = normalizeText(_0xd4a393);
  const _0x8ce622 = _0x5adea9?.imageGenerationsByShotId?.[text];
  if (_0x8ce622 && typeof _0x8ce622 === "object") {
    return normalizePersonReplacementImageGenerationState(_0x8ce622, text);
  }
  const personReplacementImageGenerationState = normalizePersonReplacementImageGenerationState(_0x5adea9?.imageGeneration);
  if (personReplacementImageGenerationState.shotId === text) {
    return personReplacementImageGenerationState;
  } else {
    return normalizePersonReplacementImageGenerationState({}, text);
  }
}
export function updatePersonReplacementImageGenerationState(_0x3b3c03 = {}, _0x2704ff = {}) {
  const personReplacementImageGenerationState = normalizePersonReplacementImageGenerationState(_0x2704ff);
  if (!personReplacementImageGenerationState.shotId) {
    return {
      ..._0x3b3c03
    };
  }
  const _0x2a3b6c = {
    ...(_0x3b3c03?.imageGenerationsByShotId && typeof _0x3b3c03.imageGenerationsByShotId === "object" && !Array.isArray(_0x3b3c03.imageGenerationsByShotId) ? _0x3b3c03.imageGenerationsByShotId : {}),
    [personReplacementImageGenerationState.shotId]: personReplacementImageGenerationState
  };
  const personReplacementImageGenerationState2 = normalizePersonReplacementImageGenerationState(_0x3b3c03?.imageGeneration);
  const _0x38676e = isPersonReplacementGenerationTaskActive(personReplacementImageGenerationState2) && isPersonReplacementGenerationTaskActive(_0x2a3b6c[personReplacementImageGenerationState2.shotId]) ? _0x2a3b6c[personReplacementImageGenerationState2.shotId] : null;
  const _0x1a0537 = Object.values(_0x2a3b6c).find(isPersonReplacementGenerationTaskActive);
  const _0x20e6e6 = isPersonReplacementGenerationTaskActive(personReplacementImageGenerationState) ? personReplacementImageGenerationState : _0x38676e || _0x1a0537 || personReplacementImageGenerationState;
  return {
    ..._0x3b3c03,
    imageGeneration: _0x20e6e6,
    imageGenerationsByShotId: _0x2a3b6c
  };
}
function createImageGenerationUiRevision(_0x318b95 = {}, _0x1a5783 = "") {
  const text = normalizeText(_0x1a5783);
  const _0x5f027f = (Array.isArray(_0x318b95?.shots) ? _0x318b95.shots : []).find(_0x455ac0 => normalizeText(_0x455ac0?.id) === text);
  return JSON.stringify({
    shotId: text,
    replacementImageRef: normalizeText(_0x5f027f?.replacementImageRef),
    replacementImage: _0x5f027f?.replacementImage || null,
    error: normalizeText(_0x5f027f?.error),
    generation: resolvePersonReplacementImageGenerationState(_0x318b95?.workspace, text)
  });
}
function createImageGenerationTimelineRevision(_0x2090c8 = {}) {
  return JSON.stringify((Array.isArray(_0x2090c8?.shots) ? _0x2090c8.shots : []).map(_0x4e69eb => createImageGenerationUiRevision(_0x2090c8, _0x4e69eb?.id)));
}
export function resolvePersonReplacementImageGenerationUiRefreshScope(_0x5bf79c = {}, _0x58f9c5 = {}) {
  const text = normalizeText(_0x58f9c5?.workspace?.selectedShotId);
  if (createImageGenerationUiRevision(_0x5bf79c, text) !== createImageGenerationUiRevision(_0x58f9c5, text)) {
    return "selected-shot";
  }
  if (createImageGenerationTimelineRevision(_0x5bf79c) !== createImageGenerationTimelineRevision(_0x58f9c5)) {
    return "timeline";
  } else {
    return "";
  }
}
export function resolvePersonReplacementImageGenerationParams({
  modelId = "",
  provider = "",
  generationParams = {},
  sourceImageSize = {},
  shot = {}
} = {}) {
  const text = normalizeText(modelId);
  const modelProvider = resolveModelProvider(text, provider);
  const characterAssetImageGenerationParams = normalizeCharacterAssetImageGenerationParams(text, generationParams);
  const aspectRatio = characterAssetImageGenerationParams.aspectRatio;
  if (!isAdaptiveRatioLabel(aspectRatio)) {
    return {
      provider: modelProvider,
      generationParams: characterAssetImageGenerationParams,
      requestedAspectRatio: aspectRatio,
      resolvedAspectRatio: aspectRatio,
      adaptiveSource: "explicit"
    };
  }
  const positiveSize = getPositiveSize(sourceImageSize) || getPositiveSize(shot?.frame) || {
    width: 0,
    height: 0
  };
  const adaptiveSourceSize = resolveAdaptiveSourceSize({
    inputWidth: positiveSize.width,
    inputHeight: positiveSize.height
  });
  const closestRatioForProviderModel = pickClosestRatioForProviderModel({
    provider: modelProvider,
    model: text,
    width: adaptiveSourceSize.width,
    height: adaptiveSourceSize.height,
    imageSize: characterAssetImageGenerationParams.imageSize
  });
  return {
    provider: modelProvider,
    generationParams: {
      ...characterAssetImageGenerationParams,
      aspectRatio: closestRatioForProviderModel
    },
    requestedAspectRatio: aspectRatio,
    resolvedAspectRatio: closestRatioForProviderModel,
    adaptiveSource: adaptiveSourceSize.source
  };
}
