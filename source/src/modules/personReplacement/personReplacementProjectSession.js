import { formatPersonReplacementPersonLabel, getPersonReplacementCrossRoleSourceCharacterIds, isGeneratedPersonReplacementLabel, normalizePersonReplacementProject } from "./personReplacementProject.js";
import { buildPersonReplacementSourceCharacters, normalizePersonReplacementIdentityCorrectionDrafts } from "./personReplacementSourceIdentity.js";
import { getRecoverablePersonReplacementImageTask, normalizePersonReplacementAssetPromptPresetId, normalizePersonReplacementImageGenerationsByShotId, normalizePersonReplacementImageGenerationState, updatePersonReplacementImageGenerationState } from "./personReplacementImageGeneration.js";
import { getRecoverablePersonReplacementVideoTask, isPersonReplacementVideoGenerationActive, normalizePersonReplacementVideoGenerationsByShotId, normalizePersonReplacementVideoGenerationState, updatePersonReplacementVideoGenerationState } from "./personReplacementVideoGeneration.js";
import { getPersonReplacementAccessibleStep } from "./personReplacementWorkflow.js";
import { getWorkspaceProjectTaskPresentation, normalizeWorkspaceProjectSortOrder } from "../workspaceProjectHome.js";
import { localPathToUrl } from "../../utils/localMediaPath.js";
import { syncPersonReplacementPromptReferences } from "./personReplacementPromptReferenceReview.js";
import { getPersonReplacementAudioSavedName } from "./personReplacementVoiceLibrary.js";
import { normalizeWorkspaceAssetDetailSplitRatio } from "../workspaceAssetSettingsShell.js";
import { reportReplacementTaskCenter } from "./personReplacementTaskCenterProjection.js";
const PRESENTATION_MODES = new Set(["none", "render", "state"]);
const ACTIVE_CHARACTER_APPEARANCE_STATUSES = new Set(["queued", "submitting", "running"]);
const ACTIVE_RUNTIME_TASK_STATUSES = new Set(["queued", "submitting", "running"]);
const FAILED_PROJECT_TASK_STATUSES = new Set(["failed", "interrupted"]);
const ACTIVE_SOURCE_ANALYSIS_STATUSES = new Set(["uploading", "cutting", "extracting-keyframes", "detecting", "identifying", "running"]);
const INTERRUPTED_CHARACTER_APPEARANCE_ERROR = "页面刷新后生成任务已中断，请重新生成。";
const INTERRUPTED_PROJECT_TASK_ERROR = "页面刷新后任务已中断，请重试。";
const PERSON_REPLACEMENT_LAYOUT_DEFAULTS = Object.freeze({
  left: 24,
  right: 32,
  centerTop: 68
});
const PERSON_REPLACEMENT_VOICE_LAYOUT_DEFAULTS = Object.freeze({
  assetsEnd: 16,
  sourcesEnd: 38
});
const PERSON_REPLACEMENT_COMPOSITE_SIDEBAR_WIDTH_DEFAULT = 320;
export const PERSON_REPLACEMENT_COMPOSITE_SIDEBAR_WIDTH_RANGE = Object.freeze({
  min: 240,
  max: 720
});
const WORKSPACE_PROJECT_PROJECTION_FIELDS = new Set(["libraryProjects", "libraryAssets", "sourcePreviewRefs", "persistenceState"]);
function normalizeText(_0x5ccc51) {
  return String(_0x5ccc51 ?? "").trim();
}
function cloneJson(_0x19b5f2) {
  return JSON.parse(JSON.stringify(_0x19b5f2));
}
function clamp(_0xb032f3, _0x4574d3, _0x26c9b7, _0x59bf2b = _0x4574d3) {
  const _0x225a6c = Number(_0xb032f3);
  if (Number.isFinite(_0x225a6c)) {
    return Math.min(_0x26c9b7, Math.max(_0x4574d3, _0x225a6c));
  } else {
    return _0x59bf2b;
  }
}
function normalizeMediaUrl(_0x40aa1a) {
  const text = normalizeText(_0x40aa1a);
  if (!text) {
    return "";
  }
  return localPathToUrl(text) || text;
}
function normalizeLibraryAssetForProjectSession(asset = {}, _0x5bc3fe = 0) {
  const text = normalizeText(asset.assetId || asset.sourceAssetId || asset.id) || "asset-" + (_0x5bc3fe + 1);
  const _0x5d95fa = Math.max(0, Math.trunc(Number(asset.itemIndex ?? asset.sourceItemIndex) || 0));
  const _0x61eb3 = (normalizeText(asset.type || asset.mediaKind) || "image").toLowerCase();
  const text2 = normalizeText(asset.assetName) || normalizeText(asset.name) || "画布素材";
  const mediaUrl = normalizeMediaUrl(asset.thumbUrl || asset.thumbnailUrl);
  const mediaUrl2 = normalizeMediaUrl(asset.url || asset.sourceUrl || (_0x61eb3 === "audio" ? asset.audioUrl : asset.imageUrl));
  const _0x438ffa = _0x61eb3 === "audio" ? "音频" : _0x61eb3 === "video" ? "视频" : "图片";
  const _0xe10c5c = _0x61eb3 === "audio" ? getPersonReplacementAudioSavedName(asset) : normalizeText(asset.name) || text2;
  return {
    ...asset,
    id: "library-" + text + "-" + _0x5d95fa,
    sourceAssetId: text,
    sourceItemIndex: _0x5d95fa,
    kind: "library",
    mediaKind: _0x61eb3,
    name: _0xe10c5c,
    ...(_0x61eb3 === "audio" ? {
      savedName: _0xe10c5c
    } : {}),
    assetName: text2,
    role: _0x438ffa + "素材",
    occurrences: "来自画布素材",
    description: _0x61eb3 === "audio" ? "" : normalizeText(asset.description) || "来自画布素材「" + text2 + "」",
    prompt: "",
    imageUrl: _0x61eb3 === "image" ? mediaUrl2 || mediaUrl : mediaUrl,
    audioUrl: _0x61eb3 === "audio" ? mediaUrl2 : "",
    thumbnailUrl: mediaUrl,
    sourceUrl: mediaUrl2 || mediaUrl,
    isLibraryAsset: true
  };
}
function getActiveCharacterAppearanceKeys(_0xdaa808 = {}) {
  return new Set((Array.isArray(_0xdaa808.characters) ? _0xdaa808.characters : []).flatMap(_0x1a12fa => (Array.isArray(_0x1a12fa?.appearances) ? _0x1a12fa.appearances : []).filter(_0x6d58f8 => !normalizeText(_0x6d58f8?.imageUrl) && !normalizeText(_0x6d58f8?.error) && ACTIVE_CHARACTER_APPEARANCE_STATUSES.has(normalizeText(_0x6d58f8?.generationStatus).toLowerCase())).map(_0x4f4dee => normalizeText(_0x1a12fa?.id) + ":" + normalizeText(_0x4f4dee?.id)).filter(_0x41841d => !_0x41841d.startsWith(":") && !_0x41841d.endsWith(":"))));
}
export function normalizePersonReplacementLayout(_0x45053c = {}) {
  const _0xdd1e18 = _0x45053c && typeof _0x45053c === "object" ? _0x45053c : {};
  return {
    left: clamp(_0xdd1e18.left, 18, 38, PERSON_REPLACEMENT_LAYOUT_DEFAULTS.left),
    right: clamp(_0xdd1e18.right, 24, 42, PERSON_REPLACEMENT_LAYOUT_DEFAULTS.right),
    centerTop: clamp(_0xdd1e18.centerTop, 38, 82, PERSON_REPLACEMENT_LAYOUT_DEFAULTS.centerTop)
  };
}
export function normalizePersonReplacementAssetDetailSplitRatio(_0xf9352c) {
  return normalizeWorkspaceAssetDetailSplitRatio(_0xf9352c);
}
export function normalizePersonReplacementVoiceLayout(_0xc9914e = {}) {
  const _0x598bed = _0xc9914e && typeof _0xc9914e === "object" ? _0xc9914e : {};
  const _0xeffd3d = clamp(_0x598bed.assetsEnd, 16, 32, PERSON_REPLACEMENT_VOICE_LAYOUT_DEFAULTS.assetsEnd);
  return {
    assetsEnd: _0xeffd3d,
    sourcesEnd: clamp(_0x598bed.sourcesEnd, _0xeffd3d + 16, 60, Math.max(PERSON_REPLACEMENT_VOICE_LAYOUT_DEFAULTS.sourcesEnd, _0xeffd3d + 16))
  };
}
export function normalizePersonReplacementCompositeSidebarWidth(_0x37585f) {
  return clamp(_0x37585f, PERSON_REPLACEMENT_COMPOSITE_SIDEBAR_WIDTH_RANGE.min, PERSON_REPLACEMENT_COMPOSITE_SIDEBAR_WIDTH_RANGE.max, PERSON_REPLACEMENT_COMPOSITE_SIDEBAR_WIDTH_DEFAULT);
}
export function normalizePersonReplacementPersistenceState(_0x13d642 = {}) {
  const response_2d631f = _0x13d642 && typeof _0x13d642 === "object" ? _0x13d642 : {};
  const _0x17c22a = ["idle", "pending", "saving", "saved", "error"].includes(response_2d631f.status) ? response_2d631f.status : "saved";
  return {
    status: _0x17c22a,
    error: normalizeText(response_2d631f.error),
    retryAttempt: Math.max(0, Math.trunc(Number(response_2d631f.retryAttempt) || 0))
  };
}
export function isPersonReplacementSourceProcessing(_0x3d0e36 = {}) {
  const workspace = _0x3d0e36?.workspace || {};
  const _0x21b9da = normalizeText(workspace.sourceAnalysis?.status).toLowerCase();
  const _0x42c287 = normalizeText(workspace.videoPreparation?.status).toLowerCase();
  return _0x42c287 === "running" || ACTIVE_SOURCE_ANALYSIS_STATUSES.has(_0x21b9da);
}
export function getPersonReplacementProjectTaskSummary(_0x4252e3 = {}) {
  const workspace = _0x4252e3?.workspace || {};
  const _0x58853a = normalizeText(workspace.sourceAnalysis?.status).toLowerCase();
  const _0x223868 = normalizeText(workspace.videoPreparation?.status).toLowerCase();
  if (isPersonReplacementSourceProcessing(_0x4252e3)) {
    const _0x3a7314 = _0x223868 === "running";
    const _0x24d2b2 = Math.round(clamp(_0x3a7314 ? workspace.videoPreparation?.progress : workspace.sourceAnalysis?.progress, 0, 100, 0));
    return {
      activeCount: 1,
      failedCount: 0,
      label: (_0x3a7314 ? "正在准备镜头" : "视频处理中") + " · " + _0x24d2b2 + "%"
    };
  }
  const set = new Set();
  const set2 = new Set();
  if (_0x58853a === "failed" || _0x223868 === "failed") {
    set2.add("source:processing");
  }
  const _0x2ba8b0 = (_0x4d178e, _0x447559, _0x53d91e) => {
    const text = normalizeText(_0x447559);
    if (!text) {
      return;
    }
    const _0x5cd299 = normalizeText(_0x53d91e).toLowerCase();
    if (ACTIVE_RUNTIME_TASK_STATUSES.has(_0x5cd299)) {
      set.add(_0x4d178e + ":" + text);
      set2.delete(_0x4d178e + ":" + text);
    } else if (FAILED_PROJECT_TASK_STATUSES.has(_0x5cd299)) {
      set2.add(_0x4d178e + ":" + text);
    }
  };
  const _0x499040 = (_0x20f105, _0x1385de = {}) => {
    if (!_0x1385de || typeof _0x1385de !== "object" || Array.isArray(_0x1385de)) {
      return;
    }
    Object.entries(_0x1385de).forEach(([_0x58d82c, _0x1d3f05]) => {
      _0x2ba8b0(_0x20f105, _0x58d82c, _0x1d3f05?.status);
    });
  };
  _0x499040("image", workspace.imageGenerationsByShotId);
  _0x499040("video", workspace.videoGenerationsByShotId);
  const _0x3b9c5f = (_0x1188d6, _0xce60ea = {}) => {
    _0x2ba8b0(_0x1188d6, _0xce60ea?.shotId, _0xce60ea?.status);
  };
  _0x3b9c5f("image", workspace.imageGeneration);
  _0x3b9c5f("video", workspace.videoGeneration);
  (Array.isArray(workspace.generatingAppearanceKeys) ? workspace.generatingAppearanceKeys : []).map(normalizeText).filter(Boolean).forEach(_0x196012 => {
    set.add("appearance:" + _0x196012);
  });
  (Array.isArray(_0x4252e3?.characters) ? _0x4252e3.characters : []).forEach(_0x24de67 => {
    (Array.isArray(_0x24de67?.appearances) ? _0x24de67.appearances : []).forEach(_0x3413f5 => {
      const _0x9c251b = normalizeText(_0x24de67?.id) + ":" + normalizeText(_0x3413f5?.id);
      const _0x504fd1 = normalizeText(_0x3413f5?.generationStatus).toLowerCase();
      if (ACTIVE_CHARACTER_APPEARANCE_STATUSES.has(_0x504fd1)) {
        set.add("appearance:" + _0x9c251b);
        set2.delete("appearance:" + _0x9c251b);
      } else if (FAILED_PROJECT_TASK_STATUSES.has(_0x504fd1)) {
        set2.add("appearance:" + _0x9c251b);
      }
    });
  });
  (Array.isArray(_0x4252e3?.shots) ? _0x4252e3.shots : []).forEach(_0x55bfda => {
    _0x2ba8b0("video", _0x55bfda?.id, _0x55bfda?.generationStatus);
  });
  return getWorkspaceProjectTaskPresentation({
    activeCount: set.size,
    failedCount: set2.size
  });
}
export function normalizePersonReplacementWorkspaceProject(_0x2be682 = {}) {
  const _0x383ea7 = _0x2be682 && typeof _0x2be682 === "object" ? _0x2be682 : {};
  const personReplacementProject = normalizePersonReplacementProject(_0x383ea7);
  const _0x5e914c = _0x383ea7.workspace && typeof _0x383ea7.workspace === "object" ? _0x383ea7.workspace : {};
  const text = normalizeText(_0x5e914c.selectedShotId || _0x383ea7.selectedShotId);
  const _0x294cf3 = personReplacementProject.shots.some(_0x4129b8 => _0x4129b8.id === text) ? text : personReplacementProject.shots[0]?.id || "";
  const text2 = normalizeText(_0x5e914c.selectedCharacterId);
  const _0x93d779 = personReplacementProject.characters.some(_0x315f3b => _0x315f3b.id === text2) ? text2 : personReplacementProject.characters[0]?.id || "";
  const text3 = normalizeText(_0x5e914c.selectedSceneId);
  const _0x53eaae = personReplacementProject.scenes.some(_0x23945a => _0x23945a.id === text3) ? text3 : personReplacementProject.scenes[0]?.id || "";
  const text4 = normalizeText(_0x5e914c.selectedAudioAssetId);
  const _0x4eb0d7 = personReplacementProject.audioAssets.some(_0x12ae53 => _0x12ae53.id === text4) ? text4 : personReplacementProject.audioAssets[0]?.id || "";
  const text5 = normalizeText(_0x5e914c.selectedVoiceSourceId);
  const _0x276f0e = personReplacementProject.sources.some(_0xfcc91f => _0xfcc91f.id === text5) ? text5 : personReplacementProject.sources[0]?.id || "";
  const _0x569265 = Array.isArray(_0x383ea7.libraryAssets) ? _0x383ea7.libraryAssets.filter(_0x117b94 => ["image", "audio"].includes((normalizeText(_0x117b94?.type || _0x117b94?.mediaKind) || "image").toLowerCase())).map(normalizeLibraryAssetForProjectSession) : [];
  const text6 = normalizeText(_0x5e914c.selectedLibraryAssetId);
  const _0x5c2b39 = _0x569265.some(_0x3f15a8 => _0x3f15a8.id === text6) ? text6 : _0x569265[0]?.id || "";
  const _0x4c8fae = _0x383ea7.sourcePreviewRefs && typeof _0x383ea7.sourcePreviewRefs === "object" ? _0x383ea7.sourcePreviewRefs : {};
  const _0x2ebc92 = Object.fromEntries(personReplacementProject.sources.map(_0x1dc38b => [_0x1dc38b.id, normalizeText(_0x4c8fae[_0x1dc38b.id])]).filter(([, _0x16f3de]) => _0x16f3de.startsWith("blob:")));
  const activeCharacterAppearanceKeys = getActiveCharacterAppearanceKeys(personReplacementProject);
  const _0x2b1552 = Math.trunc(clamp(_0x5e914c.step ?? _0x383ea7.step, 1, 5, 1));
  const personReplacementImageGenerationState = normalizePersonReplacementImageGenerationState(_0x5e914c.imageGeneration);
  const personReplacementImageGenerationsByShotId = normalizePersonReplacementImageGenerationsByShotId(_0x5e914c.imageGenerationsByShotId, personReplacementProject.shots, personReplacementImageGenerationState);
  const _0x35e71e = Object.values(personReplacementImageGenerationsByShotId).find(response_1abaf5 => response_1abaf5.status === "running");
  const personReplacementVideoGenerationState = normalizePersonReplacementVideoGenerationState(_0x5e914c.videoGeneration);
  const personReplacementVideoGenerationsByShotId = normalizePersonReplacementVideoGenerationsByShotId(_0x5e914c.videoGenerationsByShotId, personReplacementProject.shots, personReplacementVideoGenerationState);
  const _0xb456eb = Object.values(personReplacementVideoGenerationsByShotId).find(isPersonReplacementVideoGenerationActive);
  return {
    ...personReplacementProject,
    persistenceState: normalizePersonReplacementPersistenceState(_0x383ea7.persistenceState),
    ...(Object.keys(_0x2ebc92).length ? {
      sourcePreviewRefs: _0x2ebc92
    } : {}),
    libraryProjects: Array.isArray(_0x383ea7.libraryProjects) ? _0x383ea7.libraryProjects : [],
    libraryAssets: _0x569265,
    workspace: {
      view: _0x5e914c.view === "project" ? "project" : "home",
      step: getPersonReplacementAccessibleStep(personReplacementProject, _0x2b1552),
      selectedShotId: _0x294cf3,
      selectedShotIds: Array.isArray(_0x5e914c.selectedShotIds) ? _0x5e914c.selectedShotIds.map(normalizeText).filter(_0xe1abd2 => personReplacementProject.shots.some(_0x2c8d2f => _0x2c8d2f.id === _0xe1abd2)) : [],
      shotSelectionMode: _0x5e914c.shotSelectionMode === true,
      selectedCharacterId: _0x93d779,
      selectedSceneId: _0x53eaae,
      selectedAudioAssetId: _0x4eb0d7,
      selectedLibraryAssetId: _0x5c2b39,
      selectedVoiceSourceId: _0x276f0e,
      characterAssetTab: ["character", "scene", "audio", "library"].includes(_0x5e914c.characterAssetTab) ? _0x5e914c.characterAssetTab : "character",
      replacementLayout: normalizePersonReplacementLayout(_0x5e914c.replacementLayout),
      voiceLayout: normalizePersonReplacementVoiceLayout(_0x5e914c.voiceLayout),
      assetPromptPresetId: normalizePersonReplacementAssetPromptPresetId(_0x5e914c.assetPromptPresetId),
      selectedAssetIds: Array.isArray(_0x5e914c.selectedAssetIds) ? _0x5e914c.selectedAssetIds.map(normalizeText).filter(Boolean) : [],
      assetSelectionMode: _0x5e914c.assetSelectionMode === true,
      assetAppearanceIndexes: _0x5e914c.assetAppearanceIndexes && typeof _0x5e914c.assetAppearanceIndexes === "object" ? {
        ..._0x5e914c.assetAppearanceIndexes
      } : {},
      assetSplitRatio: clamp(_0x5e914c.assetSplitRatio, 28, 72, 50),
      assetDetailSplitRatio: normalizePersonReplacementAssetDetailSplitRatio(_0x5e914c.assetDetailSplitRatio),
      compositeSidebarWidth: normalizePersonReplacementCompositeSidebarWidth(_0x5e914c.compositeSidebarWidth),
      compositePreviewMode: _0x5e914c.compositePreviewMode === "full" && Boolean(personReplacementProject.output.originalMasterRef) && Boolean(personReplacementProject.output.finalVideoRef || personReplacementProject.output.visualMasterRef) ? "full" : "shot",
      generatingAppearanceKeys: Array.isArray(_0x5e914c.generatingAppearanceKeys) ? _0x5e914c.generatingAppearanceKeys.map(normalizeText).filter(_0x5231f1 => activeCharacterAppearanceKeys.has(_0x5231f1)) : [],
      imageGeneration: personReplacementImageGenerationState.status === "running" && personReplacementImageGenerationsByShotId[personReplacementImageGenerationState.shotId]?.status === "running" ? personReplacementImageGenerationsByShotId[personReplacementImageGenerationState.shotId] : _0x35e71e || personReplacementImageGenerationState,
      imageGenerationsByShotId: personReplacementImageGenerationsByShotId,
      videoGeneration: isPersonReplacementVideoGenerationActive(personReplacementVideoGenerationState) && isPersonReplacementVideoGenerationActive(personReplacementVideoGenerationsByShotId[personReplacementVideoGenerationState.shotId]) ? personReplacementVideoGenerationsByShotId[personReplacementVideoGenerationState.shotId] : _0xb456eb || personReplacementVideoGenerationState,
      videoGenerationsByShotId: personReplacementVideoGenerationsByShotId,
      videoPreparation: _0x5e914c.videoPreparation || {
        status: "idle",
        progress: 0,
        error: ""
      },
      sourceAnalysis: _0x5e914c.sourceAnalysis || {
        status: "idle",
        progress: 0
      },
      smartClipSettingsOpen: _0x5e914c.smartClipSettingsOpen === true,
      identityAnalysis: _0x5e914c.identityAnalysis || {
        status: "idle",
        modelId: "",
        stats: {},
        error: ""
      },
      selectedIdentityIds: Array.isArray(_0x5e914c.selectedIdentityIds) ? _0x5e914c.selectedIdentityIds.map(normalizeText).filter(_0x5c2a41 => personReplacementProject.sourceCharacters.some(_0x518256 => _0x518256.id === _0x5c2a41)) : [],
      removedCustomPersonLabels: [...new Set((Array.isArray(_0x5e914c.removedCustomPersonLabels) ? _0x5e914c.removedCustomPersonLabels : []).map(normalizeText).filter(_0x11d8bc => _0x11d8bc && !isGeneratedPersonReplacementLabel(_0x11d8bc)))],
      identityCorrectionDrafts: normalizePersonReplacementIdentityCorrectionDrafts(_0x5e914c.identityCorrectionDrafts, personReplacementProject.shots, personReplacementProject.sourceCharacters),
      characterImageGeneration: _0x5e914c.characterImageGeneration || {
        status: "idle",
        characterId: "",
        appearanceId: "",
        error: ""
      },
      projectSearchQuery: normalizeText(_0x5e914c.projectSearchQuery),
      projectSortOrder: normalizeWorkspaceProjectSortOrder(_0x5e914c.projectSortOrder),
      showArchivedProjects: _0x5e914c.showArchivedProjects === true,
      openProjectMenuId: normalizeText(_0x5e914c.openProjectMenuId),
      pendingDeleteProjectId: normalizeText(_0x5e914c.pendingDeleteProjectId)
    }
  };
}
export function createPersonReplacementWorkspaceProject(_0x135b14 = {}, _0xda2c4a = {}) {
  const _0x77ee09 = _0x135b14 && typeof _0x135b14 === "object" ? _0x135b14 : {};
  const personReplacementProject = normalizePersonReplacementProject(_0x77ee09);
  const _0x2a92e4 = _0xda2c4a?.workspace && typeof _0xda2c4a.workspace === "object" ? _0xda2c4a.workspace : {};
  const _0x147d71 = _0x77ee09.workspace && typeof _0x77ee09.workspace === "object" ? _0x77ee09.workspace : {};
  const _0x4b8d16 = personReplacementProject.shots.map((_0x4eda01, _0x1eeb1e) => ({
    ..._0x4eda01,
    title: normalizeText(_0x77ee09.shots?.find?.(_0x49f0c1 => _0x49f0c1?.id === _0x4eda01.id)?.title) || "片段 " + String(_0x1eeb1e + 1).padStart(2, "0"),
    thumbnailUrl: normalizeMediaUrl(_0x4eda01.keyframeRef),
    keyframeUrl: normalizeMediaUrl(_0x4eda01.keyframeRef),
    persons: _0x4eda01.people.map((_0x59f175, _0x53d429) => ({
      ..._0x59f175,
      label: normalizeText(_0x59f175.label) || formatPersonReplacementPersonLabel(_0x53d429)
    }))
  }));
  const _0x155166 = {
    ..._0x2a92e4,
    ..._0x147d71,
    selectedShotId: _0x147d71.selectedShotId || _0x77ee09.selectedShotId || _0x2a92e4.selectedShotId || _0x4b8d16[0]?.id || ""
  };
  const isArray = Array.isArray(_0x77ee09.libraryAssets);
  const personReplacementWorkspaceProject = normalizePersonReplacementWorkspaceProject({
    ...personReplacementProject,
    shots: _0x4b8d16,
    libraryProjects: _0x77ee09.libraryProjects || [],
    libraryAssets: isArray ? _0x77ee09.libraryAssets : [],
    workspace: _0x155166
  });
  return {
    ...personReplacementWorkspaceProject,
    workspace: {
      ...personReplacementWorkspaceProject.workspace,
      selectedLibraryAssetId: isArray ? personReplacementWorkspaceProject.workspace.selectedLibraryAssetId : normalizeText(_0x155166.selectedLibraryAssetId)
    },
    selectedShotId: personReplacementWorkspaceProject.workspace.selectedShotId,
    step: personReplacementWorkspaceProject.workspace.step,
    source: {
      ...personReplacementWorkspaceProject.source,
      name: personReplacementWorkspaceProject.source.fileName,
      analysisStatus: personReplacementWorkspaceProject.source.processingStatus,
      analysisProgress: personReplacementWorkspaceProject.source.processingProgress,
      shotCount: _0x4b8d16.length,
      keyframeCount: _0x4b8d16.filter(_0xc4d724 => _0xc4d724.keyframeRef).length
    },
    shots: _0x4b8d16
  };
}
function stripWorkspaceProjectProjection(_0x595bd8 = {}) {
  if (!_0x595bd8 || typeof _0x595bd8 !== "object" || Array.isArray(_0x595bd8)) {
    return {};
  }
  return Object.fromEntries(Object.entries(_0x595bd8).filter(([_0x1721b7]) => !WORKSPACE_PROJECT_PROJECTION_FIELDS.has(_0x1721b7)));
}
export function normalizeReplacementStudioApplicationProject(_0x20b573 = {}, _0x2d3113 = {}) {
  return stripWorkspaceProjectProjection(createPersonReplacementWorkspaceProject(stripWorkspaceProjectProjection(_0x20b573), stripWorkspaceProjectProjection(_0x2d3113)));
}
function applyEditedShotMappings(_0x10150e = {}) {
  const _0x486d4a = (Array.isArray(_0x10150e.shots) ? _0x10150e.shots : []).map(_0x4f4256 => ({
    ..._0x4f4256,
    people: Array.isArray(_0x4f4256.persons) ? _0x4f4256.persons.map(_0x3f09d5 => ({
      ..._0x3f09d5
    })) : Array.isArray(_0x4f4256.people) ? _0x4f4256.people.map(_0x283523 => ({
      ..._0x283523
    })) : []
  }));
  const personReplacementCrossRoleSourceCharacterIds = getPersonReplacementCrossRoleSourceCharacterIds({
    shots: _0x486d4a
  });
  const map = new Map((Array.isArray(_0x10150e.mappings) ? _0x10150e.mappings : []).map(_0x3d4bc3 => [normalizeText(_0x3d4bc3?.sourceCharacterId), normalizeText(_0x3d4bc3?.targetCharacterId)]).filter(([_0xf71a61]) => _0xf71a61 && !personReplacementCrossRoleSourceCharacterIds.has(_0xf71a61)));
  _0x486d4a.forEach(_0xcc506a => _0xcc506a.people.forEach(_0x5f338f => {
    const text = normalizeText(_0x5f338f.sourceCharacterId);
    const text2 = normalizeText(_0x5f338f.targetCharacterId);
    if (text && text2 && _0x5f338f.projectMappingDisabled !== true && !personReplacementCrossRoleSourceCharacterIds.has(text) && !map.has(text)) {
      map.set(text, text2);
    }
  }));
  return {
    shots: _0x486d4a.map(_0x3ed65e => ({
      ..._0x3ed65e,
      people: _0x3ed65e.people.map(_0x1a4d53 => ({
        ..._0x1a4d53,
        targetCharacterId: normalizeText(_0x1a4d53.targetCharacterId) || (_0x1a4d53.projectMappingDisabled === true ? "" : map.get(normalizeText(_0x1a4d53.sourceCharacterId))) || ""
      }))
    })),
    mappings: [...map.entries()].filter(([_0x234f12, _0x45c6ce]) => _0x234f12 && _0x45c6ce).map(([_0x483bb1, _0x3608c5]) => ({
      sourceCharacterId: _0x483bb1,
      targetCharacterId: _0x3608c5
    }))
  };
}
function reconcileWorkspaceProject(_0x34f190, _0x8c519c, _0x29ba22) {
  const editedShotMappings = applyEditedShotMappings(_0x8c519c);
  return {
    ..._0x8c519c,
    audio: {
      ..._0x8c519c.audio,
      selectedSourceId: _0x29ba22 === "voice-source" ? normalizeText(_0x8c519c.workspace?.selectedVoiceSourceId) || _0x34f190.audio?.selectedSourceId : _0x8c519c.audio?.selectedSourceId,
      voiceStudioState: {
        ...(_0x8c519c.audio?.voiceStudioState || {}),
        ...(_0x34f190.audio?.voiceStudioState || {})
      }
    },
    shots: editedShotMappings.shots,
    sourceCharacters: buildPersonReplacementSourceCharacters(editedShotMappings.shots, _0x34f190.sourceCharacters),
    mappings: editedShotMappings.mappings
  };
}
function settleInterruptedCharacterAppearanceGenerations(_0x2e6e1b = {}) {
  const _0x5a5425 = _0x2e6e1b && typeof _0x2e6e1b === "object" ? _0x2e6e1b : {};
  const set = new Set(Array.isArray(_0x5a5425.workspace?.generatingAppearanceKeys) ? _0x5a5425.workspace.generatingAppearanceKeys.map(normalizeText).filter(Boolean) : []);
  let _0x5e5724 = set.size > 0;
  const _0x56424c = (Array.isArray(_0x5a5425.characters) ? _0x5a5425.characters : []).map(_0x1e61a8 => {
    let _0x1fa0a0 = false;
    const _0x35b859 = (Array.isArray(_0x1e61a8?.appearances) ? _0x1e61a8.appearances : []).map(_0x1b2787 => {
      const _0x3b7ea3 = normalizeText(_0x1e61a8?.id) + ":" + normalizeText(_0x1b2787?.id);
      const _0x28e67e = normalizeText(_0x1b2787?.generationStatus).toLowerCase();
      const _0x51f93f = Boolean(normalizeText(_0x1b2787?.imageUrl));
      const _0x23d395 = set.has(_0x3b7ea3);
      const _0x36a908 = ACTIVE_CHARACTER_APPEARANCE_STATUSES.has(_0x28e67e);
      if (!_0x23d395 && !_0x36a908) {
        return _0x1b2787;
      }
      if (_0x51f93f) {
        const _0xd06716 = _0x28e67e !== "succeeded" || Boolean(normalizeText(_0x1b2787?.error));
        _0x1fa0a0 = _0x1fa0a0 || _0xd06716;
        if (_0xd06716) {
          return {
            ..._0x1b2787,
            generationStatus: "succeeded",
            error: ""
          };
        } else {
          return _0x1b2787;
        }
      }
      if (!_0x36a908 && ["failed", "cancelled"].includes(_0x28e67e)) {
        return _0x1b2787;
      }
      _0x1fa0a0 = true;
      return {
        ..._0x1b2787,
        generationStatus: "failed",
        error: normalizeText(_0x1b2787?.error) || INTERRUPTED_CHARACTER_APPEARANCE_ERROR
      };
    });
    if (!_0x1fa0a0) {
      return _0x1e61a8;
    }
    _0x5e5724 = true;
    return {
      ..._0x1e61a8,
      appearances: _0x35b859
    };
  });
  if (!_0x5e5724) {
    return {
      project: _0x5a5425,
      changed: false
    };
  }
  return {
    project: {
      ..._0x5a5425,
      characters: _0x56424c,
      workspace: {
        ..._0x5a5425.workspace,
        generatingAppearanceKeys: []
      }
    },
    changed: true
  };
}
export function settleInterruptedReplacementStudioProjectTasks(_0x18bb64 = {}, {
  preserveRecoverableTasks = true,
  message = INTERRUPTED_PROJECT_TASK_ERROR
} = {}) {
  const _0x19c719 = settleInterruptedCharacterAppearanceGenerations(_0x18bb64);
  const project = _0x19c719.project;
  let changed = _0x19c719.changed;
  const _0x3cfc4b = {
    ...(project.workspace || {})
  };
  const set = new Set(Object.entries(_0x3cfc4b.videoGenerationsByShotId || {}).flatMap(([_0xbfb4, _0x37b91e]) => preserveRecoverableTasks && getRecoverablePersonReplacementVideoTask({
    ..._0x37b91e,
    shotId: _0xbfb4
  }) ? [normalizeText(_0xbfb4)] : []));
  const _0x15dc6f = preserveRecoverableTasks ? getRecoverablePersonReplacementVideoTask(_0x3cfc4b.videoGeneration) : null;
  if (_0x15dc6f) {
    set.add(normalizeText(_0x3cfc4b.videoGeneration?.shotId));
  }
  const _0x1aebf9 = normalizeText(_0x3cfc4b.sourceAnalysis?.status).toLowerCase();
  if (ACTIVE_SOURCE_ANALYSIS_STATUSES.has(_0x1aebf9)) {
    _0x3cfc4b.sourceAnalysis = {
      ..._0x3cfc4b.sourceAnalysis,
      status: "failed",
      error: normalizeText(_0x3cfc4b.sourceAnalysis?.error) || message
    };
    changed = true;
  }
  const _0x5120f3 = normalizeText(_0x3cfc4b.identityAnalysis?.status).toLowerCase();
  if (ACTIVE_RUNTIME_TASK_STATUSES.has(_0x5120f3)) {
    _0x3cfc4b.identityAnalysis = {
      ..._0x3cfc4b.identityAnalysis,
      status: "failed",
      error: normalizeText(_0x3cfc4b.identityAnalysis?.error) || message
    };
    changed = true;
  }
  if (normalizeText(_0x3cfc4b.videoPreparation?.status).toLowerCase() === "running") {
    _0x3cfc4b.videoPreparation = {
      ..._0x3cfc4b.videoPreparation,
      status: "failed",
      error: normalizeText(_0x3cfc4b.videoPreparation?.error) || message
    };
    changed = true;
  }
  const _0x54ec8a = (Array.isArray(project.sources) ? project.sources : []).map(_0x5a33d5 => {
    const _0x57e93b = normalizeText(_0x5a33d5?.processingStatus).toLowerCase();
    if (!ACTIVE_SOURCE_ANALYSIS_STATUSES.has(_0x57e93b)) {
      return _0x5a33d5;
    }
    changed = true;
    if (_0x57e93b === "uploading" && normalizeText(_0x5a33d5?.videoRef)) {
      return {
        ..._0x5a33d5,
        processingStatus: "ready-to-start",
        error: ""
      };
    }
    return {
      ..._0x5a33d5,
      processingStatus: "failed",
      error: normalizeText(_0x5a33d5?.error) || message
    };
  });
  const _0x23880d = (Array.isArray(project.shots) ? project.shots : []).map(_0x46ea4d => {
    let _0x2d7e7e = _0x46ea4d;
    let _0x3b7d33 = false;
    if (normalizeText(_0x46ea4d?.analysisStatus).toLowerCase() === "running") {
      _0x2d7e7e = {
        ..._0x2d7e7e,
        analysisStatus: "failed",
        reviewRequired: true
      };
      _0x3b7d33 = true;
    }
    if (normalizeText(_0x46ea4d?.materializationStatus).toLowerCase() === "running") {
      _0x2d7e7e = {
        ..._0x2d7e7e,
        materializationStatus: normalizeText(_0x46ea4d?.videoRef) && Boolean(_0x46ea4d?.materializedIsReversed) === Boolean(_0x46ea4d?.isReversed) ? "succeeded" : "failed",
        materializationProgress: normalizeText(_0x46ea4d?.videoRef) && Boolean(_0x46ea4d?.materializedIsReversed) === Boolean(_0x46ea4d?.isReversed) ? 100 : 0
      };
      _0x3b7d33 = _0x3b7d33 || !normalizeText(_0x46ea4d?.videoRef) || Boolean(_0x46ea4d?.materializedIsReversed) !== Boolean(_0x46ea4d?.isReversed);
    }
    if (ACTIVE_RUNTIME_TASK_STATUSES.has(normalizeText(_0x46ea4d?.generationStatus).toLowerCase()) && !set.has(normalizeText(_0x46ea4d?.id))) {
      _0x2d7e7e = {
        ..._0x2d7e7e,
        generationStatus: normalizeText(_0x46ea4d?.resultVideoRef) ? "succeeded" : "failed"
      };
      _0x3b7d33 = _0x3b7d33 || !normalizeText(_0x46ea4d?.resultVideoRef);
    }
    if (!_0x3b7d33 && _0x2d7e7e === _0x46ea4d) {
      return _0x46ea4d;
    }
    changed = true;
    return {
      ..._0x2d7e7e,
      ...(_0x3b7d33 ? {
        error: normalizeText(_0x46ea4d?.error) || message
      } : {})
    };
  });
  const _0x2fe29d = (_0x5c64ab, _0x3245a9, {
    getRecoverableTask = null
  } = {}) => {
    const _0x15c094 = normalizeText(_0x5c64ab?.status).toLowerCase();
    if (!ACTIVE_RUNTIME_TASK_STATUSES.has(_0x15c094)) {
      return _0x5c64ab;
    }
    if (typeof getRecoverableTask === "function" && getRecoverableTask(_0x5c64ab)) {
      return _0x5c64ab;
    }
    const text = normalizeText(_0x5c64ab?.shotId);
    const _0xe2c63b = _0x23880d.find(_0x12d5d0 => normalizeText(_0x12d5d0?.id) === text);
    const _0x12c0db = Boolean(normalizeText(_0xe2c63b?.[_0x3245a9]));
    changed = true;
    return {
      ..._0x5c64ab,
      status: _0x12c0db ? "succeeded" : "failed",
      error: _0x12c0db ? "" : normalizeText(_0x5c64ab?.error) || message
    };
  };
  _0x3cfc4b.imageGeneration = _0x2fe29d(_0x3cfc4b.imageGeneration, "replacementImageRef", {
    getRecoverableTask: preserveRecoverableTasks ? getRecoverablePersonReplacementImageTask : null
  });
  Object.entries(_0x3cfc4b.imageGenerationsByShotId || {}).forEach(([_0x1117ad, _0x125a94]) => {
    const _0x465028 = _0x2fe29d({
      ..._0x125a94,
      shotId: _0x1117ad
    }, "replacementImageRef", {
      getRecoverableTask: preserveRecoverableTasks ? getRecoverablePersonReplacementImageTask : null
    });
    Object.assign(_0x3cfc4b, updatePersonReplacementImageGenerationState(_0x3cfc4b, _0x465028));
  });
  _0x3cfc4b.videoGeneration = _0x2fe29d(_0x3cfc4b.videoGeneration, "resultVideoRef", {
    getRecoverableTask: preserveRecoverableTasks ? getRecoverablePersonReplacementVideoTask : null
  });
  Object.entries(_0x3cfc4b.videoGenerationsByShotId || {}).forEach(([_0x13c7ef, _0x43b8e0]) => {
    const _0x39865a = _0x2fe29d({
      ..._0x43b8e0,
      shotId: _0x13c7ef
    }, "resultVideoRef", {
      getRecoverableTask: preserveRecoverableTasks ? getRecoverablePersonReplacementVideoTask : null
    });
    Object.assign(_0x3cfc4b, updatePersonReplacementVideoGenerationState(_0x3cfc4b, _0x39865a));
  });
  if (!changed) {
    return {
      project: project,
      changed: false
    };
  }
  return {
    project: {
      ...project,
      sources: _0x54ec8a,
      shots: _0x23880d,
      workspace: _0x3cfc4b
    },
    changed: true
  };
}
export function createReplacementStudioProjectSession({
  initialProject = {},
  now = () => new Date().toISOString()
} = {}) {
  let replacementStudioApplicationProject = normalizeReplacementStudioApplicationProject(initialProject, {});
  let _0x4a6623 = false;
  let _0x597494 = {
    rememberProject: null,
    presentProject: null,
    schedulePersistence: null
  };
  const set = new Set();
  const _0x17376c = () => {
    if (_0x4a6623) {
      throw new Error("Replacement Studio Project Session has been destroyed");
    }
  };
  const _0x1d76a7 = () => cloneJson(replacementStudioApplicationProject);
  const _0x520024 = ({
    previousProject: _0x3f0aa7,
    reason: _0x15ab5c,
    source: _0x5e2d08,
    presentation: _0x5529eb,
    persist: _0x48c84f
  }) => {
    const _0x28f1ec = _0x1d76a7();
    reportReplacementTaskCenter(_0x28f1ec);
    let _0x1a322c;
    const _0x5737ff = Object.freeze({
      project: _0x28f1ec,
      get previousProject() {
        return _0x1a322c ??= cloneJson(_0x3f0aa7);
      },
      reason: _0x15ab5c,
      source: _0x5e2d08,
      presentation: _0x5529eb,
      persist: _0x48c84f
    });
    set.forEach(_0x50724e => _0x50724e(_0x5737ff));
    if (_0x48c84f) {
      _0x597494.rememberProject?.(_0x28f1ec);
    }
    if (_0x5529eb !== "none") {
      _0x597494.presentProject?.({
        project: _0x28f1ec,
        presentation: _0x5529eb,
        reason: _0x15ab5c,
        source: _0x5e2d08
      });
    }
    if (_0x48c84f) {
      _0x597494.schedulePersistence?.();
    }
  };
  const _0xc2c4b6 = (_0x713dcf, {
    persist = true,
    presentation = "render",
    reason = "application-change",
    source = "application",
    touchUpdatedAt = true
  } = {}) => {
    _0x17376c();
    if (!PRESENTATION_MODES.has(presentation)) {
      throw new TypeError("Unsupported Replacement Studio presentation mode: " + presentation);
    }
    const _0x2bb9f5 = replacementStudioApplicationProject;
    const _0x422427 = _0x713dcf && typeof _0x713dcf === "object" ? _0x713dcf : {};
    replacementStudioApplicationProject = normalizeReplacementStudioApplicationProject({
      ..._0x422427,
      ...(touchUpdatedAt ? {
        updatedAt: now()
      } : {})
    }, _0x2bb9f5);
    replacementStudioApplicationProject = syncPersonReplacementPromptReferences(_0x2bb9f5, replacementStudioApplicationProject);
    _0x520024({
      previousProject: _0x2bb9f5,
      reason: normalizeText(reason),
      source: normalizeText(source) || "application",
      presentation: presentation,
      persist: persist === true
    });
    return _0x1d76a7();
  };
  return Object.freeze({
    connect(_0x344b0f = {}) {
      _0x17376c();
      _0x597494 = {
        rememberProject: typeof _0x344b0f.rememberProject === "function" ? _0x344b0f.rememberProject : null,
        presentProject: typeof _0x344b0f.presentProject === "function" ? _0x344b0f.presentProject : null,
        schedulePersistence: typeof _0x344b0f.schedulePersistence === "function" ? _0x344b0f.schedulePersistence : null
      };
    },
    getProject: _0x1d76a7,
    replace: _0xc2c4b6,
    commitWorkspaceProject(_0x2e4576, {
      reason = ""
    } = {}) {
      _0x17376c();
      return _0xc2c4b6(reconcileWorkspaceProject(replacementStudioApplicationProject, _0x2e4576 && typeof _0x2e4576 === "object" ? _0x2e4576 : {}, normalizeText(reason)), {
        persist: true,
        presentation: "none",
        reason: reason,
        source: "workspace"
      });
    },
    subscribe(_0x40ec99) {
      _0x17376c();
      if (typeof _0x40ec99 !== "function") {
        return () => {};
      }
      set.add(_0x40ec99);
      return () => set.delete(_0x40ec99);
    },
    destroy() {
      if (_0x4a6623) {
        return;
      }
      _0x4a6623 = true;
      set.clear();
      _0x597494 = {
        rememberProject: null,
        presentProject: null,
        schedulePersistence: null
      };
    }
  });
}
