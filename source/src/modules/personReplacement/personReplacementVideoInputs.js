import { resolveModelProvider } from "../../manifests/index.js";
import { resolveCanvasVideoPosterUrl } from "../../services/canvasMediaLocalService.js";
import { buildRunningHubVideoFixedSlotPayloadPatch } from "../../components/video-node/runningHubVideoSubmitPayload.js";
import { getFixedInputSlotConfigFromManifest } from "../fixedInputAssetRefs.js";
import { PERSON_REPLACEMENT_DEFAULT_VIDEO_MODEL_ID, getPersonReplacementVideoResults, resolvePersonReplacementVideoResultRef, resolvePersonReplacementVideoSourceRef, resolvePersonReplacementVideoImageInput, resolvePersonReplacementVideoModelId } from "./personReplacementProject.js";
import { normalizePersonReplacementWorkspaceProject } from "./personReplacementProjectSession.js";
import { updatePersonReplacementVideoGenerationState } from "./personReplacementVideoGeneration.js";
function normalizeText(_0x19e5c1) {
  return String(_0x19e5c1 ?? "").trim();
}
function getStoredVideoInputsBySlot(_0x25ab10 = {}) {
  const replacementVideoInputsBySlot = _0x25ab10?.replacementVideoInputsBySlot;
  if (replacementVideoInputsBySlot && typeof replacementVideoInputsBySlot === "object" && !Array.isArray(replacementVideoInputsBySlot)) {
    return replacementVideoInputsBySlot;
  } else {
    return {};
  }
}
function resolveStoredInputUrl(_0x3e2f99) {
  if (typeof _0x3e2f99 === "string") {
    return normalizeText(_0x3e2f99);
  }
  return normalizeText(_0x3e2f99?.url || _0x3e2f99?.localUrl || _0x3e2f99?.imageUrl || _0x3e2f99?.videoUrl || _0x3e2f99?.localPath);
}
function resolveProjectSourceVideoRef(_0x9a10ef = {}, _0x554ed5 = {}) {
  const text = normalizeText(_0x554ed5?.sourceId);
  const _0x25068a = (Array.isArray(_0x9a10ef?.sources) ? _0x9a10ef.sources : []).find(_0x1649fa => normalizeText(_0x1649fa?.id) === text);
  return normalizeText(_0x554ed5?.sourceVideoRef || _0x25068a?.videoRef);
}
export function appendPersonReplacementVideoResults(_0x1ad3c4 = {}, _0xb45643 = []) {
  const personReplacementVideoResults = getPersonReplacementVideoResults(_0x1ad3c4);
  const _0x37d7dd = [...personReplacementVideoResults];
  let _0x63d4c4 = -1;
  _0xb45643.forEach(_0x2ea32d => {
    const personReplacementVideoResultRef = resolvePersonReplacementVideoResultRef(_0x2ea32d);
    if (!personReplacementVideoResultRef) {
      return;
    }
    const index = _0x37d7dd.findIndex(_0x4215a3 => resolvePersonReplacementVideoResultRef(_0x4215a3) === personReplacementVideoResultRef);
    if (index >= 0) {
      if (_0x63d4c4 < 0) {
        _0x63d4c4 = index;
      }
      return;
    }
    if (_0x63d4c4 < 0) {
      _0x63d4c4 = _0x37d7dd.length;
    }
    _0x37d7dd.push({
      ..._0x2ea32d
    });
  });
  return {
    results: _0x37d7dd,
    activeIndex: _0x63d4c4 >= 0 ? _0x63d4c4 : Math.max(0, _0x37d7dd.length - 1)
  };
}
export function applyPersonReplacementVideoCrop(_0x37a26 = {}, {
  shotId = "",
  cutLocalPath = "",
  videoUrl = "",
  fps = 0
} = {}) {
  const personReplacementWorkspaceProject = normalizePersonReplacementWorkspaceProject(_0x37a26);
  const text = normalizeText(shotId || personReplacementWorkspaceProject.workspace.selectedShotId);
  const text2 = normalizeText(cutLocalPath || videoUrl);
  if (!text || !text2) {
    return personReplacementWorkspaceProject;
  }
  const _0x7fa41b = personReplacementWorkspaceProject.shots.find(_0x51ae19 => _0x51ae19.id === text);
  if (!_0x7fa41b) {
    return personReplacementWorkspaceProject;
  }
  const _0x29c100 = Number(fps) > 0 ? Number(fps) : _0x7fa41b.outputFps;
  const _0x3dabc1 = {
    ...personReplacementWorkspaceProject,
    shots: personReplacementWorkspaceProject.shots.map(_0x4caab5 => _0x4caab5.id === text ? {
      ..._0x4caab5,
      ...(_0x4caab5.videoIterationReferenceRef ? {
        videoIterationInputRef: text2
      } : {
        videoRef: text2,
        videoRefIsCropped: true
      }),
      outputFps: _0x29c100,
      materializationStatus: "succeeded",
      materializationProgress: 100,
      error: ""
    } : _0x4caab5),
    workspace: updatePersonReplacementVideoGenerationState(personReplacementWorkspaceProject.workspace, {
      status: "idle",
      shotId: text,
      error: ""
    })
  };
  return normalizePersonReplacementWorkspaceProject(_0x3dabc1);
}
export function resolvePersonReplacementVideoSlotState(_0x2a9c4b = {}, _0x36f93b = {}) {
  const personReplacementVideoModelId = resolvePersonReplacementVideoModelId(_0x2a9c4b?.settings?.replacementModelId || PERSON_REPLACEMENT_DEFAULT_VIDEO_MODEL_ID);
  const modelProvider = resolveModelProvider(personReplacementVideoModelId, "", {
    allowProviderHint: false,
    allowPrefixInference: false
  });
  const fixedInputSlotConfigFromManifest = getFixedInputSlotConfigFromManifest({
    model: personReplacementVideoModelId,
    provider: modelProvider,
    generationParams: _0x2a9c4b?.settings?.replacementVideoGenerationParams || {}
  }, {
    includeHiddenSlots: true
  });
  const _0x265fc3 = {};
  const _0x11f99e = ["refImage"].filter(_0x2d3e66 => fixedInputSlotConfigFromManifest?.visibleSlots?.includes(_0x2d3e66));
  const storedVideoInputsBySlot = getStoredVideoInputsBySlot(_0x36f93b);
  (fixedInputSlotConfigFromManifest?.visibleSlots || []).forEach(_0x51e439 => {
    const _0x3354a8 = storedVideoInputsBySlot[_0x51e439];
    const text = normalizeText(_0x3354a8?.modelId);
    const storedInputUrl = resolveStoredInputUrl(_0x3354a8);
    const text2 = normalizeText(fixedInputSlotConfigFromManifest?.slotKindById?.[_0x51e439] || _0x3354a8?.kind);
    if (!storedInputUrl || text && text !== personReplacementVideoModelId) {
      return;
    }
    _0x265fc3[_0x51e439] = {
      ...(_0x3354a8 && typeof _0x3354a8 === "object" ? _0x3354a8 : {}),
      kind: text2,
      url: storedInputUrl
    };
  });
  const personReplacementVideoSourceRef = resolvePersonReplacementVideoSourceRef(_0x36f93b);
  const projectSourceVideoRef = personReplacementVideoSourceRef || resolveProjectSourceVideoRef(_0x2a9c4b, _0x36f93b);
  if (projectSourceVideoRef && fixedInputSlotConfigFromManifest?.slotKindById?.sourceVideo === "video" && (!_0x265fc3.sourceVideo || _0x36f93b?.videoIterationReferenceRef)) {
    _0x265fc3.sourceVideo = {
      kind: "video",
      url: projectSourceVideoRef,
      thumbUrl: _0x36f93b?.videoIterationReferenceRef ? resolveCanvasVideoPosterUrl(getPersonReplacementVideoResults(_0x36f93b).find(_0x56cd29 => resolvePersonReplacementVideoResultRef(_0x56cd29) === personReplacementVideoSourceRef)) : normalizeText(_0x36f93b?.keyframeRef),
      pending: !personReplacementVideoSourceRef
    };
    _0x11f99e.push("sourceVideo");
  }
  const personReplacementVideoImageInput = resolvePersonReplacementVideoImageInput(_0x2a9c4b, _0x36f93b);
  if (personReplacementVideoImageInput.status === "ready" && fixedInputSlotConfigFromManifest?.slotKindById?.refImage === "image") {
    _0x265fc3.refImage = {
      kind: "image",
      url: personReplacementVideoImageInput.imageRef
    };
  }
  const _0x443198 = Object.fromEntries(Object.entries(_0x265fc3).filter(([_0x4bd1fb, _0x4e3c21]) => fixedInputSlotConfigFromManifest?.visibleSlots?.includes(_0x4bd1fb) && normalizeText(_0x4e3c21?.url) && _0x4e3c21?.pending !== true).map(([_0x3f0dfa, _0x3ac761]) => [_0x3f0dfa, {
    ..._0x3ac761,
    url: normalizeText(_0x3ac761.url)
  }]));
  const _0x44d320 = {
    imageCount: 0,
    videoCount: 0,
    audioCount: 0
  };
  Object.entries(_0x265fc3).forEach(([_0x139d5d, _0x223ebb]) => {
    const text = normalizeText(fixedInputSlotConfigFromManifest?.slotKindById?.[_0x139d5d] || _0x223ebb?.kind);
    const _0x2702ca = text + "Count";
    if (Object.hasOwn(_0x44d320, _0x2702ca)) {
      _0x44d320[_0x2702ca] += 1;
    }
  });
  return {
    modelId: personReplacementVideoModelId,
    provider: modelProvider,
    fixedInputConfig: fixedInputSlotConfigFromManifest,
    imageInput: personReplacementVideoImageInput,
    inputsBySlot: _0x265fc3,
    readOnlySlots: _0x11f99e,
    slotEntries: _0x443198,
    referenceCounts: _0x44d320
  };
}
export function buildPersonReplacementVideoSlotPayloadPatch({
  project = {},
  shot = {},
  generationParams = {}
} = {}) {
  const personReplacementVideoSlotState = resolvePersonReplacementVideoSlotState(project, shot);
  const runningHubVideoFixedSlotPayloadPatch = buildRunningHubVideoFixedSlotPayloadPatch({
    model: personReplacementVideoSlotState.modelId,
    nodeData: {
      model: personReplacementVideoSlotState.modelId,
      provider: personReplacementVideoSlotState.provider,
      generationParams: generationParams
    },
    slotEntries: personReplacementVideoSlotState.slotEntries
  });
  return {
    slotState: personReplacementVideoSlotState,
    payloadPatch: runningHubVideoFixedSlotPayloadPatch
  };
}
