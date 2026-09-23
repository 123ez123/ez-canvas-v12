import { buildPersonReplacementVideoRequest } from "./personReplacementVideoRequest.js";
import { getPersonReplacementDetectionFeedback, recordPersonReplacementDetectionFailure } from "./personReplacementDetectionFeedback.js";
import { createPersonReplacementCompletionNavigation } from "./personReplacementCompletionNavigation.js";
import { PERSON_REPLACEMENT_DEFAULT_IMAGE_MODEL_ID, PERSON_REPLACEMENT_DEFAULT_VIDEO_MODEL_ID, PERSON_REPLACEMENT_VIDEO_INPUT_MODE_FIRST_FRAME, createPersonReplacementProject, confirmPersonReplacementSourceCharacter, formatPersonReplacementPersonLabel, getPersonReplacementVideoResults, getPersonReplacementCharacterBaseImageRef, mergePersonReplacementSourceCharacters, normalizePersonReplacementOrientation, normalizePersonReplacementScope, splitPersonReplacementSourceCharacter } from "./personReplacementProject.js";
import { resolvePersonReplacementVideoSlotState } from "./personReplacementVideoInputs.js";
import { applyPersonReplacementCharacterAssetPromptPreset, createPersonReplacementImageGenerationMappingRevision, createPersonReplacementImagePromptRequestResolver, resolveGeneratedPersonReplacementAppearanceName } from "./personReplacementImageGeneration.js";
import { createPersonReplacementImageTaskRuntime } from "./personReplacementImageTaskRuntime.js";
import { getFirstSuccessfulImageRef } from "./personReplacementCharacterAppearanceLocalization.js";
import { updatePersonReplacementVideoGenerationState } from "./personReplacementVideoGeneration.js";
import { runPersonReplacementSmartClip } from "./personReplacementSmartClipService.js";
import { createReplacementStudioWorkspace } from "./personReplacementWorkspace.js";
import { PERSON_REPLACEMENT_WORKSPACE_INTENTS, createPersonReplacementWorkspaceIntentPort } from "./personReplacementWorkspaceIntentPort.js";
import { createReplacementStudioProjectSession, normalizeReplacementStudioApplicationProject, settleInterruptedReplacementStudioProjectTasks } from "./personReplacementProjectSession.js";
import { PERSON_REPLACEMENT_STEP_GATE_REASONS } from "./personReplacementWorkflow.js";
import { createPersonReplacementOutputCoordinator } from "./personReplacementOutputCoordinator.js";
import { createPersonReplacementVoiceSeparationRuntime } from "./personReplacementVoiceSeparation.js";
import { PERSON_REPLACEMENT_OUTPUT_TRANSITIONS, transitionPersonReplacementOutput } from "./personReplacementOutputLineage.js";
import { PERSON_REPLACEMENT_CUT_EPSILON_SEC, buildPersonReplacementDetectedShotCutRanges, normalizePersonReplacementShotCutRanges } from "./personReplacementShotCutModel.js";
import { materializePersonReplacementShotPlayback } from "./personReplacementShotReverse.js";
import { hydratePersonReplacementSourcePlaybackRefs } from "./personReplacementSourcePlayback.js";
import { createPersonReplacementShotCutMutationCoordinator, createPersonReplacementShotReverseOperation } from "./personReplacementShotCutMutationCoordinator.js";
import { createPersonReplacementVideoPreparationRunner } from "./personReplacementVideoPreparation.js";
import { createPersonReplacementVideoTaskRuntime } from "./personReplacementVideoTaskRuntime.js";
import { uploadPersonReplacementVideoResult } from "./personReplacementVideoResultUpload.js";
import { resolvePersonReplacementCharacterImageBatchConcurrency } from "./personReplacementBatchConcurrency.js";
import { buildPersonReplacementSourceCharacters, normalizePersonReplacementBoundingBox, orderAndRelabelPersonReplacementPeople } from "./personReplacementSourceIdentity.js";
import { REPLACEMENT_STUDIO_NAME } from "./replacementStudioTerminology.js";
import { normalizePersonReplacementProjectLibrary, removePersonReplacementProject, upsertPersonReplacementProject } from "./personReplacementProjectLibrary.js";
import { createPersonReplacementProjectLibraryWorkspaceController } from "./personReplacementProjectLibraryWorkspaceController.js";
import { detectPersonReplacementPeople, identifyPersonReplacementPeople } from "../../../api/personReplacementModelPackApi.js";
import { fetchVideoFirstFrameThumbFromServer } from "../../../api/videoThumbApi.js";
import { fetchVideoMetaFromServer } from "../../../api/videoMetaApi.js";
import { enqueueElectronMediaTask } from "../../../api/localMediaTaskApi.js";
import { initAudioVoicePanel } from "../audioVoicePanel.js";
import { localPathToUrl, normalizeLocalPath, pickResultLocalPath } from "../../utils/localMediaPath.js";
import { createTrackedMediaObjectUrl, revokeTrackedMediaObjectUrl } from "../../services/mediaObjectUrlRegistry.js";
import { buildCharacterAssetImageGenerationPayload } from "../characterAssets/characterAssetImageGeneration.js";
import { getModelManifest } from "../../manifests/index.js";
import { createWorkspacePersistenceCoordinator } from "../workspacePersistenceCoordinator.js";
import { buildPersonReplacementWorkspaceSnapshot } from "./personReplacementWorkspaceSnapshot.js";
import { saveMediaDownload, saveMediaFilesDownload } from "../../services/downloadSaveService.js";
import { checkLocalMediaExists } from "../../services/projectService.js";
import { playCompletionSound } from "../../services/completionSoundService.js";
import { prepareImportedVideoAsset } from "../../services/importedVideoAssetService.js";
import { showGenerationCompleteNotification } from "../../services/completionNotificationService.js";
import { createPersonReplacementAppearanceAssetLibraryOperation, readPersonReplacementLibraryAssets } from "./personReplacementAssetPackage.js";
import { buildPersonReplacementLibraryVoiceReference, getPersonReplacementAudioSavedName, getPersonReplacementLibraryAudioRef } from "./personReplacementVoiceLibrary.js";
function normalizeText(_0xdec188) {
  return String(_0xdec188 ?? "").trim();
}
function resolveSmartClipFailureMessage(_0x1442a6) {
  const error = _0x1442a6?.stages?.keyframes?.error || _0x1442a6?.error;
  if (normalizeText(error?.code) === "no_results") {
    return "视频无法读取有效时长或提取关键帧";
  }
  return normalizeText(error?.message || error) || "视频未检测到可用片段";
}
function cloneJson(_0x48fb08) {
  if (_0x48fb08 && typeof _0x48fb08 === "object") {
    return JSON.parse(JSON.stringify(_0x48fb08));
  } else {
    return _0x48fb08;
  }
}
function nowIso() {
  return new Date().toISOString();
}
function createId(_0x572f60) {
  const _0xa9b17e = globalThis.crypto?.randomUUID?.();
  return _0x572f60 + "-" + (_0xa9b17e || Date.now() + "-" + Math.round(Math.random() * 100000));
}
function resolveMediaRef(_0x39392e) {
  if (typeof _0x39392e === "string") {
    return normalizeText(_0x39392e);
  }
  return normalizeText(pickResultLocalPath(_0x39392e) || _0x39392e?.displayUrl || _0x39392e?.videoUrl || _0x39392e?.imageUrl || _0x39392e?.url || _0x39392e?.originalUrl || _0x39392e?.path);
}
function resolveMediaUrl(_0x5f1108) {
  const mediaRef = resolveMediaRef(_0x5f1108);
  if (mediaRef) {
    return localPathToUrl(mediaRef) || mediaRef;
  } else {
    return "";
  }
}
function resolveDurationSec(_0x147231) {
  const _0x4385e9 = Number(_0x147231?.durationSec ?? _0x147231?.videoDuration ?? _0x147231?.duration ?? _0x147231?.metadata?.duration);
  if (Number.isFinite(_0x4385e9) && _0x4385e9 > 0) {
    return _0x4385e9;
  } else {
    return 0;
  }
}
function resolveVideoThumbnailRef(_0x50383f) {
  return normalizeText(_0x50383f?.posterLocalPath || _0x50383f?.thumbLocalPath || _0x50383f?.posterUrl || _0x50383f?.thumbUrl);
}
function resolveVideoPlaybackRef(_0x2a0189) {
  return normalizeText(normalizeLocalPath(_0x2a0189?.displayLocalPath || _0x2a0189?.displayUrl) || _0x2a0189?.displayUrl);
}
function createProjectTitle(_0x2e5f12) {
  return normalizeText(_0x2e5f12).replace(/^.*[\\/]/u, "").replace(/\.[^.]+$/u, "") || "未命名人物替换项目";
}
function createUploadedAssetName(_0x4f63d0, _0x5ca57f) {
  return normalizeText(_0x4f63d0).replace(/^.*[\\/]/u, "").replace(/\.[^.]+$/u, "") || _0x5ca57f;
}
const createApplicationProject = normalizeReplacementStudioApplicationProject;
function createInitialProject() {
  const _0x509b6b = nowIso();
  return createApplicationProject(createPersonReplacementProject({
    id: createId("person-replacement"),
    title: "未命名人物替换项目",
    status: "draft",
    settings: {
      characterImageModelId: PERSON_REPLACEMENT_DEFAULT_IMAGE_MODEL_ID,
      characterImageProvider: "apimart",
      replacementImageModelId: PERSON_REPLACEMENT_DEFAULT_IMAGE_MODEL_ID,
      replacementImageProvider: "apimart",
      replacementModelId: PERSON_REPLACEMENT_DEFAULT_VIDEO_MODEL_ID,
      replacementVideoInputMode: PERSON_REPLACEMENT_VIDEO_INPUT_MODE_FIRST_FRAME,
      automationMode: "review"
    },
    sources: [],
    characters: [],
    shots: [],
    workspace: {
      view: "home",
      step: 1
    },
    createdAt: _0x509b6b,
    updatedAt: _0x509b6b
  }));
}
function isPersistable(response_1e2812) {
  return Boolean(response_1e2812?.characters?.length || response_1e2812?.shots?.length || response_1e2812?.status && response_1e2812.status !== "draft");
}
export function createReplacementStudioApplication({
  documentObject = globalThis.document,
  windowObject = globalThis.window,
  mountTarget = "#v2-wrap",
  uploadFile: _0x1ada41,
  prepareUploadedVideoAsset = prepareImportedVideoAsset,
  checkMediaExists = checkLocalMediaExists,
  generateCharacterImage: _0x311137,
  generateReplacementImage = _0x311137,
  promptEnhancement = {},
  resumeReplacementImage: _0x5413ce,
  createLocationGuide: _0x45792a,
  generateReplacementVideo: _0x3403ce,
  resolveInstallId: _0x4c3401,
  loadWorkspace: _0x2ede86,
  saveWorkspace: _0x526e0b,
  runSmartClip = runPersonReplacementSmartClip,
  fetchFirstFrame = fetchVideoFirstFrameThumbFromServer,
  fetchVideoMeta = fetchVideoMetaFromServer,
  detectPeople = detectPersonReplacementPeople,
  identifyPeople = identifyPersonReplacementPeople,
  createWorkspace = createReplacementStudioWorkspace,
  createVoicePanel = initAudioVoicePanel,
  enqueueMediaTask = enqueueElectronMediaTask,
  playCompletion = playCompletionSound,
  showCompletionNotification = showGenerationCompleteNotification,
  saveMedia = saveMediaDownload,
  saveMediaFiles = saveMediaFilesDownload,
  saveAssetPackageItem = null,
  persistOutputFromUrl = null,
  createOutputCanvas = null,
  listLibraryAssets = () => [],
  subscribeLibraryAssets = null,
  projectPackages = null,
  onRequestClose = () => {},
  showToast = windowObject?.showToast?.bind?.(windowObject) || (() => {})
} = {}) {
  let initialProject = createInitialProject();
  const replacementStudioProjectSession = createReplacementStudioProjectSession({
    initialProject: initialProject,
    now: nowIso
  });
  const _0xdd6eff = replacementStudioProjectSession.subscribe(_0x2747f5 => {
    initialProject = _0x2747f5.project;
    if (_0x2747f5.source === "workspace" && _0x2747f5.reason === "step-change" && _0x2747f5.previousProject?.workspace?.step !== 3 && _0x2747f5.project.workspace?.step === 3) {
      _0x174c74();
    }
  });
  let personReplacementProjectLibrary = normalizePersonReplacementProjectLibrary();
  let _0x570baa = "home";
  let _0x21af85 = null;
  let _0x1c7532 = false;
  let _0x1d9865 = false;
  let _0x1ded1a = {
    status: typeof _0x526e0b === "function" ? "saved" : "idle",
    error: "",
    retryAttempt: 0
  };
  let _0x534757 = null;
  let _0x524bb8 = null;
  let _0x38250f = null;
  let _0x742181 = null;
  let _0x1bfe3f = () => {};
  const set = new Set();
  const set2 = new Set();
  const personReplacementShotCutMutationCoordinator = createPersonReplacementShotCutMutationCoordinator();
  const map = new Map();
  const _0x3dfb54 = (_0x165bad = {}) => {
    Promise.allSettled([Promise.resolve().then(() => playCompletion?.("generation-success")), Promise.resolve().then(() => showCompletionNotification?.(_0x165bad))]).then(_0x7e59d => {
      _0x7e59d.forEach(response_190531 => {
        if (response_190531.status !== "rejected") {
          return;
        }
        console.warn("[replacementStudio] completion feedback failed", response_190531.reason);
      });
    });
  };
  const _0x5bca43 = ({
    kind = "image",
    mediaRef = "",
    projectId = initialProject.id
  } = {}) => {
    const _0x321849 = kind === "video";
    const _0x43ac05 = kind === "asset";
    _0x3dfb54({
      navigation: {
        source: "replacement-studio",
        projectId: projectId,
        step: _0x321849 ? 3 : _0x43ac05 ? 1 : 2
      },
      body: _0x321849 ? "人物替换视频生成完成。" : _0x43ac05 ? "人物形象生成完成。" : "人物替换首帧生成完成。",
      mediaKind: _0x321849 ? "video" : "image",
      node: {
        name: _0x321849 ? "人物替换视频" : _0x43ac05 ? "人物形象" : "人物替换首帧",
        ...(_0x321849 ? {
          videoUrl: mediaRef
        } : {
          imageUrl: mediaRef
        })
      }
    });
  };
  const _0x20ca05 = ({
    kind = "image",
    projectId = initialProject.id,
    totalCount = 0,
    successCount = 0
  } = {}) => {
    const _0x48f008 = Math.max(0, Math.trunc(Number(totalCount) || 0));
    if (!_0x48f008) {
      return false;
    }
    const _0x1cfe75 = Math.max(0, Math.min(_0x48f008, Math.trunc(Number(successCount) || 0)));
    const _0x55fd64 = _0x48f008 - _0x1cfe75;
    const _0x764086 = kind === "asset" ? "人物形象" : kind === "video" ? "替换视频" : "替换首帧";
    _0x3dfb54({
      body: _0x55fd64 > 0 ? "批量" + _0x764086 + "生成已结束：成功 " + _0x1cfe75 + " 个，失败 " + _0x55fd64 + " 个。" : _0x48f008 + " 个" + _0x764086 + "已全部生成完成。",
      navigation: {
        source: "replacement-studio",
        projectId: projectId,
        step: kind === "video" ? 3 : kind === "asset" ? 1 : 2
      }
    });
    return true;
  };
  async function _0x331565(_0x3d6523) {
    const text = normalizeText(windowObject?.__aicInstallId || globalThis.__aicInstallId);
    if (getModelManifest(_0x3d6523)?.vip !== true) {
      return text;
    }
    try {
      const _0x52d016 = typeof _0x4c3401 === "function" ? await _0x4c3401() : typeof windowObject?.ensureSubscriptionInstallId === "function" ? await windowObject.ensureSubscriptionInstallId() : "";
      return normalizeText(_0x52d016) || text;
    } catch {
      return text;
    }
  }
  const _0x2318fb = () => Boolean(_0x534757 || set.size || set2.size);
  const _0x33c589 = (_0x3d5697 = initialProject.id) => {
    const text = normalizeText(_0x3d5697);
    const _0x33c59 = text === normalizeText(initialProject.id);
    return Boolean(_0x33c59 && _0x534757 || _0x33c59 && set.size || _0x524bb8?.hasActiveTasksForProject?.(text) || _0x38250f?.hasActiveTasksForProject?.(text) || _0x33c59 && set2.size);
  };
  const _0x4b0493 = () => initialProject.sources.some(_0x53dc75 => normalizeText(_0x53dc75?.processingStatus).toLowerCase() === "uploading");
  const _0x3c724d = (_0x11d6e1, _0x5ed558) => normalizeText(_0x11d6e1) + "" + normalizeText(_0x5ed558);
  const _0x318c30 = (_0x37dede, _0x1514bd = initialProject.id) => {
    const _0x4837bc = _0x3c724d(_0x1514bd, _0x37dede);
    const _0x4d69d7 = map.get(_0x4837bc) || "";
    map.delete(_0x4837bc);
    return _0x4d69d7;
  };
  const _0x47e176 = (_0x2f7fc7, _0x2d10b8 = initialProject.id) => {
    const _0x2196d5 = _0x318c30(_0x2f7fc7, _0x2d10b8);
    if (_0x2196d5) {
      revokeTrackedMediaObjectUrl(_0x2196d5);
    }
  };
  const _0x21e35d = (_0x179e94 = "") => {
    const text = normalizeText(_0x179e94);
    [...map.entries()].forEach(([_0x4596d4, _0xae1471]) => {
      if (text && !_0x4596d4.startsWith(text + "")) {
        return;
      }
      map.delete(_0x4596d4);
      if (_0xae1471) {
        revokeTrackedMediaObjectUrl(_0xae1471);
      }
    });
  };
  const _0x1e2d3d = (_0x4bce5e, _0x5727b9) => {
    const text = normalizeText(_0x5727b9);
    if (!_0x4bce5e || !text) {
      return "";
    }
    _0x47e176(text);
    try {
      const trackedMediaObjectUrl = createTrackedMediaObjectUrl(_0x4bce5e, {
        kind: "video",
        ownerId: "person-replacement:" + initialProject.id + ":" + text,
        sourceUrl: normalizeText(_0x4bce5e.name)
      });
      if (trackedMediaObjectUrl) {
        map.set(_0x3c724d(initialProject.id, text), trackedMediaObjectUrl);
      }
      return trackedMediaObjectUrl;
    } catch {
      return "";
    }
  };
  const _0x2186e9 = (_0x49f135 = initialProject) => {
    if (isPersistable(_0x49f135)) {
      personReplacementProjectLibrary = upsertPersonReplacementProject(personReplacementProjectLibrary, _0x49f135);
    }
  };
  const _0xe6501d = () => readPersonReplacementLibraryAssets(listLibraryAssets);
  const _0x12e469 = (_0x259431 = true) => buildPersonReplacementWorkspaceSnapshot({
    project: initialProject,
    sourcePreviewUrls: map,
    persistenceState: _0x1ded1a,
    workspaceView: _0x570baa,
    libraryProjects: _0x259431 ? personReplacementProjectLibrary.projects : undefined,
    libraryAssets: _0xe6501d()
  });
  const _0x1b1cf3 = (_0x53f314, {
    error = "",
    retryAttempt = _0x1ded1a.retryAttempt
  } = {}) => {
    _0x1ded1a = {
      status: _0x53f314,
      error: normalizeText(error),
      retryAttempt: Math.max(0, Math.trunc(Number(retryAttempt) || 0))
    };
    _0x21af85?.setPersistenceState?.(cloneJson(_0x1ded1a));
    return _0x1ded1a;
  };
  const workspacePersistenceCoordinator = createWorkspacePersistenceCoordinator({
    ready: false,
    debounceMs: 350,
    save: _0x526e0b,
    getSnapshot: () => {
      _0x2186e9();
      return cloneJson(personReplacementProjectLibrary);
    },
    setTimeoutFn: windowObject?.setTimeout?.bind?.(windowObject),
    clearTimeoutFn: windowObject?.clearTimeout?.bind?.(windowObject),
    onStateChange: ({
      status: _0x1aca14,
      error: _0x45a3b5,
      retryAttempt: _0x1b94a6
    }) => {
      _0x1b1cf3(_0x1aca14, {
        error: _0x45a3b5,
        retryAttempt: _0x1b94a6
      });
    },
    onError: _0x4f36eb => {
      console.warn("[replacementStudio] persist failed", _0x4f36eb);
    }
  });
  const _0x57a6c0 = ({
    force = false
  } = {}) => _0x1c7532 ? Promise.resolve(null) : workspacePersistenceCoordinator.flush({
    force: force
  });
  const _0x40d326 = () => {
    if (_0x1c7532) {
      return;
    }
    workspacePersistenceCoordinator.schedule();
  };
  const _0x5535e1 = () => _0x21af85?.setProject?.(_0x12e469());
  const _0x55cda6 = () => {
    if (typeof _0x21af85?.syncProjectState === "function") {
      return _0x21af85.syncProjectState(_0x12e469(_0x570baa !== "project"), {
        returnSnapshot: false
      });
    }
    return _0x5535e1();
  };
  replacementStudioProjectSession.connect({
    rememberProject: _0x2186e9,
    presentProject: ({
      presentation: _0x34b2af
    }) => {
      if (_0x34b2af === "state") {
        return _0x55cda6();
      }
      return _0x5535e1();
    },
    schedulePersistence: _0x40d326
  });
  const _0x5a31bd = (_0x16ebc1, {
    persist = true,
    sync = true,
    renderWorkspace = true
  } = {}) => replacementStudioProjectSession.replace(_0x16ebc1, {
    persist: persist,
    presentation: !sync ? "none" : renderWorkspace ? "render" : "state"
  });
  const _0x557120 = async ({
    expectedProjectId = initialProject.id,
    renderWorkspace = true
  } = {}) => {
    const text = normalizeText(expectedProjectId);
    const _0x29d2c8 = cloneJson(initialProject);
    const _0x5802bc = await hydratePersonReplacementSourcePlaybackRefs(_0x29d2c8, {
      checkMediaExists: checkMediaExists
    });
    if (_0x1c7532 || !_0x5802bc.changed || normalizeText(initialProject.id) !== text) {
      return false;
    }
    const map2 = new Map(_0x5802bc.project.sources.map(_0xfa7746 => [normalizeText(_0xfa7746?.id), _0xfa7746]));
    let _0xeaaba5 = false;
    const _0x10e1b4 = initialProject.sources.map(_0x110853 => {
      const _0xec55fe = map2.get(normalizeText(_0x110853?.id));
      if (!_0xec55fe || normalizeText(_0xec55fe.videoRef) !== normalizeText(_0x110853.videoRef) || normalizeText(_0xec55fe.playbackVideoRef) === normalizeText(_0x110853.playbackVideoRef)) {
        return _0x110853;
      }
      _0xeaaba5 = true;
      return {
        ..._0x110853,
        ...(_0xec55fe.assetId ? {
          assetId: _0xec55fe.assetId
        } : {}),
        playbackVideoRef: _0xec55fe.playbackVideoRef
      };
    });
    if (!_0xeaaba5) {
      return false;
    }
    _0x5a31bd({
      ...initialProject,
      sources: _0x10e1b4
    }, {
      renderWorkspace: renderWorkspace
    });
    return true;
  };
  const _0x2fd56d = _0x2d90f4 => {
    const text = normalizeText(_0x2d90f4);
    if (!text) {
      return null;
    }
    if (normalizeText(initialProject.id) === text) {
      return cloneJson(initialProject);
    }
    const _0x2c58dd = personReplacementProjectLibrary.projects.find(_0x34de08 => normalizeText(_0x34de08?.id) === text);
    if (_0x2c58dd) {
      return createApplicationProject(_0x2c58dd, _0x2c58dd);
    } else {
      return null;
    }
  };
  const _0x10aa36 = (_0x269dde, _0xb32d1b, {
    persist = true,
    renderWorkspace = false
  } = {}) => {
    const text = normalizeText(_0x269dde || _0xb32d1b?.id);
    if (!text || normalizeText(_0xb32d1b?.id) !== text) {
      return null;
    }
    if (normalizeText(initialProject.id) === text) {
      return _0x5a31bd(_0xb32d1b, {
        persist: persist,
        renderWorkspace: renderWorkspace
      });
    }
    const _0x3ed840 = personReplacementProjectLibrary.projects.find(_0x4c7e90 => normalizeText(_0x4c7e90?.id) === text);
    if (!_0x3ed840) {
      return null;
    }
    const text2 = normalizeText(initialProject.id);
    const applicationProject = createApplicationProject(_0xb32d1b, _0x3ed840);
    personReplacementProjectLibrary = upsertPersonReplacementProject(personReplacementProjectLibrary, applicationProject);
    personReplacementProjectLibrary = {
      ...personReplacementProjectLibrary,
      currentProjectId: text2 || personReplacementProjectLibrary.currentProjectId
    };
    if (persist) {
      _0x40d326();
    }
    if (_0x570baa === "home") {
      _0x55cda6();
    }
    return cloneJson(applicationProject);
  };
  _0x524bb8 = createPersonReplacementImageTaskRuntime({
    getProject: () => initialProject,
    getProjectById: _0x2fd56d,
    commitProject: _0x1f80a8 => _0x5a31bd(_0x1f80a8, {
      renderWorkspace: false
    }),
    commitProjectById: (_0x807f16, _0x191d51) => _0x10aa36(_0x807f16, _0x191d51, {
      renderWorkspace: false
    }),
    generateImage: generateReplacementImage,
    ...promptEnhancement,
    createLocationGuide: _0x45792a,
    resumeImageTask: _0x5413ce,
    createRequestId: () => createId("replacement-image-request"),
    resolvePromptRequest: createPersonReplacementImagePromptRequestResolver(),
    showToast: showToast,
    now: nowIso,
    notifyCompletion: _0x5bca43,
    persistNow: _0x57a6c0
  });
  const personReplacementAppearanceAssetLibraryOperation = createPersonReplacementAppearanceAssetLibraryOperation({
    getProject: () => initialProject,
    setProject: _0x5a31bd,
    saveAssetPackageItem: saveAssetPackageItem,
    persistOutputFromUrl: persistOutputFromUrl,
    showToast: showToast
  });
  const _0x2bdbf2 = () => {
    if (isPersistable(initialProject)) {
      _0x2186e9();
      replacementStudioProjectSession.replace(createInitialProject(), {
        persist: false,
        presentation: "none",
        reason: "fresh-import",
        touchUpdatedAt: false
      });
    }
  };
  const _0x424b5c = _0x5e7209 => {
    const _0x4e9f2c = personReplacementProjectLibrary.projects.find(_0x224d16 => _0x224d16.id === normalizeText(_0x5e7209));
    if (!_0x4e9f2c) {
      return null;
    }
    const _0x46ce13 = normalizeText(_0x4e9f2c.id) !== normalizeText(initialProject.id);
    if (_0x4b0493() && _0x46ce13) {
      showToast("素材正在上传，请等待上传完成或取消上传后再打开其他项目。", "info");
      return null;
    }
    if (_0x2318fb() && _0x46ce13) {
      showToast(_0x534757 ? "当前项目正在后台处理，请完成后再打开其他项目。" : "当前项目仍有任务处理中，请完成后再打开其他项目。", "info");
      return null;
    }
    replacementStudioProjectSession.replace(_0x4e9f2c, {
      persist: false,
      presentation: "none",
      reason: "open-project",
      touchUpdatedAt: false
    });
    _0x570baa = "project";
    _0x5535e1();
    _0x557120({
      expectedProjectId: initialProject.id
    });
    _0x524bb8?.resumeRecoverable?.();
    _0x38250f?.resumeRecoverable?.();
    if (initialProject.workspace.step === 3) {
      _0x174c74();
    }
    return cloneJson(initialProject);
  };
  const _0x41aea8 = () => {
    _0x2186e9();
    if (_0x33c589(initialProject.id)) {
      _0x570baa = "home";
      _0x5535e1();
      _0x40d326();
      return _0x12e469();
    }
    _0x21e35d(initialProject.id);
    replacementStudioProjectSession.replace(createInitialProject(), {
      persist: false,
      presentation: "none",
      reason: "show-project-home",
      touchUpdatedAt: false
    });
    _0x570baa = "home";
    _0x5535e1();
    _0x40d326();
    return _0x12e469();
  };
  const personReplacementProjectLibraryWorkspaceController = createPersonReplacementProjectLibraryWorkspaceController({
    getProject: () => initialProject,
    getLibrary: () => personReplacementProjectLibrary,
    setLibrary: _0x5b9fe6 => {
      personReplacementProjectLibrary = _0x5b9fe6;
    },
    getProjectById: _0x2fd56d,
    rememberProject: _0x2186e9,
    hasActiveProjectTask: _0x33c589,
    isProcessing: () => Boolean(_0x534757),
    replaceProject: (..._0x49e802) => replacementStudioProjectSession.replace(..._0x49e802),
    createApplicationProject: createApplicationProject,
    createInitialProject: createInitialProject,
    createId: createId,
    now: nowIso,
    cloneJson: cloneJson,
    syncWorkspace: _0x5535e1,
    schedulePersistence: _0x40d326,
    snapshot: _0x12e469,
    releaseAllSourcePreviews: _0x21e35d,
    openProject: _0x424b5c,
    projectPackages: projectPackages,
    showToast: showToast
  });
  const {
    archiveProject: archiveProject,
    collectProject: collectProject,
    deleteProject: deleteProject,
    duplicateProject: duplicateProject,
    importProjectPackage: importProjectPackage,
    importProjectPackageResult: importProjectPackageResult,
    renameProject: renameProject
  } = personReplacementProjectLibraryWorkspaceController;
  const _0x4173a8 = ({
    sourceId: _0x32f0ac
  } = {}) => {
    const text = normalizeText(_0x32f0ac);
    const _0x5efeb6 = initialProject.sources.find(_0x24cdb2 => _0x24cdb2.id === text);
    if (!_0x5efeb6) {
      return null;
    }
    _0x47e176(text);
    const _0x439e2f = initialProject.sources.filter(_0x1d09be => _0x1d09be.id !== text).map((_0x4e1f17, _0x53d6ba) => ({
      ..._0x4e1f17,
      order: _0x53d6ba
    }));
    const _0x4c5b85 = initialProject.shots.filter(_0x5c03e3 => _0x5c03e3.sourceId !== text);
    const set3 = new Set(_0x4c5b85.flatMap(_0x3ef90 => _0x3ef90.people.map(_0x3d8f69 => normalizeText(_0x3d8f69.sourceCharacterId)).filter(Boolean)));
    const _0x258be3 = initialProject.audio.selectedSourceId === text;
    const _0x5b1fa2 = Boolean(_0x5efeb6.videoRef) && initialProject.audio.originalAudioRef === _0x5efeb6.videoRef;
    const _0x1fdea9 = _0x258be3 ? _0x439e2f[0]?.id || "" : initialProject.audio.selectedSourceId;
    const _0x4ea60e = _0x439e2f.find(_0x5397e7 => _0x5397e7.id === _0x1fdea9) || _0x439e2f[0] || null;
    const _0x39c3e1 = Boolean(initialProject.output.originalMasterRef) && initialProject.audio.originalAudioRef === initialProject.output.originalMasterRef;
    const _0x33736e = _0x5b1fa2 || _0x39c3e1 ? _0x4ea60e?.videoRef || "" : initialProject.audio.originalAudioRef;
    const _0x19dfba = {
      ...initialProject,
      title: _0x439e2f.length ? initialProject.title : "未命名人物替换项目",
      status: _0x439e2f.length ? initialProject.status : "draft",
      source: _0x439e2f[0] || {},
      sources: _0x439e2f,
      shots: _0x4c5b85,
      sourceCharacters: buildPersonReplacementSourceCharacters(_0x4c5b85, initialProject.sourceCharacters),
      mappings: initialProject.mappings.filter(_0x5e326f => set3.has(normalizeText(_0x5e326f.sourceCharacterId))),
      audio: {
        ...initialProject.audio,
        originalAudioRef: _0x33736e,
        selectedSourceId: _0x1fdea9
      }
    };
    const _0x1c2c75 = _0x4c5b85.length === initialProject.shots.length ? _0x19dfba : transitionPersonReplacementOutput(_0x19dfba, {
      type: PERSON_REPLACEMENT_OUTPUT_TRANSITIONS.SOURCE_GRAPH_CHANGED,
      nextOriginalAudioRef: _0x33736e
    });
    const _0x56e19a = !_0x439e2f.length && !_0x4c5b85.length && !initialProject.characters.length;
    if (_0x56e19a) {
      personReplacementProjectLibrary = removePersonReplacementProject(personReplacementProjectLibrary, initialProject.id);
      replacementStudioProjectSession.replace({
        ..._0x1c2c75,
        updatedAt: nowIso()
      }, {
        persist: false,
        presentation: "none",
        reason: "remove-final-source",
        touchUpdatedAt: false
      });
      _0x5535e1();
      _0x40d326();
    } else {
      _0x5a31bd(_0x1c2c75);
    }
    return _0x12e469();
  };
  async function _0x30aa56(_0x1bc255 = []) {
    const _0x40298f = (Array.isArray(_0x1bc255) ? _0x1bc255 : [_0x1bc255]).filter(Boolean);
    if (!_0x40298f.length) {
      return {
        ok: false,
        reason: "missing-file"
      };
    }
    if (_0x534757) {
      showToast("当前项目正在后台处理，请完成后再新建项目。", "info");
      return {
        ok: false,
        reason: "already-running"
      };
    }
    if (typeof _0x1ada41 !== "function") {
      throw new Error(REPLACEMENT_STUDIO_NAME + "缺少素材上传服务");
    }
    if (_0x570baa !== "home") {
      _0x570baa = "home";
    }
    _0x2bdbf2();
    const _0x309428 = [...initialProject.sources];
    const _0x4d0f73 = _0x40298f.map((_0x573e3e, _0x57ab49) => ({
      id: createId("source"),
      fileName: normalizeText(_0x573e3e.name) || "视频 " + (_0x309428.length + _0x57ab49 + 1),
      videoRef: "",
      processingStatus: "uploading",
      processingProgress: 0,
      order: _0x309428.length + _0x57ab49
    }));
    _0x4d0f73.forEach((_0x9b8e53, _0x17d3a4) => {
      _0x1e2d3d(_0x40298f[_0x17d3a4], _0x9b8e53.id);
    });
    _0x5a31bd({
      ...initialProject,
      title: initialProject.title === "未命名人物替换项目" ? createProjectTitle(_0x40298f[0]?.name) : initialProject.title,
      sources: [..._0x309428, ..._0x4d0f73],
      source: _0x309428[0] || _0x4d0f73[0],
      workspace: {
        ...initialProject.workspace,
        view: "home",
        step: 1
      }
    });
    const _0x593313 = [];
    for (let _0x2c0bca = 0; _0x2c0bca < _0x40298f.length; _0x2c0bca += 1) {
      const _0x56208c = _0x40298f[_0x2c0bca];
      const _0x4584e9 = _0x4d0f73[_0x2c0bca];
      try {
        const _0x56799b = await _0x1ada41(_0x56208c, initialProject.id);
        const mediaRef = resolveMediaRef(_0x56799b);
        if (!mediaRef) {
          throw new Error("源视频保存结果缺少可用地址");
        }
        const videoPlaybackRef = resolveVideoPlaybackRef(_0x56799b);
        const durationSec = resolveDurationSec(_0x56799b);
        const videoThumbnailRef = resolveVideoThumbnailRef(_0x56799b);
        if (!initialProject.sources.some(_0x27593b => _0x27593b.id === _0x4584e9.id)) {
          continue;
        }
        _0x593313.push(_0x56799b);
        const _0x20e906 = videoThumbnailRef ? _0x318c30(_0x4584e9.id) : "";
        _0x5a31bd({
          ...initialProject,
          sources: initialProject.sources.map(_0x2db252 => _0x2db252.id === _0x4584e9.id ? {
            ..._0x2db252,
            assetId: normalizeText(_0x56799b?.assetId),
            videoRef: mediaRef,
            playbackVideoRef: videoPlaybackRef,
            thumbnailRef: videoThumbnailRef,
            durationSec: durationSec || _0x2db252.durationSec,
            processingStatus: "ready-to-start",
            processingProgress: 0
          } : _0x2db252),
          audio: initialProject.audio.originalAudioRef ? initialProject.audio : {
            ...initialProject.audio,
            originalAudioRef: mediaRef,
            selectedSourceId: _0x4584e9.id
          }
        });
        if (_0x20e906) {
          revokeTrackedMediaObjectUrl(_0x20e906);
        }
      } catch (error_34742f) {
        _0x5a31bd({
          ...initialProject,
          sources: initialProject.sources.map(_0xdd407c => _0xdd407c.id === _0x4584e9.id ? {
            ..._0xdd407c,
            processingStatus: "failed",
            error: error_34742f?.message || "视频上传失败"
          } : _0xdd407c)
        });
        showToast(error_34742f?.message || "视频上传失败", "error");
      }
    }
    const _0x3e23f2 = initialProject.sources.filter(_0x29f397 => _0x29f397.videoRef).length;
    if (_0x3e23f2) {
      showToast("已加入 " + _0x3e23f2 + " 个视频。", "success");
    }
    return {
      ok: _0x3e23f2 > 0,
      project: _0x12e469(),
      sources: _0x593313
    };
  }
  async function _0x184ba1(_0xe598ef) {
    const {
      personDetection: personDetection,
      ..._0x599990
    } = _0xe598ef;
    if (!_0xe598ef.keyframeRef) {
      recordPersonReplacementDetectionFailure(_0xe598ef, new Error("人物检测缺少首帧图片"));
      return {
        ..._0x599990,
        error: "人物检测缺少首帧图片",
        analysisStatus: "failed",
        reviewRequired: true
      };
    }
    try {
      const _0x4815e6 = personDetection && typeof personDetection === "object" && Array.isArray(personDetection.people) ? personDetection : await detectPeople(_0xe598ef.keyframeRef, {
        maxPeople: 32
      });
      const _0x5f5180 = [..._0x4815e6.people].sort((_0x362794, _0x3e0b9d) => {
        const _0x3da8d9 = Number(_0x362794?.bbox?.x) || 0;
        const _0x117369 = Number(_0x3e0b9d?.bbox?.x) || 0;
        const _0x4aa625 = Number(_0x362794?.bbox?.y) || 0;
        const _0x599fa6 = Number(_0x3e0b9d?.bbox?.y) || 0;
        return _0x3da8d9 - _0x117369 || _0x4aa625 - _0x599fa6;
      });
      const _0xefe0ba = _0x5f5180.map((_0xa4a79e, _0x44128d) => ({
        id: _0xe598ef.id + "-person-" + (_0x44128d + 1),
        sourceCharacterId: _0xe598ef.sourceId + "-" + _0xe598ef.id + "-person-" + (_0x44128d + 1),
        targetCharacterId: "",
        targetAppearanceId: "",
        label: formatPersonReplacementPersonLabel(_0x44128d),
        detectionClass: !normalizeText(_0xa4a79e.className) || normalizeText(_0xa4a79e.className).toLowerCase() === "person" ? "person" : "character",
        detectionMethod: "automatic",
        bbox: _0xa4a79e.bbox,
        detectionConfidence: _0xa4a79e.confidence,
        identityConfidence: 0,
        identityMatchSimilarity: 0,
        identityReviewStatus: "confirmed",
        identityReviewRequired: false,
        identityMethod: "fallback",
        ambiguousIdentityIds: [],
        orientationConfidence: Number(_0xa4a79e.orientationConfidence) || 0,
        orientation: _0xa4a79e.orientation || "unknown",
        orientationModelId: _0xa4a79e.orientationModelId || "",
        occlusion: "none"
      }));
      return {
        ..._0x599990,
        frame: _0x4815e6.frame,
        people: _0xefe0ba,
        analysisStatus: "succeeded",
        reviewRequired: _0xefe0ba.length === 0
      };
    } catch (error_3b232f) {
      recordPersonReplacementDetectionFailure(_0xe598ef, error_3b232f);
      return {
        ..._0x599990,
        people: [],
        analysisStatus: "failed",
        reviewRequired: true,
        error: [_0xe598ef.error, error_3b232f?.message || "人物检测失败"].filter(Boolean).join("；")
      };
    }
  }
  async function _0x2b6647(_0x3a9fb5) {
    const _0xaafab4 = (Array.isArray(_0x3a9fb5) ? _0x3a9fb5 : []).filter(_0x413079 => _0x413079.keyframeRef && _0x413079.people.length);
    if (!_0xaafab4.length || typeof identifyPeople !== "function") {
      return {
        shots: _0x3a9fb5,
        sourceCharacters: buildPersonReplacementSourceCharacters(_0x3a9fb5, initialProject.sourceCharacters),
        analysis: {
          status: _0xaafab4.length ? "failed" : "succeeded",
          modelId: "",
          stats: {
            identityCount: 0,
            reviewCount: 0
          },
          error: _0xaafab4.length ? "人物身份分析服务尚未初始化" : ""
        }
      };
    }
    try {
      const map2 = new Map(initialProject.sources.map((_0x2b5d57, _0x3e7aa4) => [_0x2b5d57.id, _0x2b5d57.order ?? _0x3e7aa4]));
      const _0x32d3bd = await identifyPeople(_0xaafab4.map((_0x22b718, _0x57dfe8) => ({
        shotId: _0x22b718.id,
        sourceId: _0x22b718.sourceId,
        sourceOrder: map2.get(_0x22b718.sourceId) ?? 0,
        shotIndex: _0x22b718.index ?? _0x57dfe8,
        shotTimeSec: _0x22b718.keyframeTimeSec ?? _0x22b718.startTimeSec,
        imageRef: _0x22b718.keyframeRef,
        people: _0x22b718.people.map(_0x4e4356 => ({
          personId: _0x4e4356.id,
          bbox: _0x4e4356.locator?.bbox || _0x4e4356.bbox,
          detectionConfidence: _0x4e4356.detectionConfidence
        }))
      })), {
        autoThreshold: initialProject.settings.identityAutoThreshold,
        reviewThreshold: initialProject.settings.identityReviewThreshold,
        ambiguityMargin: initialProject.settings.identityAmbiguityMargin,
        maxShotGap: 2
      });
      const map3 = new Map((_0x32d3bd.assignments || []).map(_0x2bae60 => [_0x2bae60.shotId + ":" + _0x2bae60.personId, _0x2bae60]));
      const _0x23399d = _0x3a9fb5.map(_0x4a8c7c => ({
        ..._0x4a8c7c,
        people: _0x4a8c7c.people.map(_0x1e3171 => {
          const _0x315ed9 = map3.get(_0x4a8c7c.id + ":" + _0x1e3171.id);
          if (!_0x315ed9) {
            return {
              ..._0x1e3171,
              identityReviewStatus: "confirmed",
              identityReviewRequired: false,
              identityMethod: "fallback"
            };
          }
          return {
            ..._0x1e3171,
            sourceCharacterId: _0x315ed9.sourceCharacterId,
            label: _0x1e3171.label || _0x315ed9.label,
            identityConfidence: _0x315ed9.identityConfidence,
            identityMatchSimilarity: _0x315ed9.matchSimilarity,
            identityReviewStatus: "confirmed",
            identityReviewRequired: false,
            identityMethod: "osnet",
            ambiguousIdentityIds: _0x315ed9.ambiguousIdentityIds || [],
            notes: _0x315ed9.notes || _0x1e3171.notes
          };
        })
      }));
      const map4 = new Map((_0x32d3bd.identities || []).map(_0x5bc009 => [_0x5bc009.id, _0x5bc009]));
      const _0x18c357 = buildPersonReplacementSourceCharacters(_0x23399d, initialProject.sourceCharacters).map(_0x177b59 => {
        const _0x54f814 = map4.get(_0x177b59.id);
        if (_0x54f814) {
          return {
            ..._0x177b59,
            name: _0x54f814.name || _0x177b59.name,
            confidence: _0x54f814.confidence,
            reviewRequired: false,
            identityReviewStatus: "confirmed",
            memberCount: _0x54f814.memberCount || _0x177b59.memberCount,
            exemplarShotId: _0x54f814.exemplarShotId || _0x177b59.exemplarShotId,
            exemplarPersonId: _0x54f814.exemplarPersonId || _0x177b59.exemplarPersonId,
            ambiguousIdentityIds: _0x54f814.ambiguousIdentityIds || [],
            notes: _0x54f814.notes || _0x177b59.notes
          };
        } else {
          return _0x177b59;
        }
      });
      return {
        shots: _0x23399d,
        sourceCharacters: _0x18c357,
        analysis: {
          status: "succeeded",
          modelId: _0x32d3bd.modelId,
          stats: {
            ...(_0x32d3bd.stats || {}),
            reviewCount: 0
          },
          error: ""
        }
      };
    } catch (error_3df6e5) {
      const _0x4910dc = _0x3a9fb5.map(_0x133233 => ({
        ..._0x133233,
        people: _0x133233.people.map(_0x179d91 => ({
          ..._0x179d91,
          identityReviewStatus: "confirmed",
          identityReviewRequired: false,
          identityMethod: "fallback"
        }))
      }));
      const message = error_3df6e5?.message || "跨镜头人物身份分析失败";
      showToast(message + "；已保留逐镜头人物，可按需拆分纠正。", "warn");
      return {
        shots: _0x4910dc,
        sourceCharacters: buildPersonReplacementSourceCharacters(_0x4910dc, initialProject.sourceCharacters),
        analysis: {
          status: "failed",
          modelId: "",
          stats: {
            identityCount: _0x4910dc.reduce((_0x59c4ee, _0x447bc2) => _0x59c4ee + _0x447bc2.people.length, 0),
            reviewCount: 0
          },
          error: message
        }
      };
    }
  }
  async function _0x2e4fa0(_0x44f310, _0x5576dc, _0x17798c, _0x3ebe75) {
    const _0x2751e8 = await runSmartClip({
      source: _0x44f310.videoRef,
      options: {
        mode: initialProject.settings.smartClipMode,
        fps: initialProject.settings.smartClipFps,
        unlimitedSegments: true,
        ...(_0x5576dc === "skip" ? {
          preserveWholeVideo: true
        } : {})
      },
      signal: _0x17798c,
      onProgress: _0x50bfbf => {
        const _0x41dc5f = Number(_0x50bfbf?.progress);
        const _0x4e080a = Number(_0x50bfbf?.pct);
        const _0x3e26ab = Number.isFinite(_0x41dc5f) ? _0x41dc5f : Number.isFinite(_0x4e080a) ? _0x4e080a / 100 : 0;
        const _0x4fb756 = _0x50bfbf?.phase === "keyframes" ? 45 : 5;
        const _0x4b42b7 = Math.min(88, Math.round(_0x4fb756 + _0x3e26ab * 40));
        const _0x1a25aa = Math.round((_0x3ebe75 + _0x4b42b7 / 100) / initialProject.sources.length * 90);
        _0x5a31bd({
          ...initialProject,
          sources: initialProject.sources.map(_0x5ac871 => _0x5ac871.id === _0x44f310.id ? {
            ..._0x5ac871,
            processingStatus: _0x50bfbf?.phase === "keyframes" ? "extracting-keyframes" : "cutting",
            processingProgress: _0x4b42b7
          } : _0x5ac871),
          workspace: {
            ...initialProject.workspace,
            sourceAnalysis: {
              status: "cutting",
              progress: _0x1a25aa
            }
          }
        }, {
          persist: false,
          renderWorkspace: false
        });
      }
    });
    if (!_0x2751e8?.shotBundles?.length) {
      throw new Error(resolveSmartClipFailureMessage(_0x2751e8));
    }
    return _0x2751e8.shotBundles.map((_0x90dd86, _0x50f1bc) => {
      const text = normalizeText(_0x90dd86.clipRef);
      return {
        id: _0x44f310.id + "-" + (_0x90dd86.id || "shot-" + (_0x50f1bc + 1)),
        sourceId: _0x44f310.id,
        index: _0x50f1bc,
        startTimeSec: _0x90dd86.start,
        endTimeSec: _0x90dd86.end,
        durationSec: _0x90dd86.duration,
        sourceVideoRef: _0x44f310.videoRef,
        videoRef: text,
        keyframeRef: _0x90dd86.keyframeRef,
        keyframeIndex: _0x90dd86.keyframeIndex,
        keyframeTimeSec: _0x90dd86.keyframeTimeSec,
        personDetection: _0x90dd86.personDetection,
        outputFps: _0x90dd86.fps || 24,
        materializationStatus: text ? "succeeded" : "pending",
        materializationProgress: text ? 100 : 0,
        people: [],
        analysisStatus: _0x90dd86.keyframeRef ? "running" : "failed",
        reviewRequired: true,
        generationStatus: "pending",
        error: (_0x90dd86.errors || []).map(_0x486a1a => _0x486a1a?.message).filter(Boolean).join("；")
      };
    });
  }
  async function _0xe6ea10({
    mode = "cut"
  } = {}) {
    const _0x39cd98 = initialProject.sources.filter(_0x3e2962 => _0x3e2962.videoRef);
    if (!_0x39cd98.length) {
      showToast("请先加入视频。", "warn");
      return {
        ok: false,
        reason: "missing-source"
      };
    }
    if (_0x534757) {
      return {
        ok: false,
        reason: "already-running"
      };
    }
    _0x570baa = "project";
    _0x534757 = new AbortController();
    const signal = _0x534757.signal;
    _0x5a31bd({
      ...initialProject,
      status: "analyzing",
      settings: {
        ...initialProject.settings,
        processingMode: mode
      },
      workspace: {
        ...initialProject.workspace,
        view: "project",
        step: 1,
        sourceAnalysis: {
          status: mode === "skip" ? "extracting-keyframes" : "cutting",
          progress: 3
        }
      },
      sources: initialProject.sources.map(_0x42c219 => _0x42c219.videoRef ? {
        ..._0x42c219,
        processingStatus: mode === "skip" ? "extracting-keyframes" : "cutting",
        processingProgress: 3,
        error: ""
      } : _0x42c219)
    });
    showToast(mode === "skip" ? "已进入素材设定，正在后台扫描完整视频并检测人物关键帧。" : "已进入素材设定，正在后台分析镜头并检测人物关键帧。", "info");
    try {
      const _0x1a8e82 = [];
      for (let _0x17642c = 0; _0x17642c < _0x39cd98.length; _0x17642c += 1) {
        if (signal.aborted) {
          return {
            ok: false,
            reason: "cancelled"
          };
        }
        const _0x34d45b = _0x39cd98[_0x17642c];
        const _0x4b7283 = await _0x2e4fa0(_0x34d45b, mode, signal, _0x17642c);
        for (const _0x558513 of _0x4b7283) {
          const _0x5948d3 = await _0x184ba1(_0x558513);
          _0x1a8e82.push(_0x5948d3);
        }
        _0x5a31bd({
          ...initialProject,
          shots: [..._0x1a8e82],
          sources: initialProject.sources.map(_0x149332 => _0x149332.id === _0x34d45b.id ? {
            ..._0x149332,
            processingStatus: "ready",
            processingProgress: 100,
            error: ""
          } : _0x149332),
          sourceCharacters: buildPersonReplacementSourceCharacters(_0x1a8e82, initialProject.sourceCharacters),
          workspace: {
            ...initialProject.workspace,
            selectedShotId: _0x1a8e82[0]?.id || "",
            sourceAnalysis: {
              status: "detecting",
              progress: Math.round((_0x17642c + 1) / _0x39cd98.length * 100)
            }
          }
        }, {
          renderWorkspace: false
        });
      }
      _0x5a31bd({
        ...initialProject,
        shots: _0x1a8e82,
        workspace: {
          ...initialProject.workspace,
          sourceAnalysis: {
            status: "identifying",
            progress: 94
          },
          identityAnalysis: {
            status: "running",
            modelId: "",
            stats: {},
            error: ""
          }
        }
      }, {
        persist: false,
        renderWorkspace: false
      });
      const _0x3380f8 = await _0x2b6647(_0x1a8e82);
      const shots = _0x3380f8.shots;
      _0x5a31bd({
        ...initialProject,
        shots: shots,
        sourceCharacters: _0x3380f8.sourceCharacters,
        workspace: {
          ...initialProject.workspace,
          step: 1,
          selectedShotId: shots[0]?.id || "",
          sourceAnalysis: {
            status: "identifying",
            progress: 96
          },
          identityAnalysis: _0x3380f8.analysis
        }
      }, {
        persist: false,
        renderWorkspace: false
      });
      const response_33f655 = await _0x174c74({
        notify: false,
        renderWorkspace: false
      });
      if (!response_33f655.ok) {
        throw new Error(response_33f655.failures?.map(_0x4a8901 => _0x4a8901.message).filter(Boolean).join("；") || "镜头固定帧率处理失败");
      }
      await _0x557120({
        expectedProjectId: initialProject.id,
        renderWorkspace: false
      });
      _0x5a31bd({
        ...initialProject,
        status: "character_mapping",
        workspace: {
          ...initialProject.workspace,
          sourceAnalysis: {
            status: "ready",
            progress: 100
          },
          identityAnalysis: _0x3380f8.analysis
        }
      }, {
        renderWorkspace: false
      });
      const _0x461bd3 = Number(_0x3380f8.analysis?.stats?.identityCount) || 0;
      const personReplacementDetectionFeedback = getPersonReplacementDetectionFeedback(shots, _0x461bd3);
      showToast(personReplacementDetectionFeedback.message, personReplacementDetectionFeedback.level);
      return {
        ok: true,
        project: _0x12e469()
      };
    } catch (error_f95322) {
      if (signal.aborted) {
        return {
          ok: false,
          reason: "cancelled"
        };
      }
      const text = normalizeText(error_f95322?.message) || "视频处理失败";
      _0x5a31bd({
        ...initialProject,
        workspace: {
          ...initialProject.workspace,
          sourceAnalysis: {
            status: "failed",
            progress: 100
          }
        },
        sources: initialProject.sources.map(_0x22201b => _0x22201b.videoRef && _0x22201b.processingStatus !== "ready" ? {
          ..._0x22201b,
          processingStatus: "failed",
          processingProgress: 100,
          error: text
        } : _0x22201b)
      }, {
        renderWorkspace: false
      });
      showToast(text, "error");
      throw error_f95322;
    } finally {
      if (_0x534757?.signal === signal) {
        _0x534757 = null;
      }
    }
  }
  async function _0x3b4768({
    mode = initialProject.settings.smartClipMode,
    fps = initialProject.settings.smartClipFps
  } = {}) {
    const _0x12f313 = "shot-cut-detection";
    if (set2.has(_0x12f313)) {
      throw new Error("智能检测正在运行，请稍候");
    }
    const _0x1fa108 = initialProject.sources.filter(_0x51725a => normalizeText(_0x51725a?.videoRef) && initialProject.shots.some(_0x3a1bd7 => normalizeText(_0x3a1bd7?.sourceId) === normalizeText(_0x51725a?.id)));
    if (!_0x1fa108.length) {
      throw new Error("当前时间轴缺少可重新检测的原视频");
    }
    const _0x3d0575 = cloneJson(initialProject.shots);
    set2.add(_0x12f313);
    try {
      const _0x1b31f3 = [];
      for (const _0x160ed6 of _0x1fa108) {
        const _0x1af12d = await runSmartClip({
          source: _0x160ed6.videoRef,
          options: {
            mode: mode,
            fps: fps,
            unlimitedSegments: true
          }
        });
        if (!_0x1af12d?.shotBundles?.length) {
          throw new Error("视频「" + (_0x160ed6.fileName || _0x160ed6.id) + "」未检测到可用片段");
        }
        _0x1b31f3.push(...buildPersonReplacementDetectedShotCutRanges({
          source: _0x160ed6,
          shots: _0x3d0575,
          shotBundles: _0x1af12d.shotBundles,
          fps: fps
        }));
      }
      return {
        ranges: _0x1b31f3
      };
    } finally {
      set2.delete(_0x12f313);
    }
  }
  function _0x8ee242({
    shotId: _0x461b75,
    bbox: _0x19f64d
  } = {}, {
    renderWorkspace = true
  } = {}) {
    const text = normalizeText(_0x461b75);
    const _0x1f2294 = initialProject.shots.find(_0x42b0b9 => _0x42b0b9.id === text);
    const {
      x: x,
      y: y,
      width: width,
      height: height
    } = normalizePersonReplacementBoundingBox(_0x19f64d && typeof _0x19f64d === "object" ? _0x19f64d : {});
    if (!_0x1f2294 || width <= 0 || height <= 0) {
      return null;
    }
    const id = createId(text + "-manual-person");
    const id2 = createId("source-character-manual");
    const _0x41911d = Math.max(-1, ..._0x1f2294.people.map(_0x570a35 => _0x570a35.promptMarkerIndex)) + 1;
    const _0x54b3c4 = {
      id: id,
      sourceCharacterId: id2,
      targetCharacterId: "",
      targetAppearanceId: "",
      promptMarkerIndex: _0x41911d,
      label: formatPersonReplacementPersonLabel(_0x41911d),
      detectionClass: "character",
      detectionMethod: "manual",
      bbox: {
        x: x,
        y: y,
        width: width,
        height: height
      },
      detectionConfidence: 0,
      identityConfidence: 1,
      identityMatchSimilarity: 1,
      identityReviewStatus: "confirmed",
      identityReviewRequired: false,
      identityMethod: "manual",
      ambiguousIdentityIds: [],
      orientation: "front",
      orientationConfidence: 1,
      orientationModelId: "",
      occlusion: "none",
      notes: "用户手动画框的可替换主体"
    };
    const _0x423b68 = initialProject.shots.map(_0x1ea149 => _0x1ea149.id === text ? {
      ..._0x1ea149,
      people: orderAndRelabelPersonReplacementPeople([..._0x1ea149.people, _0x54b3c4]),
      reviewRequired: true
    } : _0x1ea149);
    const _0x4484d0 = _0x5a31bd({
      ...initialProject,
      shots: _0x423b68,
      sourceCharacters: buildPersonReplacementSourceCharacters(_0x423b68, initialProject.sourceCharacters)
    }, {
      renderWorkspace: renderWorkspace
    });
    showToast("已添加可替换主体，请将目标形象拖入框内。", "success");
    return {
      project: _0x4484d0
    };
  }
  function _0x5b9404({
    shotId: _0x24c88d,
    updates = []
  } = {}, {
    renderWorkspace = true
  } = {}) {
    const text = normalizeText(_0x24c88d);
    const _0x2dd1dc = initialProject.shots.find(_0xdd9628 => _0xdd9628.id === text);
    if (!_0x2dd1dc) {
      return null;
    }
    const map2 = new Map(_0x2dd1dc.people.map(_0x1e4ac5 => [_0x1e4ac5.id, _0x1e4ac5]));
    const map3 = new Map();
    (Array.isArray(updates) ? updates : []).forEach(_0x23a9a4 => {
      const text2 = normalizeText(_0x23a9a4?.personId);
      if (!map2.has(text2)) {
        return;
      }
      const _0x46c279 = {};
      const personReplacementBoundingBox = normalizePersonReplacementBoundingBox(_0x23a9a4?.bbox && typeof _0x23a9a4.bbox === "object" ? _0x23a9a4.bbox : {});
      if (personReplacementBoundingBox.width > 0 && personReplacementBoundingBox.height > 0) {
        _0x46c279.bbox = personReplacementBoundingBox;
      }
      if (Object.hasOwn(_0x23a9a4 || {}, "replacementScope")) {
        _0x46c279.replacementScope = normalizePersonReplacementScope(_0x23a9a4.replacementScope);
      }
      if (Object.keys(_0x46c279).length) {
        map3.set(text2, _0x46c279);
      }
    });
    if (!map3.size) {
      return null;
    }
    const _0xb79180 = initialProject.shots.map(_0x382845 => _0x382845.id === text ? {
      ..._0x382845,
      people: orderAndRelabelPersonReplacementPeople(_0x382845.people.map(_0x39b46f => {
        const _0x10e81b = map3.get(_0x39b46f.id);
        if (!_0x10e81b) {
          return _0x39b46f;
        }
        return {
          ..._0x39b46f,
          ...(_0x10e81b.replacementScope ? {
            replacementScope: _0x10e81b.replacementScope
          } : {}),
          ...(_0x10e81b.bbox ? {
            bbox: _0x10e81b.bbox,
            locator: {
              ..._0x39b46f.locator,
              bbox: _0x10e81b.bbox
            }
          } : {})
        };
      }))
    } : _0x382845);
    const _0x1f13e8 = _0x5a31bd({
      ...initialProject,
      shots: _0xb79180,
      sourceCharacters: buildPersonReplacementSourceCharacters(_0xb79180, initialProject.sourceCharacters)
    }, {
      renderWorkspace: renderWorkspace
    });
    return {
      project: _0x1f13e8
    };
  }
  function _0x4c59b5({
    shotId: _0x2c6ac5,
    personIds = []
  } = {}, {
    renderWorkspace = true
  } = {}) {
    const text = normalizeText(_0x2c6ac5);
    const _0x8771 = initialProject.shots.find(_0x1eb9a5 => _0x1eb9a5.id === text);
    const set3 = new Set((Array.isArray(personIds) ? personIds : []).map(normalizeText).filter(Boolean));
    const _0x264d2f = _0x8771?.people.filter(_0xc2306a => set3.has(_0xc2306a.id)) || [];
    if (!_0x264d2f.length) {
      return null;
    }
    const set4 = new Set(_0x264d2f.map(_0x5fee68 => _0x5fee68.id));
    const set5 = new Set(_0x264d2f.map(_0x35b71e => normalizeText(_0x35b71e.sourceCharacterId)).filter(Boolean));
    const _0x3a854d = initialProject.shots.map(_0x368b3e => _0x368b3e.id === text ? {
      ..._0x368b3e,
      people: orderAndRelabelPersonReplacementPeople(_0x368b3e.people.filter(_0x104d11 => !set4.has(_0x104d11.id)))
    } : _0x368b3e);
    const set6 = new Set();
    _0x3a854d.forEach(_0x17da53 => _0x17da53.people.forEach(_0x2d8201 => {
      const text2 = normalizeText(_0x2d8201.sourceCharacterId);
      if (text2) {
        set6.add(text2);
      }
    }));
    const _0x13b309 = initialProject.sourceCharacters.map(_0x3e2dbe => set4.has(normalizeText(_0x3e2dbe.exemplarPersonId)) ? {
      ..._0x3e2dbe,
      exemplarShotId: "",
      exemplarPersonId: ""
    } : _0x3e2dbe);
    const _0x36e732 = _0x5a31bd({
      ...initialProject,
      shots: _0x3a854d,
      mappings: initialProject.mappings.filter(_0x1ddca8 => {
        const text2 = normalizeText(_0x1ddca8.sourceCharacterId);
        return !set5.has(text2) || set6.has(text2);
      }),
      sourceCharacters: buildPersonReplacementSourceCharacters(_0x3a854d, _0x13b309)
    }, {
      renderWorkspace: renderWorkspace
    });
    showToast(_0x264d2f.length > 1 ? "已删除 " + _0x264d2f.length + " 个人物框。" : "已删除该人物框。", "success");
    return {
      project: _0x36e732
    };
  }
  async function _0x315a8a({
    ranges = [],
    replaceTimeline = false,
    selectedShotId: _0xc6af32 = "",
    renderWorkspace = true,
    notify = true,
    revision: _0x9bb03f = 0
  } = {}) {
    const _0x3ad5f7 = personReplacementShotCutMutationCoordinator.acceptRevision(_0x9bb03f);
    const _0x1cbf6a = "shot-cut-timeline:" + _0x3ad5f7;
    const text = normalizeText(initialProject.id);
    const personReplacementShotCutRanges = normalizePersonReplacementShotCutRanges(initialProject.shots, ranges, {
      allowTimelineReplacement: replaceTimeline === true
    });
    const map2 = new Map(initialProject.shots.map(_0x1b61ca => [normalizeText(_0x1b61ca.id), _0x1b61ca]));
    const set3 = new Set(personReplacementShotCutRanges.filter(_0x1683ee => normalizeText(_0x1683ee.originShotId) && !map2.has(normalizeText(_0x1683ee.shotId))).map(_0x4e7341 => normalizeText(_0x4e7341.originShotId)));
    const _0xf06baa = personReplacementShotCutRanges.length !== initialProject.shots.length || personReplacementShotCutRanges.some(_0x4c3a82 => !map2.has(normalizeText(_0x4c3a82.shotId)));
    const _0x5c632f = personReplacementShotCutRanges.filter(_0x19d555 => {
      const _0x4aad84 = map2.get(_0x19d555.shotId) || map2.get(_0x19d555.originShotId);
      const text2 = normalizeText(_0x19d555.keyframeRef);
      const _0x129f32 = Boolean(text2 && (text2 !== normalizeText(_0x4aad84?.keyframeRef) || Math.abs(Number(_0x19d555.keyframeTimeSec) - Number(_0x4aad84?.keyframeTimeSec)) > PERSON_REPLACEMENT_CUT_EPSILON_SEC));
      const _0x12b97c = Boolean(text2 && Boolean(_0x19d555.keyframeManuallySelected) !== Boolean(_0x4aad84?.keyframeManuallySelected));
      return !_0x4aad84 || !map2.has(_0x19d555.shotId) || Math.abs(_0x19d555.startSec - Number(_0x4aad84.startTimeSec)) > PERSON_REPLACEMENT_CUT_EPSILON_SEC || Math.abs(_0x19d555.endSec - Number(_0x4aad84.endTimeSec)) > PERSON_REPLACEMENT_CUT_EPSILON_SEC || Boolean(_0x19d555.isReversed) !== Boolean(_0x4aad84.isReversed) || Boolean(_0x19d555.isReversed) !== Boolean(_0x4aad84.materializedIsReversed) || _0x129f32 || _0x12b97c;
    });
    const set4 = new Set(_0x5c632f.map(_0x491df5 => _0x491df5.shotId));
    if (!_0x5c632f.length) {
      showToast("镜头切口没有变化。", "info");
      return {
        project: _0x12e469(),
        changedShotCount: 0
      };
    }
    const map3 = new Map();
    initialProject.shots.forEach(_0x153aa7 => _0x153aa7.people.forEach(_0x45283e => {
      const text2 = normalizeText(_0x45283e.sourceCharacterId);
      if (!text2) {
        return;
      }
      const text3 = normalizeText(_0x45283e.targetCharacterId);
      const text4 = normalizeText(_0x45283e.targetAppearanceId);
      if (text3 || text4) {
        map3.set(text2, {
          targetCharacterId: text3,
          targetAppearanceId: text4
        });
      }
    }));
    set2.add(_0x1cbf6a);
    if (notify) {
      showToast("正在更新 " + set4.size + " 个相邻片段。", "info");
    }
    try {
      const _0xf8f0b5 = [];
      let _0x4e60b4 = false;
      for (let _0x4db68c = 0; _0x4db68c < personReplacementShotCutRanges.length; _0x4db68c += 1) {
        const _0x2da081 = personReplacementShotCutRanges[_0x4db68c];
        const _0x4a60a8 = map2.get(_0x2da081.shotId) || map2.get(_0x2da081.originShotId);
        const _0x5f04e1 = !map2.has(_0x2da081.shotId);
        const _0x476526 = set3.has(normalizeText(_0x2da081.originShotId || _0x2da081.shotId));
        if (!_0x4a60a8) {
          throw new Error("片段 " + (_0x2da081.shotId || _0x4db68c + 1) + " 缺少原始片段");
        }
        if (!set4.has(_0x2da081.shotId)) {
          _0xf8f0b5.push({
            ..._0x4a60a8,
            index: _0x4db68c
          });
          continue;
        }
        const _0x2a2f2e = initialProject.sources.find(_0xa854ed => _0xa854ed.id === _0x4a60a8.sourceId);
        const text2 = normalizeText(_0x4a60a8.sourceVideoRef || _0x2a2f2e?.videoRef);
        if (!text2) {
          throw new Error("片段 " + (_0x4a60a8.title || _0x4db68c + 1) + " 缺少原始视频");
        }
        const _0x1f0ff3 = [16, 24, 30].includes(Math.round(Number(_0x4a60a8.outputFps))) ? Math.round(Number(_0x4a60a8.outputFps)) : 24;
        const {
          videoRef: videoRef,
          reverseChanged: reverseChanged,
          videoRefIsCropped: videoRefIsCropped
        } = await materializePersonReplacementShotPlayback({
          currentShot: _0x4a60a8,
          range: _0x2da081,
          isNewShot: _0x5f04e1,
          sourceVideoRef: text2,
          outputFps: _0x1f0ff3,
          epsilonSec: PERSON_REPLACEMENT_CUT_EPSILON_SEC,
          enqueueMediaTask: enqueueMediaTask,
          resolveMediaRef: resolveMediaRef
        });
        const text3 = normalizeText(_0x2da081.keyframeRef);
        const _0x4a625f = Boolean(text3);
        const _0x268c36 = Number(_0x4a60a8.keyframeTimeSec);
        const _0x285f3b = Boolean(!reverseChanged && normalizeText(_0x4a60a8.keyframeRef) && (!Number.isFinite(_0x268c36) || _0x268c36 >= _0x2da081.startSec - PERSON_REPLACEMENT_CUT_EPSILON_SEC && _0x268c36 < _0x2da081.endSec + PERSON_REPLACEMENT_CUT_EPSILON_SEC));
        let _0x5783df = _0x4a625f ? text3 : _0x285f3b ? normalizeText(_0x4a60a8.keyframeRef) : "";
        if (!_0x5783df) {
          const firstFrame = await fetchFirstFrame(videoRef, {
            assetId: initialProject.id,
            nodeId: _0x2da081.shotId || _0x4a60a8.id
          });
          _0x5783df = resolveMediaRef(firstFrame);
        }
        if (!_0x5783df) {
          throw new Error("镜头切口更新后首帧提取失败");
        }
        const _0x37e68b = _0x4a625f && (text3 !== normalizeText(_0x4a60a8.keyframeRef) || Math.abs(Number(_0x2da081.keyframeTimeSec) - Number(_0x4a60a8.keyframeTimeSec)) > PERSON_REPLACEMENT_CUT_EPSILON_SEC);
        const _0x29a9c0 = {
          ..._0x4a60a8,
          id: _0x2da081.shotId,
          title: _0x5f04e1 && _0x4a60a8.title ? _0x4a60a8.title + " · " + (_0x4db68c + 1) : _0x4a60a8.title,
          index: _0x4db68c,
          startTimeSec: _0x2da081.startSec,
          endTimeSec: _0x2da081.endSec,
          durationSec: _0x2da081.endSec - _0x2da081.startSec,
          sourceVideoRef: text2,
          videoRef: videoRef,
          videoRefIsCropped: videoRefIsCropped,
          isReversed: _0x2da081.isReversed === true,
          materializedIsReversed: _0x2da081.isReversed === true,
          keyframeRef: _0x5783df,
          keyframeIndex: !_0x37e68b && _0x285f3b ? _0x4a60a8.keyframeIndex : 0,
          keyframeTimeSec: _0x4a625f ? _0x2da081.keyframeTimeSec : _0x285f3b ? _0x4a60a8.keyframeTimeSec : _0x2da081.isReversed === true ? _0x2da081.endSec : _0x2da081.startSec,
          keyframeManuallySelected: _0x4a625f ? _0x2da081.keyframeManuallySelected === true : _0x285f3b ? _0x4a60a8.keyframeManuallySelected === true : false,
          frame: _0x4a625f && _0x2da081.frame ? {
            ..._0x2da081.frame
          } : _0x4a60a8.frame,
          outputFps: _0x1f0ff3,
          materializationStatus: "succeeded",
          materializationProgress: 100,
          replacementImage: {
            results: [],
            activeIndex: 0
          },
          replacementImageRef: "",
          ...(_0x476526 ? {
            replacementVideo: {
              results: [],
              activeIndex: 0
            },
            resultVideoRef: "",
            generationStatus: "pending"
          } : {}),
          error: ""
        };
        if (!_0x37e68b && _0x285f3b) {
          _0xf8f0b5.push({
            ..._0x29a9c0,
            people: _0x4a60a8.people.map(_0x3a8553 => ({
              ..._0x3a8553
            })),
            analysisStatus: _0x4a60a8.analysisStatus,
            reviewRequired: _0x4a60a8.reviewRequired
          });
        } else {
          _0x4e60b4 = true;
          _0xf8f0b5.push(await _0x184ba1({
            ..._0x29a9c0,
            people: [],
            analysisStatus: "running",
            reviewRequired: true
          }));
        }
      }
      const _0x86d17f = _0x4e60b4 ? await _0x2b6647(_0xf8f0b5) : {
        shots: _0xf8f0b5,
        sourceCharacters: initialProject.sourceCharacters,
        analysis: initialProject.workspace.identityAnalysis
      };
      const _0x56b384 = _0x86d17f.shots.map(_0x5871e6 => ({
        ..._0x5871e6,
        people: _0x5871e6.people.map(_0x4a931f => {
          const _0x2a8117 = map3.get(normalizeText(_0x4a931f.sourceCharacterId));
          if (_0x2a8117) {
            return {
              ..._0x4a931f,
              targetCharacterId: _0x2a8117.targetCharacterId,
              targetAppearanceId: _0x2a8117.targetAppearanceId
            };
          } else {
            return _0x4a931f;
          }
        })
      }));
      const text2 = normalizeText(_0xc6af32);
      const _0x115b37 = _0x56b384.some(_0x375d8f => normalizeText(_0x375d8f.id) === text2) ? text2 : _0x56b384.some(_0x11d301 => normalizeText(_0x11d301.id) === normalizeText(initialProject.workspace.selectedShotId)) ? initialProject.workspace.selectedShotId : _0x56b384[0]?.id || "";
      if (_0x1c7532 || !personReplacementShotCutMutationCoordinator.isCurrent(_0x3ad5f7) || normalizeText(initialProject.id) !== text) {
        return {
          project: _0x12e469(),
          changedShotCount: 0,
          stale: true
        };
      }
      const _0x192b2a = {
        ...initialProject,
        shots: _0x56b384,
        sourceCharacters: buildPersonReplacementSourceCharacters(_0x56b384, _0x86d17f.sourceCharacters),
        workspace: {
          ...initialProject.workspace,
          selectedShotId: _0x115b37,
          identityAnalysis: _0x86d17f.analysis,
          imageGeneration: {
            status: "idle",
            shotId: "",
            error: ""
          },
          imageGenerationsByShotId: {},
          videoGeneration: {
            status: "idle",
            shotId: "",
            error: ""
          },
          videoGenerationsByShotId: {},
          videoPreparation: {
            status: "idle",
            progress: 0,
            error: ""
          }
        }
      };
      const _0x58841a = _0x5a31bd(_0xf06baa ? transitionPersonReplacementOutput(_0x192b2a, {
        type: PERSON_REPLACEMENT_OUTPUT_TRANSITIONS.INVALIDATE
      }) : _0x192b2a, {
        renderWorkspace: renderWorkspace
      });
      if (notify) {
        showToast("已更新 " + set4.size + " 个片段的切口。", "success");
      }
      return {
        project: _0x58841a,
        changedShotCount: set4.size
      };
    } finally {
      set2.delete(_0x1cbf6a);
    }
  }
  const personReplacementShotReverseOperation = createPersonReplacementShotReverseOperation({
    coordinator: personReplacementShotCutMutationCoordinator,
    getProject: () => initialProject,
    setProject: _0x5a31bd,
    snapshot: _0x12e469,
    showToast: showToast,
    updateShotCutRanges: _0x315a8a,
    enqueueMediaTask: enqueueMediaTask,
    resolveMediaRef: resolveMediaRef,
    isDestroyed: () => _0x1c7532
  });
  function _0x4b7a9d({
    sourceCharacterIds = []
  } = {}) {
    try {
      const _0x19193e = mergePersonReplacementSourceCharacters(initialProject, {
        sourceCharacterIds: sourceCharacterIds
      });
      const _0x4fa75e = _0x5a31bd({
        ..._0x19193e,
        sourceCharacters: buildPersonReplacementSourceCharacters(_0x19193e.shots, _0x19193e.sourceCharacters),
        workspace: {
          ..._0x19193e.workspace,
          selectedIdentityIds: []
        }
      });
      showToast("所选人物身份已合并。", "success");
      return {
        project: _0x4fa75e
      };
    } catch (error_2a27b9) {
      showToast(error_2a27b9?.message || "人物身份合并失败", "warn");
      return null;
    }
  }
  function _0x473d8e({
    sourceCharacterId: _0x44ea85,
    shotId: _0x55ea06,
    personId: _0xf382f7
  } = {}) {
    try {
      const _0x1e98f7 = splitPersonReplacementSourceCharacter(initialProject, {
        sourceCharacterId: _0x44ea85,
        occurrences: [{
          shotId: _0x55ea06,
          personId: _0xf382f7
        }],
        newSourceCharacterId: createId("source-character-manual")
      });
      const _0x2c7ba3 = _0x5a31bd({
        ..._0x1e98f7,
        sourceCharacters: buildPersonReplacementSourceCharacters(_0x1e98f7.shots, _0x1e98f7.sourceCharacters),
        workspace: {
          ..._0x1e98f7.workspace,
          selectedIdentityIds: []
        }
      });
      showToast("当前人物框已拆分为独立人物。", "success");
      return {
        project: _0x2c7ba3
      };
    } catch (error_5be81d) {
      showToast(error_5be81d?.message || "人物身份拆分失败", "warn");
      return null;
    }
  }
  function _0x2c8e63({
    sourceCharacterId: _0x2ec795,
    targetSourceCharacterId: _0x331e39,
    shotId: _0x5f4c8d,
    personId: _0x714b31,
    label: _0x3bb180,
    orientation: _0x134550,
    silent = false
  } = {}) {
    try {
      const text = normalizeText(_0x3bb180);
      const personReplacementOrientation = normalizePersonReplacementOrientation(_0x134550);
      if (!text) {
        throw new Error("请输入人物名称");
      }
      const _0x49c043 = confirmPersonReplacementSourceCharacter(initialProject, {
        sourceCharacterId: _0x2ec795,
        targetSourceCharacterId: _0x331e39,
        shotId: _0x5f4c8d,
        personId: _0x714b31,
        label: text,
        orientation: personReplacementOrientation === "unknown" ? "" : personReplacementOrientation
      });
      const _0x4c717a = _0x5a31bd({
        ..._0x49c043,
        sourceCharacters: buildPersonReplacementSourceCharacters(_0x49c043.shots, _0x49c043.sourceCharacters)
      }, {
        sync: false
      });
      if (!silent) {
        showToast("人物身份已确认。", "success");
      }
      return {
        project: _0x4c717a
      };
    } catch (error_5ee68c) {
      showToast(error_5ee68c?.message || "人物身份确认失败", "warn");
      return null;
    }
  }
  function _0x436d41({
    characterId: _0x125df3
  } = {}) {
    const text = normalizeText(_0x125df3);
    if (!text || !initialProject.characters.some(_0xce31fd => _0xce31fd.id === text)) {
      return null;
    }
    const _0x1bfda7 = initialProject.characters.filter(_0x3a549e => _0x3a549e.id !== text);
    const _0x36e2ff = Object.fromEntries(Object.entries(initialProject.workspace.assetAppearanceIndexes || {}).filter(([_0x2b5feb]) => _0x2b5feb !== text));
    const _0x57c295 = _0x5a31bd({
      ...initialProject,
      characters: _0x1bfda7,
      mappings: initialProject.mappings.filter(_0x2287cf => _0x2287cf.targetCharacterId !== text),
      shots: initialProject.shots.map(_0x53b752 => ({
        ..._0x53b752,
        people: _0x53b752.people.map(_0x56572c => _0x56572c.targetCharacterId === text ? {
          ..._0x56572c,
          targetCharacterId: "",
          targetAppearanceId: ""
        } : _0x56572c)
      })),
      workspace: {
        ...initialProject.workspace,
        selectedCharacterId: initialProject.workspace.selectedCharacterId === text ? _0x1bfda7[0]?.id || "" : initialProject.workspace.selectedCharacterId,
        selectedAssetIds: initialProject.workspace.selectedAssetIds.filter(_0x5aa52f => _0x5aa52f !== text),
        assetAppearanceIndexes: _0x36e2ff
      }
    });
    showToast("人物卡片已删除。", "success");
    return {
      project: _0x57c295
    };
  }
  function _0x29c970({
    sceneId: _0x5e8399
  } = {}) {
    const text = normalizeText(_0x5e8399);
    if (!text || !initialProject.scenes.some(_0x259fc5 => _0x259fc5.id === text)) {
      return null;
    }
    const _0x237cf4 = initialProject.scenes.filter(_0x5b4a0a => _0x5b4a0a.id !== text);
    const _0x57d7b4 = Object.fromEntries(Object.entries(initialProject.workspace.assetAppearanceIndexes || {}).filter(([_0x19e7b9]) => _0x19e7b9 !== text));
    const _0x71039b = _0x5a31bd({
      ...initialProject,
      scenes: _0x237cf4,
      shots: initialProject.shots.map(_0x53d408 => normalizeText(_0x53d408.sceneReference?.sceneId) === text ? {
        ..._0x53d408,
        sceneReference: {
          sceneId: "",
          appearanceId: ""
        }
      } : _0x53d408),
      workspace: {
        ...initialProject.workspace,
        selectedSceneId: initialProject.workspace.selectedSceneId === text ? _0x237cf4[0]?.id || "" : initialProject.workspace.selectedSceneId,
        selectedAssetIds: initialProject.workspace.selectedAssetIds.filter(_0x4be119 => _0x4be119 !== text),
        assetAppearanceIndexes: _0x57d7b4
      }
    });
    showToast("场景卡片已删除。", "success");
    return {
      project: _0x71039b
    };
  }
  function _0x4b6020({
    audioAssetId: _0x2d9dc0
  } = {}) {
    const text = normalizeText(_0x2d9dc0);
    const _0x351968 = initialProject.audioAssets.find(_0x1f1ece => _0x1f1ece.id === text);
    if (!_0x351968) {
      return null;
    }
    const text2 = normalizeText(_0x351968.sourceAssetId);
    const _0x5a7daa = Math.max(0, Math.trunc(Number(_0x351968.sourceItemIndex) || 0));
    const _0x16e144 = initialProject.audioAssets.filter(_0x7e7799 => _0x7e7799.id !== text);
    const _0x5909fb = initialProject.characters.map(_0x865418 => {
      const voiceReference = _0x865418.voiceReference;
      const _0xedfd02 = Boolean(voiceReference && (normalizeText(voiceReference.libraryAssetId) === text || text2 && normalizeText(voiceReference.sourceAssetId) === text2 && Math.max(0, Math.trunc(Number(voiceReference.sourceItemIndex) || 0)) === _0x5a7daa));
      if (_0xedfd02) {
        return {
          ..._0x865418,
          voiceReference: null,
          voiceRef: ""
        };
      } else {
        return _0x865418;
      }
    });
    const _0xcf04ac = _0x5a31bd({
      ...initialProject,
      audioAssets: _0x16e144,
      characters: _0x5909fb,
      workspace: {
        ...initialProject.workspace,
        selectedAudioAssetId: initialProject.workspace.selectedAudioAssetId === text ? _0x16e144[0]?.id || "" : initialProject.workspace.selectedAudioAssetId
      }
    });
    showToast("项目音频已移除。", "success");
    return {
      project: _0xcf04ac
    };
  }
  async function _0x4bb6a4(_0x46c982 = [], _0x2cbdf2 = "character") {
    const _0x1b9579 = (Array.isArray(_0x46c982) ? _0x46c982 : [_0x46c982]).filter(Boolean);
    if (!_0x1b9579.length || typeof _0x1ada41 !== "function") {
      return null;
    }
    const text = normalizeText(initialProject.id);
    const _0x4b13ea = [];
    for (const _0x2ae75c of _0x1b9579) {
      const _0x2229e1 = await _0x1ada41(_0x2ae75c, initialProject.id);
      const mediaRef = resolveMediaRef(_0x2229e1);
      if (!mediaRef) {
        throw new Error("素材图片保存结果缺少可用地址");
      }
      if (normalizeText(initialProject.id) !== text) {
        return null;
      }
      _0x4b13ea.push({
        file: _0x2ae75c,
        imageRef: mediaRef
      });
    }
    const _0x5d7876 = _0x2cbdf2 === "scene";
    const _0x596d50 = _0x5d7876 ? "scenes" : "characters";
    const _0x14a469 = Array.isArray(initialProject[_0x596d50]) ? initialProject[_0x596d50] : [];
    const set3 = new Set(_0x14a469.map(_0x6ca6d2 => _0x6ca6d2.id));
    const _0x4086cb = _0x4b13ea.map(({
      file: _0x382286,
      imageRef: _0x37632f
    }, _0x5ba05c) => {
      const _0x5d0f77 = _0x14a469.length + _0x5ba05c + 1;
      let _0x1ae17b = _0x5d0f77;
      const _0xe0d922 = _0x5d7876 ? "target-scene" : "target";
      while (set3.has(_0xe0d922 + "-" + _0x1ae17b)) {
        _0x1ae17b += 1;
      }
      const _0x230923 = _0xe0d922 + "-" + _0x1ae17b;
      const _0x26494c = _0x230923 + "-appearance-1";
      set3.add(_0x230923);
      const _0x1519ef = _0x5d7876 ? "场景" : "人物";
      const _0x298523 = _0x5d7876 ? "目标场景 " + _0x5d0f77 : "目标人物 " + _0x5d0f77;
      const _0x2c2d94 = {
        id: _0x230923,
        kind: _0x2cbdf2,
        role: _0x1519ef,
        name: createUploadedAssetName(_0x382286.name, _0x298523),
        appearances: [{
          id: _0x26494c,
          name: _0x5d7876 ? "场景图" : "基础形象",
          imageUrl: _0x37632f,
          prompt: "",
          occurrences: "当前项目"
        }],
        baseAppearanceId: _0x26494c,
        description: ""
      };
      if (!_0x5d7876) {
        _0x2c2d94.voiceReference = null;
      }
      return _0x2c2d94;
    });
    const _0xd7bceb = _0x4086cb.at(-1);
    return {
      project: _0x5a31bd({
        ...initialProject,
        [_0x596d50]: [..._0x14a469, ..._0x4086cb],
        workspace: {
          ...initialProject.workspace,
          ...(_0x5d7876 ? {
            selectedSceneId: _0xd7bceb?.id || initialProject.workspace.selectedSceneId
          } : {
            selectedCharacterId: _0xd7bceb?.id || initialProject.workspace.selectedCharacterId
          })
        }
      })
    };
  }
  function _0x5e076e(_0x1c41e1 = []) {
    return _0x4bb6a4(_0x1c41e1, "character");
  }
  function _0x43510e(_0x2307ea = []) {
    return _0x4bb6a4(_0x2307ea, "scene");
  }
  async function _0x438791(_0x1d0119 = []) {
    const _0x4b6333 = (Array.isArray(_0x1d0119) ? _0x1d0119 : [_0x1d0119]).filter(Boolean);
    if (!_0x4b6333.length || typeof _0x1ada41 !== "function") {
      return null;
    }
    if (typeof saveAssetPackageItem !== "function") {
      throw new Error("总素材服务尚未初始化。");
    }
    const text = normalizeText(initialProject.id);
    const _0x4c9fe5 = [];
    const _0x40cc8b = [];
    for (const _0x1ff2d0 of _0x4b6333) {
      const _0x1c1846 = await _0x1ada41(_0x1ff2d0, text);
      const mediaRef = resolveMediaRef(_0x1c1846);
      if (!mediaRef) {
        throw new Error("音频保存结果缺少可用地址");
      }
      if (normalizeText(initialProject.id) !== text) {
        return null;
      }
      const id = createId("person-replacement-audio");
      const uploadedAssetName = createUploadedAssetName(_0x1ff2d0.name, "未命名音频");
      const _0x5da54c = await saveAssetPackageItem({
        packageKey: "person-replacement-audio:" + text,
        packageName: (normalizeText(initialProject.title) || "未命名人物替换项目") + " · 音频素材",
        category: "替换工作室",
        itemKey: id,
        itemName: uploadedAssetName,
        audio: {
          ...(_0x1c1846 && typeof _0x1c1846 === "object" ? _0x1c1846 : {}),
          audioUrl: mediaRef
        },
        metadata: {
          sourceKind: "person-replacement-workspace",
          sourceProjectId: text
        },
        itemMetadata: {
          sourceKind: "person-replacement-workspace",
          sourceProjectId: text,
          sourceAudioId: id
        }
      });
      if (normalizeText(initialProject.id) !== text) {
        return null;
      }
      const text2 = normalizeText(_0x5da54c?.assetId);
      const _0x40fdd8 = Math.max(0, Math.trunc(Number(_0x5da54c?.itemIndex) || 0));
      if (text2) {
        _0x4c9fe5.push({
          assetId: text2,
          itemIndex: _0x40fdd8
        });
        _0x40cc8b.push({
          assetId: text2,
          itemIndex: _0x40fdd8,
          type: "audio",
          assetName: (normalizeText(initialProject.title) || "未命名人物替换项目") + " · 音频素材",
          name: uploadedAssetName,
          savedName: uploadedAssetName,
          url: mediaRef,
          durationSec: Math.max(0, Number(_0x1c1846?.durationSec) || 0),
          waveformLocalPath: normalizeText(_0x1c1846?.waveformLocalPath),
          waveformUrl: normalizeText(_0x1c1846?.waveformUrl)
        });
      }
    }
    const _0x17610b = _0x1c6393({
      assetRefs: _0x4c9fe5,
      targetKind: "audio",
      notify: false,
      sourceAssets: _0x40cc8b
    });
    const _0x33d8da = _0x5a31bd({
      ...initialProject,
      workspace: {
        ...initialProject.workspace,
        characterAssetTab: "audio",
        assetSelectionMode: false,
        selectedAssetIds: []
      }
    });
    showToast(_0x4b6333.length > 1 ? "已上传 " + _0x4b6333.length + " 个音频素材。" : "音频素材已上传。", "success");
    return {
      ..._0x17610b,
      project: _0x33d8da
    };
  }
  function _0x1c6393({
    assetRefs = [],
    targetKind = "character",
    notify = true,
    sourceAssets = null
  } = {}) {
    const _0x1345e8 = ["character", "scene", "audio"].includes(targetKind) ? targetKind : "character";
    const _0x541857 = _0x1345e8 === "scene" ? "scenes" : _0x1345e8 === "audio" ? "audioAssets" : "characters";
    const _0x466c88 = Array.isArray(initialProject[_0x541857]) ? initialProject[_0x541857] : [];
    const _0x51af72 = _0x1345e8 === "scene" ? "场景" : _0x1345e8 === "audio" ? "音频" : "人物";
    const set3 = new Set((Array.isArray(assetRefs) ? assetRefs : []).map(_0x405a36 => normalizeText(_0x405a36?.assetId || _0x405a36?.sourceAssetId) + ":" + Math.max(0, Math.trunc(Number(_0x405a36?.itemIndex ?? _0x405a36?.sourceItemIndex) || 0))));
    const map2 = new Map(_0x466c88.filter(_0x4f3a8e => normalizeText(_0x4f3a8e?.sourceOrigin) === "library").map(_0x5ebd5d => [normalizeText(_0x5ebd5d.sourceAssetId) + ":" + Math.max(0, Math.trunc(Number(_0x5ebd5d.sourceItemIndex) || 0)), _0x5ebd5d]));
    const _0x30da5d = [];
    const _0x397291 = [];
    const set4 = new Set(_0x466c88.map(_0x49b666 => _0x49b666.id));
    const _0x49af98 = Array.isArray(sourceAssets) ? sourceAssets : _0xe6501d();
    _0x49af98.forEach(asset => {
      const text = normalizeText(asset?.assetId || asset?.sourceAssetId);
      const _0xb64a9f = Math.max(0, Math.trunc(Number(asset?.itemIndex ?? asset?.sourceItemIndex) || 0));
      const _0x3921e3 = text + ":" + _0xb64a9f;
      if (!set3.has(_0x3921e3)) {
        return;
      }
      const _0x2161db = map2.get(_0x3921e3);
      if (_0x2161db) {
        _0x397291.push(_0x2161db.id);
        return;
      }
      const _0x184551 = normalizeText(asset?.type || asset?.mediaKind).toLowerCase();
      const text2 = _0x1345e8 === "audio" ? normalizeText(asset?.url || asset?.sourceUrl || asset?.audioUrl) : normalizeText(asset?.url || asset?.sourceUrl || asset?.imageUrl);
      const _0x158162 = _0x1345e8 === "audio" ? "audio" : "image";
      if (_0x184551 !== _0x158162 || !text2) {
        return;
      }
      let _0x4f5561 = _0x466c88.length + _0x30da5d.length + 1;
      const _0xfff63d = _0x1345e8 === "scene" ? "target-scene" : _0x1345e8 === "audio" ? "project-audio" : "target";
      while (set4.has(_0xfff63d + "-" + _0x4f5561)) {
        _0x4f5561 += 1;
      }
      const _0x29a920 = _0xfff63d + "-" + _0x4f5561;
      const uploadedAssetName = createUploadedAssetName(asset.name || asset.assetName, "");
      const _0x444c63 = _0x1345e8 === "audio" ? createUploadedAssetName(getPersonReplacementAudioSavedName(asset), "") : "";
      set4.add(_0x29a920);
      let _0x3c29c8;
      if (_0x1345e8 === "audio") {
        _0x3c29c8 = {
          id: _0x29a920,
          kind: "audio",
          mediaKind: "audio",
          role: "音频素材",
          name: _0x444c63 || "音频 " + _0x4f5561,
          savedName: _0x444c63 || "音频 " + _0x4f5561,
          assetName: normalizeText(asset.assetName) || uploadedAssetName || "音频 " + _0x4f5561,
          sourceOrigin: "library",
          sourceAssetId: text,
          sourceItemIndex: _0xb64a9f,
          sourceUrl: text2,
          audioUrl: text2,
          waveformLocalPath: normalizeText(asset.waveformLocalPath),
          waveformUrl: normalizeText(asset.waveformUrl),
          durationSec: Math.max(0, Number(asset.durationSec) || 0),
          occurrences: "当前项目",
          description: "",
          isLibraryAsset: false
        };
      } else {
        const _0x23ad89 = _0x29a920 + "-appearance-1";
        _0x3c29c8 = {
          id: _0x29a920,
          kind: _0x1345e8,
          role: _0x51af72,
          name: uploadedAssetName || "目标" + _0x51af72 + " " + _0x4f5561,
          sourceOrigin: "library",
          sourceAssetId: text,
          sourceItemIndex: _0xb64a9f,
          appearances: [{
            id: _0x23ad89,
            name: _0x1345e8 === "scene" ? "场景图" : "基础形象",
            imageUrl: text2,
            prompt: "",
            occurrences: "总素材"
          }],
          baseAppearanceId: _0x23ad89,
          ...(_0x1345e8 === "character" ? {
            voiceReference: null
          } : {}),
          description: ""
        };
      }
      _0x30da5d.push(_0x3c29c8);
      map2.set(_0x3921e3, _0x3c29c8);
    });
    const _0x4142ed = [..._0x397291, ..._0x30da5d.map(_0x4709b4 => _0x4709b4.id)];
    if (!_0x4142ed.length) {
      if (notify) {
        showToast(_0x1345e8 === "audio" ? "请选择总素材中的音频后再加入项目。" : "请选择总素材中的图片后再加入" + _0x51af72 + "。", "warn");
      }
      return {
        project: _0x12e469(),
        addedCount: 0,
        existingCount: 0
      };
    }
    _0x5a31bd({
      ...initialProject,
      [_0x541857]: [..._0x466c88, ..._0x30da5d],
      workspace: {
        ...initialProject.workspace,
        ...(_0x1345e8 === "scene" ? {
          selectedSceneId: _0x4142ed.at(-1)
        } : _0x1345e8 === "audio" ? {
          selectedAudioAssetId: _0x4142ed.at(-1)
        } : {
          selectedCharacterId: _0x4142ed.at(-1)
        }),
        assetSelectionMode: false,
        selectedAssetIds: []
      }
    }, {
      sync: false
    });
    if (notify && _0x30da5d.length) {
      showToast("已将 " + _0x30da5d.length + " 项总素材加入" + _0x51af72 + "。", "success");
    } else if (notify) {
      showToast(_0x1345e8 === "audio" ? "所选音频已在当前项目中。" : "所选图片已在" + _0x51af72 + "素材中。", "info");
    }
    return {
      project: _0x12e469(),
      addedCount: _0x30da5d.length,
      existingCount: _0x397291.length
    };
  }
  function _0x217552(_0xc13a87 = {}) {
    return _0x1c6393({
      ..._0xc13a87,
      targetKind: "character"
    });
  }
  async function _0x2a572f(_0x4a8314, _0x4df8ae = {}) {
    if (!_0x4a8314 || typeof _0x1ada41 !== "function") {
      return null;
    }
    const _0x27c800 = await _0x1ada41(_0x4a8314, initialProject.id);
    const mediaRef = resolveMediaRef(_0x27c800);
    if (!mediaRef) {
      throw new Error("人物形象保存结果缺少可用地址");
    }
    const _0x41cf8b = initialProject.characters.map(_0x3f5137 => _0x3f5137.id === _0x4df8ae.characterId ? {
      ..._0x3f5137,
      appearances: _0x3f5137.appearances.map(_0x1a1528 => _0x1a1528.id === _0x4df8ae.appearanceId ? {
        ..._0x1a1528,
        imageUrl: mediaRef,
        generationStatus: "succeeded",
        error: ""
      } : _0x1a1528)
    } : _0x3f5137);
    return {
      project: _0x5a31bd({
        ...initialProject,
        characters: _0x41cf8b
      })
    };
  }
  async function _0x3f72f3(_0x2642fe, _0x5c95a7 = {}) {
    if (!_0x2642fe || typeof _0x1ada41 !== "function") {
      return null;
    }
    const text = normalizeText(_0x5c95a7.shotId);
    const _0x426b3e = initialProject.shots.find(_0x597daf => _0x597daf.id === text);
    if (!_0x426b3e) {
      throw new Error("当前片段不可用");
    }
    const id = initialProject.id;
    const personReplacementImageGenerationMappingRevision = createPersonReplacementImageGenerationMappingRevision({
      project: initialProject,
      shot: _0x426b3e
    });
    const _0x1a8312 = await _0x1ada41(_0x2642fe, id);
    const mediaRef = resolveMediaRef(_0x1a8312);
    if (!mediaRef) {
      throw new Error("替换图片保存结果缺少可用地址");
    }
    const _0x2df78a = _0x524bb8.acceptUploadedResult({
      shotId: text,
      imageRef: mediaRef,
      fileName: normalizeText(_0x2642fe.name),
      createdAt: nowIso(),
      expectedProjectId: id,
      expectedShotRevision: personReplacementImageGenerationMappingRevision
    });
    if (!_0x2df78a) {
      return null;
    }
    showToast("替换图片已加入当前片段。", "success");
    return {
      project: _0x2df78a
    };
  }
  async function _0x3467b7(_0xf7f52f, _0x15ccfe = {}) {
    return uploadPersonReplacementVideoResult({
      file: _0xf7f52f,
      context: _0x15ccfe,
      project: initialProject,
      uploadFile: _0x1ada41,
      prepareUploadedVideoAsset: prepareUploadedVideoAsset,
      videoTaskRuntime: _0x38250f,
      now: nowIso,
      showToast: showToast
    });
  }
  function _0x4e89a9({
    shotId = "",
    slotId = "",
    input = null
  } = {}) {
    const text = normalizeText(shotId);
    const text2 = normalizeText(slotId);
    const _0xc22839 = initialProject.shots.find(_0x489b77 => _0x489b77.id === text);
    if (!_0xc22839 || !text2) {
      return null;
    }
    const _0x342701 = {
      ...(_0xc22839.replacementVideoInputsBySlot || {})
    };
    if (input) {
      _0x342701[text2] = input;
    } else {
      delete _0x342701[text2];
    }
    const _0x5aff63 = {
      ...initialProject,
      shots: initialProject.shots.map(_0x14b7a6 => _0x14b7a6.id === text ? {
        ..._0x14b7a6,
        replacementVideoInputsBySlot: _0x342701,
        error: ""
      } : _0x14b7a6),
      workspace: {
        ...updatePersonReplacementVideoGenerationState(initialProject.workspace, {
          status: "idle",
          shotId: text,
          error: ""
        }),
        selectedShotId: text
      }
    };
    return _0x5a31bd(_0x5aff63, {
      renderWorkspace: false
    });
  }
  async function _0x445894(_0x2393df, _0x20035a = {}) {
    if (!_0x2393df || typeof _0x1ada41 !== "function") {
      return null;
    }
    try {
      const text = normalizeText(_0x20035a.shotId);
      const text2 = normalizeText(_0x20035a.slotId);
      const _0x18ebe2 = initialProject.shots.find(_0x2bf819 => _0x2bf819.id === text);
      if (!_0x18ebe2) {
        throw new Error("当前片段不可用");
      }
      const personReplacementVideoSlotState = resolvePersonReplacementVideoSlotState(initialProject, _0x18ebe2);
      if (normalizeText(_0x20035a.modelId) && normalizeText(_0x20035a.modelId) !== personReplacementVideoSlotState.modelId) {
        throw new Error("视频模型已经切换，请重新选择入参槽");
      }
      if (personReplacementVideoSlotState.readOnlySlots.includes(text2)) {
        throw new Error("源视频和当前参考图由所选片段自动提供");
      }
      const text3 = normalizeText(personReplacementVideoSlotState.fixedInputConfig?.slotKindById?.[text2]);
      if (!text3) {
        throw new Error("当前模型没有这个入参槽");
      }
      const _0x5b8e2a = normalizeText(_0x2393df.type).toLowerCase();
      const _0x6193b1 = normalizeText(_0x2393df.name).toLowerCase();
      const _0x3f1bfe = _0x5b8e2a.startsWith("image/") || /\.(?:avif|bmp|gif|jpe?g|png|webp)$/i.test(_0x6193b1) ? "image" : _0x5b8e2a.startsWith("video/") || /\.(?:avi|m4v|mkv|mov|mp4|webm)$/i.test(_0x6193b1) ? "video" : "";
      if (_0x3f1bfe !== text3) {
        throw new Error(text3 === "video" ? "请选择视频文件" : "请选择图片文件");
      }
      const _0x4766ff = await _0x1ada41(_0x2393df, initialProject.id);
      const mediaRef = resolveMediaRef(_0x4766ff);
      if (!mediaRef) {
        throw new Error("视频模型入参保存结果缺少可用地址");
      }
      const _0x2039c5 = _0x4e89a9({
        shotId: text,
        slotId: text2,
        input: {
          kind: text3,
          url: mediaRef,
          modelId: personReplacementVideoSlotState.modelId,
          fileName: normalizeText(_0x2393df.name),
          mimeType: normalizeText(_0x2393df.type),
          thumbUrl: resolveVideoThumbnailRef(_0x4766ff)
        }
      });
      showToast((personReplacementVideoSlotState.fixedInputConfig?.slotById?.[text2]?.label || "模型入参") + "已接入。", "success");
      if (_0x2039c5) {
        return {
          project: _0x2039c5
        };
      } else {
        return null;
      }
    } catch (error_348c34) {
      showToast(error_348c34?.message || "视频模型入参上传失败", "error");
      return null;
    }
  }
  function _0x2c3ed4(_0x536fae = {}) {
    const text = normalizeText(_0x536fae.shotId);
    const text2 = normalizeText(_0x536fae.slotId);
    const _0xae1ca1 = initialProject.shots.find(_0x27f2ac => _0x27f2ac.id === text);
    if (!_0xae1ca1 || !_0xae1ca1.replacementVideoInputsBySlot?.[text2]) {
      return null;
    }
    const _0x5ef2e7 = _0x4e89a9({
      shotId: text,
      slotId: text2,
      input: null
    });
    if (_0x5ef2e7) {
      return {
        project: _0x5ef2e7
      };
    } else {
      return null;
    }
  }
  async function _0x55e9ac(_0x589f26, _0x381611 = {}) {
    if (!_0x589f26 || typeof _0x1ada41 !== "function") {
      return null;
    }
    const _0x266bc9 = await _0x1ada41(_0x589f26, initialProject.id);
    const mediaRef = resolveMediaRef(_0x266bc9);
    if (!mediaRef) {
      throw new Error("关键帧保存结果缺少可用地址");
    }
    return {
      keyframeRef: mediaRef,
      keyframeTimeSec: Number(_0x381611.keyframeTimeSec) || 0,
      frame: _0x381611.frame && typeof _0x381611.frame === "object" ? {
        ..._0x381611.frame
      } : {}
    };
  }
  async function _0x41af99(_0x1e378d, _0x1d44f7 = {}) {
    if (!_0x1e378d || typeof _0x1ada41 !== "function") {
      return null;
    }
    const _0x33ba6b = await _0x1ada41(_0x1e378d, initialProject.id);
    const mediaRef = resolveMediaRef(_0x33ba6b);
    if (!mediaRef) {
      throw new Error("声音保存结果缺少可用地址");
    }
    const _0x9df238 = initialProject.characters.map(_0x294b69 => _0x294b69.id === _0x1d44f7.characterId ? {
      ..._0x294b69,
      voiceRef: mediaRef,
      voiceReference: {
        audioUrl: resolveMediaUrl(mediaRef),
        localPath: normalizeLocalPath(mediaRef) || mediaRef,
        fileName: normalizeText(_0x1e378d.name) || "上传声音",
        source: "upload",
        updatedAt: Date.now()
      }
    } : _0x294b69);
    return {
      project: _0x5a31bd({
        ...initialProject,
        characters: _0x9df238
      })
    };
  }
  function _0x11c189(_0x4b079a = {}) {
    const text = normalizeText(_0x4b079a.characterId);
    const _0x13d601 = _0x4b079a.asset && typeof _0x4b079a.asset === "object" ? _0x4b079a.asset : {};
    const _0x3f95cc = initialProject.characters.find(_0x83d7ba => _0x83d7ba.id === text);
    if (!_0x3f95cc) {
      showToast("要添加声音的人设不存在。", "warn");
      return null;
    }
    if (normalizeText(_0x13d601.mediaKind || _0x13d601.type).toLowerCase() !== "audio") {
      showToast("请选择音频素材。", "warn");
      return null;
    }
    const personReplacementLibraryAudioRef = getPersonReplacementLibraryAudioRef(_0x13d601);
    if (!personReplacementLibraryAudioRef) {
      showToast("所选音频缺少可用地址。", "warn");
      return null;
    }
    const localPath = normalizeLocalPath(personReplacementLibraryAudioRef);
    const personReplacementLibraryVoiceReference = buildPersonReplacementLibraryVoiceReference(_0x13d601, {
      audioUrl: resolveMediaUrl(personReplacementLibraryAudioRef),
      localPath: localPath
    });
    const _0x301776 = initialProject.characters.map(_0x18e147 => _0x18e147.id === text ? {
      ..._0x18e147,
      voiceRef: localPath || personReplacementLibraryAudioRef,
      voiceReference: personReplacementLibraryVoiceReference
    } : _0x18e147);
    const _0xd61fe0 = _0x5a31bd({
      ...initialProject,
      characters: _0x301776
    });
    showToast("已为「" + _0x3f95cc.name + "」添加声音。", "success");
    return {
      project: _0xd61fe0
    };
  }
  async function _0xf54942(payload = {}) {
    const _0x1fb636 = initialProject.characters.find(_0x5c8f1e => _0x5c8f1e.id === payload.characterId);
    if (!_0x1fb636) {
      return null;
    }
    const text = normalizeText(payload.prompt || _0x1fb636.description);
    const text2 = normalizeText(payload.promptPresetId) || normalizeText(initialProject.workspace.assetPromptPresetId);
    const personReplacementCharacterAssetPromptPreset = applyPersonReplacementCharacterAssetPromptPreset(text2, text);
    const personReplacementCharacterBaseImageRef = getPersonReplacementCharacterBaseImageRef(_0x1fb636);
    if (!personReplacementCharacterBaseImageRef) {
      showToast("请先上传人物基础形象。", "warn");
      return null;
    }
    if (!personReplacementCharacterAssetPromptPreset) {
      showToast("请先填写新形象提示词。", "warn");
      return null;
    }
    const characterAssetImageGenerationPayload = buildCharacterAssetImageGenerationPayload({
      prompt: personReplacementCharacterAssetPromptPreset,
      modelId: payload.modelId || initialProject.settings.characterImageModelId,
      provider: payload.provider || initialProject.settings.characterImageProvider,
      providerProfileId: payload.providerProfileId || initialProject.settings.characterImageProviderProfileId,
      generationParams: payload.generationParams || initialProject.settings.characterImageGenerationParams,
      referenceImageUrls: [personReplacementCharacterBaseImageRef]
    });
    if (payload.preview === true) {
      return {
        payload: characterAssetImageGenerationPayload
      };
    }
    if (typeof _0x311137 !== "function") {
      showToast("图像生成服务尚未初始化。", "error");
      return null;
    }
    const _0x24dccb = initialProject.id + ":" + _0x1fb636.id;
    if (set.has(_0x24dccb)) {
      return null;
    }
    set.add(_0x24dccb);
    const _0x3e002d = _0x1fb636.appearances.length + 1;
    const _0x40aebe = _0x1fb636.id + "-appearance-" + _0x3e002d + "-" + Date.now();
    const _0x1fa391 = {
      id: _0x40aebe,
      name: resolveGeneratedPersonReplacementAppearanceName(text2, _0x3e002d),
      imageUrl: "",
      prompt: text,
      promptPresetId: text2,
      occurrences: "当前项目",
      generationStatus: "running",
      error: ""
    };
    _0x5a31bd({
      ...initialProject,
      characters: initialProject.characters.map(_0x5a12c3 => _0x5a12c3.id === _0x1fb636.id ? {
        ..._0x5a12c3,
        appearances: [..._0x5a12c3.appearances, _0x1fa391]
      } : _0x5a12c3),
      workspace: {
        ...initialProject.workspace,
        assetAppearanceIndexes: {
          ...initialProject.workspace.assetAppearanceIndexes,
          [_0x1fb636.id]: _0x3e002d - 1
        },
        generatingAppearanceKeys: [...initialProject.workspace.generatingAppearanceKeys, _0x1fb636.id + ":" + _0x40aebe]
      }
    });
    try {
      const _0x502c10 = await _0x311137(characterAssetImageGenerationPayload);
      const firstSuccessfulImageRef = getFirstSuccessfulImageRef(_0x502c10);
      const _0x2490ae = initialProject.characters.map(_0x29cb0f => _0x29cb0f.id === _0x1fb636.id ? {
        ..._0x29cb0f,
        appearances: _0x29cb0f.appearances.map(_0x534b73 => _0x534b73.id === _0x40aebe ? {
          ..._0x534b73,
          imageUrl: firstSuccessfulImageRef,
          generationStatus: "succeeded",
          error: ""
        } : _0x534b73)
      } : _0x29cb0f);
      const _0x40626f = _0x5a31bd({
        ...initialProject,
        characters: _0x2490ae,
        workspace: {
          ...initialProject.workspace,
          generatingAppearanceKeys: initialProject.workspace.generatingAppearanceKeys.filter(_0x196b3b => _0x196b3b !== _0x1fb636.id + ":" + _0x40aebe)
        }
      });
      if (payload.notifyCompletion === false) {
        showToast("已新增" + _0x1fa391.name + "。", "success");
      }
      if (payload.notifyCompletion !== false) {
        _0x5bca43({
          kind: "asset",
          mediaRef: firstSuccessfulImageRef
        });
      }
      return {
        project: _0x40626f,
        ok: true,
        characterId: _0x1fb636.id
      };
    } catch (error_54130) {
      const message = error_54130?.getUserMessage?.() || error_54130?.message || "人物形象生成失败";
      const _0x947842 = initialProject.characters.map(_0x1cb158 => _0x1cb158.id === _0x1fb636.id ? {
        ..._0x1cb158,
        appearances: _0x1cb158.appearances.map(_0x147922 => _0x147922.id === _0x40aebe ? {
          ..._0x147922,
          generationStatus: "failed",
          error: message
        } : _0x147922)
      } : _0x1cb158);
      const _0x5c73e5 = _0x5a31bd({
        ...initialProject,
        characters: _0x947842,
        workspace: {
          ...initialProject.workspace,
          generatingAppearanceKeys: initialProject.workspace.generatingAppearanceKeys.filter(_0x19ca5a => _0x19ca5a !== _0x1fb636.id + ":" + _0x40aebe)
        }
      });
      showToast(message, "error");
      return {
        project: _0x5c73e5,
        ok: false,
        characterId: _0x1fb636.id,
        error: message
      };
    } finally {
      set.delete(_0x24dccb);
    }
  }
  const _0x210b95 = (_0x4be62c = {}) => _0x524bb8.generate(_0x4be62c);
  const _0x2198a8 = (_0xbf142f = {}) => _0x524bb8.cancel(_0xbf142f);
  const personReplacementVideoPreparationRunner = createPersonReplacementVideoPreparationRunner({
    getProject: () => initialProject,
    getProjectById: _0x2fd56d,
    setProject: _0x5a31bd,
    setProjectById: _0x10aa36,
    isDestroyed: () => _0x1c7532,
    waitForActiveReverse: _0x3ebd00 => personReplacementShotCutMutationCoordinator.waitForActiveReverse(_0x3ebd00),
    fetchVideoMeta: fetchVideoMeta,
    resolveDurationSec: resolveDurationSec,
    enqueueMediaTask: enqueueMediaTask,
    resolveMediaRef: resolveMediaRef,
    showToast: showToast
  });
  _0x38250f = createPersonReplacementVideoTaskRuntime({
    getProject: () => initialProject,
    getProjectById: _0x2fd56d,
    setProject: _0x5a31bd,
    setProjectById: _0x10aa36,
    runPreparation: personReplacementVideoPreparationRunner,
    generateReplacementVideo: _0x3403ce,
    resolveInstallId: _0x331565,
    persistNow: _0x57a6c0,
    showToast: showToast,
    notifyGenerationCompleted: _0x5bca43,
    now: nowIso,
    createId: () => createId("replacement-video-request")
  });
  function _0x174c74(_0x17ade8 = {}) {
    return _0x38250f.prepare(_0x17ade8);
  }
  function _0x360a90(_0xa24ea7 = {}) {
    return _0x38250f.generate(_0xa24ea7);
  }
  function _0x18e154(_0x37b754 = {}) {
    return _0x38250f.cancel(_0x37b754);
  }
  _0x742181 = createPersonReplacementVoiceSeparationRuntime({
    getProject: () => initialProject,
    setProject: _0x5a31bd,
    persistNow: _0x57a6c0,
    showToast: showToast,
    now: nowIso,
    createId: () => createId("replacement-voice-separation"),
    onStateChange: ({
      sourceId: _0x45c7ca,
      state: _0x3e9426
    }) => {
      _0x21af85?.refreshVoiceSources?.({
        sourceId: _0x45c7ca,
        remountVoiceStudio: _0x3e9426?.status === "succeeded"
      });
    }
  });
  const personReplacementOutputCoordinator = createPersonReplacementOutputCoordinator({
    documentObject: documentObject,
    windowObject: windowObject,
    projectSession: replacementStudioProjectSession,
    getWorkspace: () => _0x21af85,
    prepareVideoReplacementShots: _0x174c74,
    createVoicePanel: createVoicePanel,
    enqueueMediaTask: enqueueMediaTask,
    playCompletion: playCompletion,
    showCompletionNotification: showCompletionNotification,
    saveMedia: saveMedia,
    saveMediaFiles: saveMediaFiles,
    createOutputCanvas: createOutputCanvas,
    onRequestClose: onRequestClose,
    showToast: showToast
  });
  const _0x1a6e7c = PERSON_REPLACEMENT_WORKSPACE_INTENTS;
  const personReplacementWorkspaceIntentPort = createPersonReplacementWorkspaceIntentPort({
    handlers: {
      [_0x1a6e7c.GET_PROMPT_ENHANCEMENT_MODEL]: (..._0x32f0b2) => promptEnhancement.getPromptEnhancementModel?.(..._0x32f0b2) || {},
      [_0x1a6e7c.LIST_LIBRARY_ASSETS]: _0xe6501d,
      [_0x1a6e7c.SELECT_SOURCE_VIDEOS]: _0x30aa56,
      [_0x1a6e7c.SELECT_SOURCE_VIDEO]: _0x4ba78e => _0x30aa56([_0x4ba78e]),
      [_0x1a6e7c.REMOVE_SOURCE]: _0x4173a8,
      [_0x1a6e7c.PROCESS_SOURCES]: _0xe6ea10,
      [_0x1a6e7c.ADD_LIBRARY_ASSETS_TO_PROJECT]: _0x1c6393,
      [_0x1a6e7c.ADD_LIBRARY_ASSETS_TO_CHARACTERS]: _0x217552,
      [_0x1a6e7c.ADD_ASSET_APPEARANCE_TO_LIBRARY]: personReplacementAppearanceAssetLibraryOperation,
      [_0x1a6e7c.SELECT_NEW_CHARACTER_IMAGES]: _0x5e076e,
      [_0x1a6e7c.SELECT_NEW_CHARACTER_IMAGE]: _0x2d8884 => _0x5e076e([_0x2d8884]),
      [_0x1a6e7c.SELECT_NEW_SCENE_IMAGES]: _0x43510e,
      [_0x1a6e7c.SELECT_NEW_AUDIO_FILES]: _0x438791,
      [_0x1a6e7c.SELECT_CHARACTER_REFERENCE]: _0x2a572f,
      [_0x1a6e7c.SELECT_REPLACEMENT_IMAGE]: _0x3f72f3,
      [_0x1a6e7c.SELECT_REPLACEMENT_VIDEO_RESULT]: _0x3467b7,
      [_0x1a6e7c.SELECT_REPLACEMENT_VIDEO_INPUT]: _0x445894,
      [_0x1a6e7c.REMOVE_REPLACEMENT_VIDEO_INPUT]: _0x2c3ed4,
      [_0x1a6e7c.SELECT_SHOT_KEYFRAME]: _0x55e9ac,
      [_0x1a6e7c.SELECT_CHARACTER_VOICE]: _0x41af99,
      [_0x1a6e7c.SELECT_CHARACTER_VOICE_LIBRARY]: _0x11c189,
      [_0x1a6e7c.DELETE_CHARACTER]: _0x436d41,
      [_0x1a6e7c.DELETE_SCENE]: _0x29c970,
      [_0x1a6e7c.DELETE_AUDIO_ASSET]: _0x4b6020,
      [_0x1a6e7c.DOWNLOAD_IMAGE]: personReplacementOutputCoordinator.downloadImage,
      [_0x1a6e7c.DOWNLOAD_VIDEO]: personReplacementOutputCoordinator.downloadVideo,
      [_0x1a6e7c.PREVIEW_GENERATION]: async _0x3d38b8 => {
        if (globalThis.window?.DEV_MODE !== true) {
          throw new Error("仅开发者模式可调试请求");
        }
        if (_0x3d38b8.kind === "asset") {
          return _0xf54942({
            ..._0x3d38b8,
            preview: true
          });
        }
        if (_0x3d38b8.kind === "image") {
          return _0x524bb8.preview(_0x3d38b8);
        }
        const _0x3edd96 = _0x2fd56d(_0x3d38b8.projectId) || initialProject;
        const _0xb3038a = _0x3edd96.shots.find(_0x58e71a => _0x58e71a.id === _0x3d38b8.shotId);
        if (!_0xb3038a) {
          throw new Error("请先选择镜头");
        }
        return {
          payload: buildPersonReplacementVideoRequest({
            currentProject: _0x3edd96,
            shot: _0xb3038a
          })
        };
      },
      [_0x1a6e7c.GENERATE_CHARACTER_IMAGE]: _0xf54942,
      [_0x1a6e7c.RESOLVE_CHARACTER_IMAGE_BATCH_CONCURRENCY]: resolvePersonReplacementCharacterImageBatchConcurrency,
      [_0x1a6e7c.GENERATE_REPLACEMENT_IMAGE]: _0x210b95,
      [_0x1a6e7c.CANCEL_REPLACEMENT_IMAGE]: _0x2198a8,
      [_0x1a6e7c.GENERATE_REPLACEMENT_VIDEO]: _0x360a90,
      [_0x1a6e7c.CANCEL_REPLACEMENT_VIDEO]: _0x18e154,
      [_0x1a6e7c.COMPLETE_GENERATION_BATCH]: _0x20ca05,
      [_0x1a6e7c.DETECT_SHOT_CUT_RANGES]: _0x3b4768,
      [_0x1a6e7c.UPDATE_SHOT_CUT_RANGES]: _0x315a8a,
      [_0x1a6e7c.UPDATE_SHOT_REVERSE]: personReplacementShotReverseOperation,
      [_0x1a6e7c.SELECT_MANUAL_PERSON]: _0x8ee242,
      [_0x1a6e7c.UPDATE_PEOPLE]: _0x5b9404,
      [_0x1a6e7c.DELETE_PEOPLE]: _0x4c59b5,
      [_0x1a6e7c.MERGE_SOURCE_IDENTITIES]: _0x4b7a9d,
      [_0x1a6e7c.SPLIT_SOURCE_IDENTITY]: _0x473d8e,
      [_0x1a6e7c.CONFIRM_SOURCE_IDENTITY]: _0x2c8e63,
      [_0x1a6e7c.MOUNT_VOICE_STUDIO]: personReplacementOutputCoordinator.mountVoiceStudio,
      [_0x1a6e7c.EXTRACT_VOICE]: _0x742181.extract,
      [_0x1a6e7c.CANCEL_VOICE_EXTRACTION]: _0x742181.cancel,
      [_0x1a6e7c.RESUME_VOICE_EXTRACTION]: _0x742181.resume,
      [_0x1a6e7c.OPEN_PROJECT]: _0x424b5c,
      [_0x1a6e7c.RENAME_PROJECT]: renameProject,
      [_0x1a6e7c.DUPLICATE_PROJECT]: duplicateProject,
      [_0x1a6e7c.COLLECT_PROJECT]: collectProject,
      [_0x1a6e7c.IMPORT_PROJECT]: importProjectPackage,
      [_0x1a6e7c.ARCHIVE_PROJECT]: archiveProject,
      [_0x1a6e7c.DELETE_PROJECT]: deleteProject,
      [_0x1a6e7c.BACK_HOME]: _0x41aea8,
      [_0x1a6e7c.COMPOSE_OUTPUT]: personReplacementOutputCoordinator.composeOutput,
      [_0x1a6e7c.EXPORT_OUTPUT]: personReplacementOutputCoordinator.exportOutput,
      [_0x1a6e7c.ADD_OUTPUT_TO_CANVAS]: personReplacementOutputCoordinator.addOutputToCanvas,
      [_0x1a6e7c.REPORT_STEP_NAVIGATION_BLOCKED]: ({
        reason: _0x2a61be
      } = {}) => {
        const _0x310f4d = _0x2a61be === PERSON_REPLACEMENT_STEP_GATE_REASONS.ASSET_SETTINGS_INCOMPLETE ? "请先在素材设定上传至少一张人物或场景图片。" : _0x2a61be === PERSON_REPLACEMENT_STEP_GATE_REASONS.IMAGE_REPLACEMENT_INCOMPLETE ? "请先在图像替换中绑定人物或场景。" : "正在处理片段";
        showToast(_0x310f4d, "info");
      },
      [_0x1a6e7c.HAS_PROJECT_PACKAGE_DRAG]: _0x4c868a => projectPackages?.hasProjectPackageDrag?.(_0x4c868a) === true,
      [_0x1a6e7c.DROP_PROJECT_PACKAGE]: _0x18e934 => projectPackages?.importProjectFromDrop?.(_0x18e934) === true,
      [_0x1a6e7c.CAN_CLOSE]: () => true,
      [_0x1a6e7c.CLOSE]: () => onRequestClose()
    }
  });
  _0x21af85 = createWorkspace({
    documentObject: documentObject,
    windowObject: windowObject,
    mountTarget: mountTarget,
    initialProject: _0x12e469(),
    projectSession: replacementStudioProjectSession,
    workspaceIntentPort: personReplacementWorkspaceIntentPort
  });
  if (typeof subscribeLibraryAssets === "function") {
    try {
      const _0x52beb5 = subscribeLibraryAssets(() => {
        if (!_0x1c7532) {
          _0x5535e1();
        }
      });
      if (typeof _0x52beb5 === "function") {
        _0x1bfe3f = _0x52beb5;
      }
    } catch (error_43a479) {
      console.warn("[replacementStudio] failed to subscribe asset library", error_43a479);
    }
  }
  const _0x49641 = initialProject;
  const _0x4f05bb = _0x570baa;
  let _0x169046 = false;
  const _0x4fa32f = Promise.resolve().then(async () => {
    if (typeof _0x2ede86 !== "function") {
      _0x169046 = true;
      return;
    }
    const personReplacementProjectLibrary2 = normalizePersonReplacementProjectLibrary(await _0x2ede86());
    const _0x3ab9d8 = personReplacementProjectLibrary2.projects.filter(isPersistable);
    _0x1d9865 = _0x3ab9d8.length !== personReplacementProjectLibrary2.projects.length;
    const _0x44958f = _0x3ab9d8.map(_0x179cf1 => {
      const _0x54573b = settleInterruptedReplacementStudioProjectTasks(_0x179cf1);
      if (_0x54573b.changed) {
        _0x1d9865 = true;
      }
      return _0x54573b.project;
    });
    const _0x546a49 = await Promise.all(_0x44958f.map(_0x2fd0ff => hydratePersonReplacementSourcePlaybackRefs(_0x2fd0ff, {
      checkMediaExists: checkMediaExists
    })));
    if (_0x546a49.some(_0x141358 => _0x141358.changed)) {
      _0x1d9865 = true;
    }
    personReplacementProjectLibrary = normalizePersonReplacementProjectLibrary({
      ...personReplacementProjectLibrary2,
      projects: _0x546a49.map(_0x5e26de => _0x5e26de.project)
    });
    const _0x55d55f = initialProject !== _0x49641 || _0x570baa !== _0x4f05bb;
    if (_0x55d55f) {
      if (isPersistable(initialProject)) {
        personReplacementProjectLibrary = upsertPersonReplacementProject(personReplacementProjectLibrary, initialProject);
        _0x1d9865 = true;
      }
    } else {
      replacementStudioProjectSession.replace(createInitialProject(), {
        persist: false,
        presentation: "none",
        reason: "hydrate-home",
        touchUpdatedAt: false
      });
      _0x570baa = "home";
    }
    _0x5535e1();
    _0x169046 = true;
  }).catch(_0x47fa85 => {
    console.warn("[replacementStudio] hydration failed", _0x47fa85);
    workspacePersistenceCoordinator.setHydrationError(_0x47fa85);
    showToast("人物替换项目加载失败，已暂停自动保存以防覆盖数据。", "error");
  }).finally(() => {
    if (!_0x169046) {
      return;
    }
    workspacePersistenceCoordinator.setReady(true);
    if (_0x1d9865) {
      _0x40d326();
    }
  });
  return Object.freeze({
    open() {
      _0x21af85.open({
        project: _0x12e469()
      });
      return _0x21af85;
    },
    close() {
      return _0x21af85.close();
    },
    getProject() {
      return cloneJson(initialProject);
    },
    isSourceProcessing() {
      return Boolean(_0x534757);
    },
    getProjects() {
      return cloneJson(personReplacementProjectLibrary.projects);
    },
    setProject: _0x5a31bd,
    openProject: _0x424b5c,
    renameProject: renameProject,
    duplicateProject: duplicateProject,
    collectProject: collectProject,
    importProjectPackageResult: importProjectPackageResult,
    archiveProject: archiveProject,
    deleteProject: deleteProject,
    showProjectHome: _0x41aea8,
    loadSourceFile(_0x1245dd) {
      return _0x30aa56([_0x1245dd]);
    },
    loadSourceFiles: _0x30aa56,
    removeSource: _0x4173a8,
    uploadReplacementImage: _0x3f72f3,
    uploadReplacementVideoResult: _0x3467b7,
    saveShotKeyframe: _0x55e9ac,
    startSourceProcessing(_0x1ff2b3 = {}) {
      return _0xe6ea10(_0x1ff2b3);
    },
    updateShotCutRanges: _0x315a8a,
    updateShotReverse: personReplacementShotReverseOperation,
    detectShotCutRanges: _0x3b4768,
    prepareVideoReplacementShots: _0x174c74,
    async analyzeSourceFile(_0x91f446) {
      const _0x269a3c = await _0x30aa56([_0x91f446]);
      if (_0x269a3c?.ok) {
        return await _0xe6ea10({
          mode: "cut"
        });
      } else {
        return _0x269a3c;
      }
    },
    whenReady() {
      return _0x4fa32f;
    },
    navigateToTaskResult: createPersonReplacementCompletionNavigation({
      getProject: () => initialProject,
      getProjects: () => personReplacementProjectLibrary.projects,
      openProject: _0x424b5c,
      setProject: _0x5a31bd,
      showToast: showToast,
      showProject: () => {
        _0x570baa = "project";
        _0x5535e1();
      }
    }),
    async persist() {
      await _0x4fa32f;
      return await _0x57a6c0({
        force: !workspacePersistenceCoordinator.isDirty()
      });
    },
    destroy() {
      if (_0x1c7532) {
        return;
      }
      personReplacementShotCutMutationCoordinator.invalidate();
      _0x534757?.abort?.();
      _0x534757 = null;
      _0x524bb8?.destroy?.();
      _0x38250f?.destroy?.();
      _0x742181?.destroy?.();
      _0x21e35d();
      _0x1bfe3f();
      _0x1bfe3f = () => {};
      workspacePersistenceCoordinator.destroy({
        flush: true,
        force: true
      }).catch(() => {});
      _0x1c7532 = true;
      _0x21af85.destroy();
      personReplacementOutputCoordinator.destroy();
      _0xdd6eff();
      replacementStudioProjectSession.destroy();
    }
  });
}
