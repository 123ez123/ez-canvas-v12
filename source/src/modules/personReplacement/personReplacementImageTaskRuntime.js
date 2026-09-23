import { getImageGenerationResultError, getSuccessfulImageGenerationItems, normalizeImageGenerationResult } from "../../components/aigenImage/imageGenerationResultRenderer.js";
import { buildCharacterAssetImageGenerationPayload } from "../characterAssets/characterAssetImageGeneration.js";
import { PERSON_REPLACEMENT_DEFAULT_IMAGE_MODEL_ID } from "./personReplacementProject.js";
import { resolveModelExecution } from "../../manifests/index.js";
import { buildPersonReplacementImageGate } from "./personReplacementImageGate.js";
import { buildPersonReplacementPromptPackage } from "./personReplacementPromptCompiler.js";
import { applyPersonReplacementPromptEnhancement } from "./personReplacementPromptEnhancement.js";
import { appendPersonReplacementImageResult, createPersonReplacementImageGenerationMappingRevision, createPersonReplacementImageGenerationRequestRevision, getRecoverablePersonReplacementImageTask, resolvePersonReplacementImageGenerationParams, resolvePersonReplacementImageGenerationState, updatePersonReplacementImageGenerationState } from "./personReplacementImageGeneration.js";
import { hasPersonReplacementGenerationTaskIdentityChanged, projectPersonReplacementGenerationTaskIdentity } from "./personReplacementGenerationTaskIdentity.js";
import { resumeAsyncImageTask, resumeDreaminaImageTask, resumeRunningHubImageTask } from "../../../api/aiImageApi.js";
import { normalizeLocalPath } from "../../utils/localMediaPath.js";
import { composePersonReplacementImagePrompt } from "./personReplacementPromptMode.js";
import { buildPersonReplacementLocationGuide, applyPersonReplacementLocationGuide } from "./personReplacementLocationGuide.js";
import { buildPersonReplacementAnnotatedSource, applyPersonReplacementAnnotatedSource } from "./personReplacementAnnotatedSource.js";
function normalizeText(_0x582273) {
  return String(_0x582273 ?? "").trim();
}
function resolveGeneratedImages(_0x3046ae) {
  const imageGenerationResult = normalizeImageGenerationResult(_0x3046ae);
  const _0xe65bef = getSuccessfulImageGenerationItems(imageGenerationResult).map(_0xf2e54 => ({
    ..._0xf2e54,
    localPath: [_0xf2e54.localPath, _0xf2e54.originalLocalPath, _0xf2e54.displayLocalPath, _0xf2e54.imageUrl, _0xf2e54.url].map(normalizeLocalPath).find(Boolean) || ""
  })).filter(_0x2ae379 => _0x2ae379.localPath);
  if (!_0xe65bef.length) {
    throw new Error(normalizeText(imageGenerationResult.items[0]?.localSaveError || imageGenerationResult?.localSaveError) || getImageGenerationResultError(imageGenerationResult) || "图像生成结果缺少可用图片");
  }
  return _0xe65bef;
}
function resolveDefaultPromptRequest({
  shot: _0x38f2e4,
  promptPackage: _0x586c20
}) {
  const text = normalizeText(_0x38f2e4?.imagePrompt);
  return {
    savedPrompt: text,
    requestPrompt: composePersonReplacementImagePrompt(_0x586c20, text),
    promptAssetRefs: []
  };
}
async function resumePersonReplacementImageTask(_0x29cbb3, payload, _0x277908 = {}) {
  const modelExecution = resolveModelExecution(payload?.model) || resolveModelExecution(payload?.model, {
    providerHint: payload?.provider
  });
  const text = normalizeText(modelExecution?.modelManifest?.provider || payload?.provider);
  if (text === "dreamina") {
    return resumeDreaminaImageTask(_0x29cbb3, payload, _0x277908);
  }
  if (text === "runninghub" || text === "runninghubwf" || modelExecution?.executionManifest?.adapterType === "workflow") {
    return resumeRunningHubImageTask(_0x29cbb3, payload, _0x277908);
  }
  return resumeAsyncImageTask(_0x29cbb3, payload, _0x277908);
}
export function createPersonReplacementImageTaskRuntime({
  getProject: _0x4be9ce,
  getProjectById = null,
  commitProject: _0x592d33,
  commitProjectById = null,
  generateImage: _0x3ab1ee,
  enhancePrompt = null,
  createLocationGuide = buildPersonReplacementLocationGuide,
  createAnnotatedSource = buildPersonReplacementAnnotatedSource,
  getPromptEnhancementModel = () => ({}),
  resumeImageTask = resumePersonReplacementImageTask,
  createRequestId = () => globalThis.crypto?.randomUUID?.() || "" + Date.now(),
  showToast = () => {},
  resolvePromptRequest = resolveDefaultPromptRequest,
  now = () => new Date().toISOString(),
  notifyCompletion = () => {},
  persistNow = () => Promise.resolve(null)
} = {}) {
  const map = new Map();
  const map2 = new Map();
  let _0x4a36bc = false;
  const _0x4ccade = (_0x3c7f53 = "") => {
    const text = normalizeText(_0x3c7f53);
    if (text && typeof getProjectById === "function") {
      return getProjectById(text);
    } else {
      return _0x4be9ce?.();
    }
  };
  const _0x24ec98 = _0x43c9b0 => typeof commitProjectById === "function" ? commitProjectById(_0x43c9b0?.id, _0x43c9b0) : _0x592d33?.(_0x43c9b0);
  const _0x902e1b = ({
    currentProject: _0x153068,
    projectId: _0x1c4487,
    shotId: _0x207f2f,
    requestId: _0x5679d6
  }) => {
    if (_0x4a36bc || _0x153068?.id !== _0x1c4487) {
      return null;
    }
    const personReplacementImageGenerationState = resolvePersonReplacementImageGenerationState(_0x153068.workspace, _0x207f2f);
    if (personReplacementImageGenerationState.requestId !== _0x5679d6) {
      return null;
    }
    const _0x5b7e0d = _0x24ec98({
      ..._0x153068,
      workspace: updatePersonReplacementImageGenerationState(_0x153068.workspace, {
        status: "idle",
        shotId: _0x207f2f,
        error: ""
      })
    });
    showToast("生成期间检测框或生成设置已变化，旧结果未应用，请重新生成。", "warn");
    return {
      project: _0x5b7e0d,
      ok: false,
      stale: true,
      shotId: _0x207f2f
    };
  };
  const _0x22a1c7 = ({
    shotId = "",
    imageRef = "",
    fileName = "",
    createdAt = now(),
    expectedProjectId = "",
    expectedShotRevision = ""
  } = {}) => {
    if (_0x4a36bc) {
      return null;
    }
    const _0x2cfa52 = _0x4be9ce?.();
    const text = normalizeText(shotId);
    const text2 = normalizeText(imageRef);
    const text3 = normalizeText(expectedProjectId);
    const text4 = normalizeText(expectedShotRevision);
    if (!text3 || _0x2cfa52?.id !== text3) {
      return null;
    }
    const _0x59bddb = _0x2cfa52?.shots?.find?.(_0x3fadb3 => _0x3fadb3.id === text);
    if (!_0x59bddb || !text2) {
      return null;
    }
    if (!text4 || createPersonReplacementImageGenerationMappingRevision({
      project: _0x2cfa52,
      shot: _0x59bddb
    }) !== text4) {
      return null;
    }
    const _0x1e5865 = appendPersonReplacementImageResult(_0x59bddb, {
      imageUrl: text2,
      source: "upload",
      fileName: normalizeText(fileName) || "上传替换图片",
      userPrompt: normalizeText(_0x59bddb.imagePrompt),
      createdAt: createdAt
    });
    return _0x592d33?.({
      ..._0x2cfa52,
      shots: _0x2cfa52.shots.map(_0x5d7632 => _0x5d7632.id === text ? {
        ..._0x5d7632,
        replacementImage: _0x1e5865,
        replacementImageRef: text2,
        error: ""
      } : _0x5d7632),
      workspace: {
        ..._0x2cfa52.workspace,
        selectedShotId: text
      }
    });
  };
  const _0x109703 = ({
    project: _0x8cba99,
    shot: _0x5473f3,
    promptPackage = buildPersonReplacementPromptPackage({
      project: _0x8cba99,
      shot: _0x5473f3
    }),
    promptEnhancement = null,
    sourceImageSize: _0x2303be,
    taskIdentity = {}
  }) => {
    const _0x42e94b = promptEnhancement ? applyPersonReplacementPromptEnhancement(promptPackage, promptEnhancement) : promptPackage;
    const {
      savedPrompt = "",
      requestPrompt = _0x42e94b.prompt,
      promptAssetRefs = []
    } = resolvePromptRequest({
      project: _0x8cba99,
      shot: _0x5473f3,
      promptPackage: _0x42e94b
    }) || {};
    const text = normalizeText(taskIdentity.modelId) || _0x8cba99.settings?.replacementImageModelId || PERSON_REPLACEMENT_DEFAULT_IMAGE_MODEL_ID;
    const personReplacementImageGenerationParams = resolvePersonReplacementImageGenerationParams({
      modelId: text,
      provider: normalizeText(taskIdentity.provider) || _0x8cba99.settings?.replacementImageProvider,
      generationParams: _0x8cba99.settings?.replacementImageGenerationParams,
      sourceImageSize: _0x2303be,
      shot: _0x5473f3
    });
    const characterAssetImageGenerationPayload = buildCharacterAssetImageGenerationPayload({
      prompt: requestPrompt,
      modelId: text,
      provider: personReplacementImageGenerationParams.provider,
      providerProfileId: normalizeText(taskIdentity.providerProfileId) || _0x8cba99.settings?.replacementImageProviderProfileId,
      generationParams: personReplacementImageGenerationParams.generationParams,
      referenceImageUrls: [..._0x42e94b.referenceImages.filter(_0xd5edb0 => !_0x42e94b.annotatedSource || _0xd5edb0.role !== "source-keyframe").map(_0x4d62b4 => _0x4d62b4.ref), ...(Array.isArray(promptAssetRefs) ? promptAssetRefs : []).map(_0x1eb267 => _0x1eb267?.url)]
    });
    if (_0x42e94b.annotatedSource) {
      characterAssetImageGenerationPayload.inputUrls.unshift(_0x42e94b.referenceImages[0].ref);
    }
    characterAssetImageGenerationPayload.adaptiveSource = personReplacementImageGenerationParams.adaptiveSource;
    characterAssetImageGenerationPayload.resolvedRatioLabel = personReplacementImageGenerationParams.resolvedAspectRatio;
    return {
      modelId: text,
      payload: characterAssetImageGenerationPayload,
      promptPackage: _0x42e94b,
      ratioResolution: personReplacementImageGenerationParams,
      requestPrompt: requestPrompt,
      savedPrompt: savedPrompt
    };
  };
  const _0xa05885 = ({
    currentProject: _0x9347cf,
    currentShot: _0x582c00,
    requestRevision: _0x3eb1c5,
    savedPrompt: _0x73dc56,
    promptEnhancement = null,
    sourceImageSize: _0x416449,
    taskIdentity = {}
  }) => {
    try {
      const _0x397919 = _0x109703({
        project: _0x9347cf,
        shot: {
          ..._0x582c00,
          imagePrompt: _0x73dc56
        },
        sourceImageSize: _0x416449,
        taskIdentity: taskIdentity,
        promptEnhancement: promptEnhancement
      });
      return createPersonReplacementImageGenerationRequestRevision({
        project: _0x9347cf,
        shot: _0x582c00,
        payload: _0x397919.payload,
        sourceImageSize: _0x416449
      }) === _0x3eb1c5;
    } catch {
      return false;
    }
  };
  const _0x197ee5 = ({
    projectId: _0x1e8e0c,
    shotId: _0x1354ed,
    requestId: _0x13907c,
    requestRevision = "",
    savedPrompt = "",
    promptEnhancement = null,
    sourceImageSize: _0x21a8b2,
    taskIdentity = {}
  } = {}) => {
    if (_0x4a36bc) {
      return false;
    }
    const _0x4a2c14 = _0x4ccade(_0x1e8e0c);
    if (normalizeText(_0x4a2c14?.id) !== normalizeText(_0x1e8e0c)) {
      return false;
    }
    const _0x4585e6 = _0x4a2c14?.shots?.find?.(_0x5be356 => normalizeText(_0x5be356?.id) === normalizeText(_0x1354ed));
    if (!_0x4585e6) {
      return false;
    }
    const personReplacementImageGenerationState = resolvePersonReplacementImageGenerationState(_0x4a2c14.workspace, _0x1354ed);
    if (normalizeText(personReplacementImageGenerationState.requestId) !== normalizeText(_0x13907c)) {
      return false;
    }
    return !requestRevision || _0xa05885({
      currentProject: _0x4a2c14,
      currentShot: _0x4585e6,
      requestRevision: requestRevision,
      savedPrompt: savedPrompt,
      promptEnhancement: promptEnhancement,
      sourceImageSize: _0x21a8b2,
      taskIdentity: taskIdentity
    });
  };
  const _0x2c0ef4 = (_0x156f34, _0x5803c2 = {}, {
    persistIdentity = false
  } = {}) => {
    if (!_0x197ee5(_0x156f34)) {
      return false;
    }
    const _0x5ab52b = _0x4ccade(_0x156f34.projectId);
    const personReplacementImageGenerationState = resolvePersonReplacementImageGenerationState(_0x5ab52b.workspace, _0x156f34.shotId);
    const _0x5cdf97 = {
      ...personReplacementImageGenerationState,
      ..._0x5803c2,
      shotId: _0x156f34.shotId,
      requestId: _0x156f34.requestId
    };
    const _0x13aa70 = Object.keys(_0x5cdf97).some(_0x2b55d8 => !Object.is(_0x5cdf97[_0x2b55d8], personReplacementImageGenerationState[_0x2b55d8])) || Object.keys(personReplacementImageGenerationState).some(_0xafa889 => !Object.hasOwn(_0x5cdf97, _0xafa889));
    if (!_0x13aa70) {
      return true;
    }
    _0x24ec98({
      ..._0x5ab52b,
      workspace: updatePersonReplacementImageGenerationState(_0x5ab52b.workspace, _0x5cdf97)
    });
    if (persistIdentity && normalizeText(_0x5cdf97.taskId) && hasPersonReplacementGenerationTaskIdentityChanged(personReplacementImageGenerationState, _0x5cdf97)) {
      Promise.resolve(persistNow()).catch(() => {});
    }
    return true;
  };
  const _0x1064bc = async ({
    projectId: _0x1806e2 = "",
    shotId = "",
    sourceImageSize: _0x41dd51,
    notifyCompletion: _0x2ea49b = true,
    recoveryTask = null
  } = {}) => {
    if (_0x4a36bc) {
      return null;
    }
    const _0x4ae4b8 = _0x4ccade(_0x1806e2);
    const text = normalizeText(shotId);
    const _0x9b744d = _0x4ae4b8?.shots?.find?.(_0x3aeb96 => _0x3aeb96.id === text);
    const recoverablePersonReplacementImageTask = getRecoverablePersonReplacementImageTask(_0x4ae4b8?.workspace?.imageGenerationsByShotId?.[text]);
    const _0x198ac2 = recoveryTask ? {
      ...recoverablePersonReplacementImageTask,
      ...recoveryTask
    } : null;
    if (!_0x198ac2 && recoverablePersonReplacementImageTask) {
      return null;
    }
    if (!_0x4ae4b8?.id || !_0x9b744d || (_0x198ac2 ? typeof resumeImageTask !== "function" : typeof _0x3ab1ee !== "function")) {
      return null;
    }
    let personReplacementPromptPackage = buildPersonReplacementPromptPackage({
      project: _0x4ae4b8,
      shot: _0x9b744d
    });
    const personReplacementImageGate = buildPersonReplacementImageGate({
      project: _0x4ae4b8,
      shot: _0x9b744d,
      promptPackage: personReplacementPromptPackage,
      recovering: Boolean(_0x198ac2)
    });
    if (!personReplacementImageGate.eligible) {
      showToast(personReplacementImageGate.message, "warn");
      return null;
    }
    if (!_0x198ac2 && personReplacementImageGate.enforceImageLimit) {
      try {
        const _0x5e08ee = _0x109703({
          project: _0x4ae4b8,
          shot: _0x9b744d,
          promptPackage: personReplacementPromptPackage,
          sourceImageSize: _0x41dd51
        });
        const personReplacementImageGate2 = buildPersonReplacementImageGate({
          project: _0x4ae4b8,
          shot: _0x9b744d,
          promptPackage: personReplacementPromptPackage,
          inputUrls: _0x5e08ee.payload.inputUrls,
          modelId: _0x5e08ee.modelId
        });
        if (!personReplacementImageGate2.eligible) {
          showToast(personReplacementImageGate2.message, "warn");
          return null;
        }
      } catch (error_4ac61a) {
        showToast(error_4ac61a?.message || "无法校验生成输入", "warn");
        return null;
      }
    }
    const _0x263b92 = _0x4ae4b8.id + ":image:" + text;
    if (map.has(_0x263b92)) {
      return null;
    }
    const id = _0x4ae4b8.id;
    const text2 = normalizeText(_0x198ac2?.requestId) || normalizeText(createRequestId());
    const abortController = new AbortController();
    const _0x1b7baa = {
      projectId: id,
      requestId: text2,
      shotId: text,
      abortController: abortController,
      taskId: normalizeText(_0x198ac2?.taskId),
      taskIdentity: _0x198ac2 || {},
      promptEnhancement: null
    };
    map.set(_0x263b92, _0x1b7baa);
    const personReplacementImageGenerationMappingRevision = createPersonReplacementImageGenerationMappingRevision({
      project: _0x4ae4b8,
      shot: _0x9b744d
    });
    let _0x113125 = "";
    let _0xe1843a = "";
    _0x24ec98({
      ..._0x4ae4b8,
      workspace: updatePersonReplacementImageGenerationState(_0x4ae4b8.workspace, {
        status: "running",
        shotId: text,
        requestId: text2,
        ...(_0x198ac2 || {}),
        error: ""
      })
    });
    try {
      if (personReplacementPromptPackage.annotatedSource && !_0x198ac2) {
        const annotatedSource = await createAnnotatedSource({
          ...personReplacementPromptPackage.annotatedSource,
          signal: abortController.signal
        });
        personReplacementPromptPackage = applyPersonReplacementAnnotatedSource(personReplacementPromptPackage, annotatedSource);
        if (abortController.signal.aborted || _0x4a36bc) {
          return null;
        }
      }
      if (personReplacementPromptPackage.locationGuide && !_0x198ac2) {
        const locationGuide = await createLocationGuide({
          ...personReplacementPromptPackage.locationGuide,
          signal: abortController.signal
        });
        personReplacementPromptPackage = applyPersonReplacementLocationGuide(personReplacementPromptPackage, locationGuide);
        if (abortController.signal.aborted || _0x4a36bc) {
          return null;
        }
      }
      let _0x12916b = personReplacementImageGate.manual ? null : _0x198ac2?.promptEnhancement || null;
      if (!personReplacementImageGate.manual && !_0x12916b && _0x4ae4b8.settings?.replacementPromptEnhancementEnabled === true) {
        if (typeof enhancePrompt !== "function") {
          throw new Error("AI 提示词增强服务尚未初始化");
        }
        const _0x2b0973 = getPromptEnhancementModel?.() || {};
        const _0x17150 = JSON.stringify({
          mappingRevision: personReplacementImageGenerationMappingRevision,
          modelId: normalizeText(_0x2b0973.modelId),
          provider: normalizeText(_0x2b0973.provider),
          providerProfileId: normalizeText(_0x2b0973.providerProfileId)
        });
        _0x12916b = map2.get(_0x17150);
        if (!_0x12916b) {
          const _0x2de3a2 = await enhancePrompt({
            project: _0x4ae4b8,
            promptPackage: personReplacementPromptPackage,
            shot: _0x9b744d,
            signal: abortController.signal
          });
          _0x12916b = {
            ..._0x2de3a2,
            createdAt: normalizeText(_0x2de3a2?.createdAt) || now()
          };
          if (!normalizeText(_0x12916b.prompt)) {
            throw new Error("AI 提示词增强未返回可用提示词");
          }
          map2.set(_0x17150, _0x12916b);
        }
        _0x1b7baa.promptEnhancement = _0x12916b;
        _0x2c0ef4(_0x1b7baa, {
          status: "running",
          promptEnhancement: _0x12916b,
          error: ""
        });
      }
      const {
        modelId: modelId,
        payload: payload,
        ratioResolution: ratioResolution,
        requestPrompt: requestPrompt,
        savedPrompt: savedPrompt
      } = _0x109703({
        project: _0x4ae4b8,
        shot: _0x9b744d,
        promptPackage: personReplacementPromptPackage,
        promptEnhancement: _0x12916b,
        sourceImageSize: _0x41dd51,
        taskIdentity: _0x198ac2 || {}
      });
      if (personReplacementImageGate.manual && !normalizeText(requestPrompt)) {
        throw new Error("手动模式请先填写提示词。");
      }
      _0xe1843a = savedPrompt;
      _0x113125 = createPersonReplacementImageGenerationRequestRevision({
        project: _0x4ae4b8,
        shot: _0x9b744d,
        payload: payload,
        sourceImageSize: _0x41dd51
      });
      Object.assign(_0x1b7baa, {
        requestRevision: _0x113125,
        savedPrompt: savedPrompt,
        promptEnhancement: _0x12916b,
        sourceImageSize: _0x41dd51
      });
      const modelExecution = resolveModelExecution(modelId) || resolveModelExecution(modelId, {
        providerHint: ratioResolution.provider
      });
      const _0x63228d = Number(_0x198ac2?.startedAt) || Date.now();
      const _0x3da75f = {
        taskId: normalizeText(_0x198ac2?.taskId),
        modelId: modelId,
        provider: ratioResolution.provider,
        providerProfileId: payload.providerProfileId,
        executionId: normalizeText(_0x198ac2?.executionId) || normalizeText(modelExecution?.executionManifest?.id),
        startedAt: _0x63228d,
        useOpenapiQuery: _0x198ac2?.useOpenapiQuery === true
      };
      const _0x3d524f = (_0x2a4385, _0x13f816 = {}) => {
        const personReplacementImageGenerationState = resolvePersonReplacementImageGenerationState(_0x4ccade(id)?.workspace, text);
        const _0x382efe = projectPersonReplacementGenerationTaskIdentity({
          taskId: _0x2a4385,
          meta: _0x13f816,
          defaults: {
            ..._0x3da75f,
            ...personReplacementImageGenerationState
          }
        });
        if (!_0x382efe.taskId) {
          return;
        }
        _0x1b7baa.taskId = _0x382efe.taskId;
        _0x2c0ef4(_0x1b7baa, {
          status: "running",
          ..._0x382efe,
          error: ""
        }, {
          persistIdentity: true
        });
      };
      const _0x36206b = {
        signal: abortController.signal,
        useOpenapiQuery: _0x198ac2?.useOpenapiQuery === true,
        onTaskId: _0x4fd056 => _0x3d524f(_0x4fd056),
        onTaskMeta: (_0x3da962 = {}) => _0x3d524f(_0x3da962.taskId, _0x3da962),
        onRunningHubWorkflowQueueChange: (response_174bc2 = {}) => {
          const _0x133841 = normalizeText(response_174bc2.status).toLowerCase() === "queued" ? "queued" : "running";
          _0x2c0ef4(_0x1b7baa, {
            status: _0x133841,
            error: ""
          });
        }
      };
      const _0x54f388 = _0x4ccade(id);
      const _0x2ca80c = _0x54f388?.shots?.find(_0x3055ca => _0x3055ca.id === text);
      if (abortController.signal.aborted || createPersonReplacementImageGenerationMappingRevision({
        project: _0x54f388,
        shot: _0x2ca80c
      }) !== personReplacementImageGenerationMappingRevision || !_0x197ee5({
        projectId: id,
        shotId: text,
        requestId: text2,
        requestRevision: _0x113125,
        savedPrompt: savedPrompt,
        promptEnhancement: _0x12916b,
        sourceImageSize: _0x41dd51,
        taskIdentity: _0x198ac2 || {}
      })) {
        return _0x902e1b({
          currentProject: _0x4ccade(id),
          projectId: id,
          shotId: text,
          requestId: text2
        });
      }
      const _0x56b59a = _0x198ac2 ? await resumeImageTask(_0x198ac2.taskId, payload, _0x36206b) : await _0x3ab1ee(payload, _0x36206b);
      if (_0x4a36bc) {
        return null;
      }
      const generatedImages = resolveGeneratedImages(_0x56b59a);
      const localPath = generatedImages[0].localPath;
      const _0x374a63 = _0x4ccade(id);
      if (_0x374a63?.id !== id) {
        return null;
      }
      const _0xb684a3 = _0x374a63.shots?.find?.(_0x3dad2a => _0x3dad2a.id === text);
      if (!_0xb684a3) {
        return null;
      }
      const personReplacementImageGenerationState = resolvePersonReplacementImageGenerationState(_0x374a63.workspace, text);
      if (personReplacementImageGenerationState.requestId !== text2) {
        return null;
      }
      if (!_0xa05885({
        currentProject: _0x374a63,
        currentShot: _0xb684a3,
        requestRevision: _0x113125,
        savedPrompt: savedPrompt,
        promptEnhancement: _0x12916b,
        sourceImageSize: _0x41dd51,
        taskIdentity: _0x198ac2 || {}
      })) {
        return _0x902e1b({
          currentProject: _0x374a63,
          projectId: id,
          shotId: text,
          requestId: text2
        });
      }
      let replacementImage = _0xb684a3.replacementImage;
      const _0x16c04a = now();
      let _0x22f8d5 = 0;
      for (const [_0x8f0c10, _0x41a84a] of generatedImages.entries()) {
        replacementImage = appendPersonReplacementImageResult({
          replacementImage: replacementImage
        }, {
          ..._0x41a84a,
          imageUrl: _0x41a84a.localPath,
          prompt: requestPrompt,
          userPrompt: savedPrompt,
          modelId: modelId,
          provider: ratioResolution.provider,
          ...(_0x12916b ? {
            promptEnhancement: _0x12916b
          } : {}),
          createdAt: _0x16c04a
        });
        if (_0x8f0c10 === 0) {
          _0x22f8d5 = replacementImage.activeIndex;
        }
      }
      replacementImage.activeIndex = _0x22f8d5;
      const _0x5d8680 = normalizeText(_0xb684a3.imagePrompt) !== normalizeText(savedPrompt);
      const _0x198cb1 = _0x24ec98({
        ..._0x374a63,
        shots: _0x374a63.shots.map(_0x3305f8 => _0x3305f8.id === text ? {
          ..._0x3305f8,
          replacementImage: replacementImage,
          replacementImageRef: localPath,
          error: "",
          imagePrompt: _0x5d8680 ? _0xb684a3.imagePrompt : savedPrompt
        } : _0x3305f8),
        workspace: updatePersonReplacementImageGenerationState(_0x374a63.workspace, {
          status: "succeeded",
          shotId: text,
          requestId: text2,
          error: ""
        })
      });
      let _0xce1b24 = true;
      try {
        await persistNow();
      } catch {
        _0xce1b24 = false;
      }
      if (_0x4a36bc) {
        return null;
      }
      const _0x40e1b3 = _0x4ccade(id);
      if (_0x40e1b3?.id !== id) {
        return null;
      }
      const _0x5acf78 = _0x40e1b3.shots?.find?.(_0x476c73 => _0x476c73.id === text);
      if (!_0x5acf78) {
        return null;
      }
      const personReplacementImageGenerationState2 = resolvePersonReplacementImageGenerationState(_0x40e1b3.workspace, text);
      if (personReplacementImageGenerationState2.requestId !== text2) {
        return null;
      }
      if (!_0xce1b24 || _0x2ea49b === false) {
        showToast(_0xce1b24 ? "替换首帧已生成。" : "替换首帧已生成，项目数据正在重试保存，请暂时不要刷新。", _0xce1b24 ? "success" : "warn");
      }
      if (_0x2ea49b !== false) {
        notifyCompletion({
          kind: "image",
          mediaRef: localPath,
          projectId: id
        });
      }
      return {
        project: _0x40e1b3 || _0x198cb1,
        ok: true,
        shotId: text
      };
    } catch (error_12f264) {
      if (_0x4a36bc) {
        return null;
      }
      const _0x33c96d = _0x4ccade(id);
      if (_0x33c96d?.id !== id) {
        return null;
      }
      const _0x1106b5 = _0x33c96d.shots?.find?.(_0x401e69 => _0x401e69.id === text);
      if (!_0x1106b5) {
        return null;
      }
      const personReplacementImageGenerationState = resolvePersonReplacementImageGenerationState(_0x33c96d.workspace, text);
      if (personReplacementImageGenerationState.requestId !== text2) {
        return null;
      }
      const _0x23209c = _0x113125 ? !_0xa05885({
        currentProject: _0x33c96d,
        currentShot: _0x1106b5,
        requestRevision: _0x113125,
        savedPrompt: _0xe1843a,
        promptEnhancement: _0x1b7baa.promptEnhancement,
        sourceImageSize: _0x41dd51,
        taskIdentity: _0x198ac2 || {}
      }) : createPersonReplacementImageGenerationMappingRevision({
        project: _0x33c96d,
        shot: _0x1106b5
      }) !== personReplacementImageGenerationMappingRevision;
      if (_0x23209c) {
        return _0x902e1b({
          currentProject: _0x33c96d,
          projectId: id,
          shotId: text,
          requestId: text2
        });
      }
      const message = error_12f264?.getUserMessage?.() || error_12f264?.message || "替换首帧生成失败";
      const _0x3822ab = _0x24ec98({
        ..._0x33c96d,
        workspace: updatePersonReplacementImageGenerationState(_0x33c96d.workspace, {
          status: "failed",
          shotId: text,
          requestId: text2,
          error: message
        })
      });
      showToast(message, "error");
      return {
        project: _0x3822ab,
        ok: false,
        shotId: text,
        error: message
      };
    } finally {
      map.delete(_0x263b92);
    }
  };
  const _0x32233f = async ({
    projectId: _0x53aee7 = "",
    shotId = "",
    notifyCompletion = true
  } = {}) => {
    const text = normalizeText(shotId);
    const _0x37570c = _0x4ccade(_0x53aee7);
    const recoverablePersonReplacementImageTask = getRecoverablePersonReplacementImageTask(_0x37570c?.workspace?.imageGenerationsByShotId?.[text]);
    if (!recoverablePersonReplacementImageTask || _0x4a36bc) {
      return null;
    }
    return _0x1064bc({
      projectId: _0x37570c?.id,
      shotId: text,
      notifyCompletion: notifyCompletion,
      recoveryTask: recoverablePersonReplacementImageTask
    });
  };
  const _0x1a8973 = ({
    projectId: _0x50f3e1 = "",
    shotId: _0x36ba1c
  } = {}) => {
    const text = normalizeText(_0x36ba1c);
    const _0x3f54aa = _0x4ccade(_0x50f3e1);
    const text2 = normalizeText(_0x3f54aa?.id);
    const _0x661767 = text2 + ":image:" + text;
    const _0x438c5d = map.get(_0x661767);
    if (!_0x438c5d || _0x4a36bc) {
      return null;
    }
    map.delete(_0x661767);
    _0x438c5d.abortController?.abort?.();
    const personReplacementImageGenerationState = resolvePersonReplacementImageGenerationState(_0x3f54aa?.workspace, text);
    if (normalizeText(personReplacementImageGenerationState.requestId) !== normalizeText(_0x438c5d.requestId)) {
      return {
        ok: true,
        shotId: text
      };
    }
    const _0x55778 = _0x24ec98({
      ..._0x3f54aa,
      workspace: updatePersonReplacementImageGenerationState(_0x3f54aa.workspace, {
        status: "idle",
        shotId: text,
        error: ""
      })
    });
    return {
      ok: true,
      shotId: text,
      project: _0x55778
    };
  };
  const _0x4c59d3 = async () => {
    if (_0x4a36bc) {
      return [];
    }
    const _0x35ffee = _0x4be9ce?.();
    const text = normalizeText(_0x35ffee?.id);
    const _0x4ba98 = Object.entries(_0x35ffee?.workspace?.imageGenerationsByShotId || {}).flatMap(([_0x190a87, _0xce1090]) => getRecoverablePersonReplacementImageTask(_0xce1090) ? [normalizeText(_0x190a87)] : []);
    const _0x246e6d = await Promise.allSettled(_0x4ba98.map(_0x4d731e => _0x32233f({
      shotId: _0x4d731e
    })));
    if (_0x4a36bc || !_0x4ccade(text)) {
      return [];
    }
    return _0x246e6d;
  };
  const _0x57947b = () => {
    if (_0x4a36bc) {
      return null;
    }
    _0x4a36bc = true;
    const _0x490b18 = _0x4be9ce?.();
    let workspace = _0x490b18?.workspace;
    let _0x383781 = false;
    if (_0x490b18?.id) {
      map.forEach(_0x498e70 => {
        if (_0x498e70.projectId !== _0x490b18.id) {
          return;
        }
        const personReplacementImageGenerationState = resolvePersonReplacementImageGenerationState(workspace, _0x498e70.shotId);
        if (personReplacementImageGenerationState.requestId !== _0x498e70.requestId) {
          return;
        }
        _0x498e70.abortController?.abort?.();
        if (getRecoverablePersonReplacementImageTask(personReplacementImageGenerationState)) {
          return;
        }
        if (personReplacementImageGenerationState.status !== "running") {
          return;
        }
        workspace = updatePersonReplacementImageGenerationState(workspace, {
          status: "idle",
          shotId: _0x498e70.shotId,
          error: ""
        });
        _0x383781 = true;
      });
    }
    map.clear();
    map2.clear();
    if (!_0x383781) {
      return null;
    }
    return _0x592d33?.({
      ..._0x490b18,
      workspace: workspace
    });
  };
  return Object.freeze({
    preview: ({
      projectId = "",
      shotId: _0x4c80ab,
      sourceImageSize: _0x1bd4af
    } = {}) => {
      const _0x573631 = _0x4ccade(projectId);
      const _0x284ecb = _0x573631?.shots?.find(_0xbd1535 => _0xbd1535.id === _0x4c80ab);
      if (!_0x284ecb) {
        throw new Error("请先选择镜头");
      }
      const personReplacementPromptPackage = buildPersonReplacementPromptPackage({
        project: _0x573631,
        shot: _0x284ecb
      });
      if (personReplacementPromptPackage.annotatedSource) {
        const personReplacementImageGate = buildPersonReplacementImageGate({
          project: _0x573631,
          shot: _0x284ecb,
          promptPackage: personReplacementPromptPackage
        });
        if (!personReplacementImageGate.eligible) {
          throw new Error(personReplacementImageGate.message);
        }
        return createAnnotatedSource(personReplacementPromptPackage.annotatedSource).then(_0xcbf9b7 => _0x109703({
          project: _0x573631,
          shot: _0x284ecb,
          sourceImageSize: _0x1bd4af,
          promptPackage: applyPersonReplacementAnnotatedSource(personReplacementPromptPackage, _0xcbf9b7)
        }));
      }
      return _0x109703({
        project: _0x573631,
        shot: _0x284ecb,
        sourceImageSize: _0x1bd4af
      });
    },
    acceptUploadedResult: _0x22a1c7,
    cancel: _0x1a8973,
    destroy: _0x57947b,
    generate: _0x1064bc,
    resume: _0x32233f,
    resumeRecoverable: _0x4c59d3,
    hasActiveTasks: () => map.size > 0,
    hasActiveTasksForProject: _0x408543 => {
      const text = normalizeText(_0x408543);
      return Boolean(text) && [...map.values()].some(_0x173bca => _0x173bca.projectId === text);
    }
  });
}
