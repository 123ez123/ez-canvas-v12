import { t } from "../../../i18n/index.js";
import { resolveModelExecution, sanitizeModelUiSchemaParams } from "../../../manifests/index.js";
import { buildRunningHubNodeInfoListFromManifest } from "../../../../api/adapters/RunningHubWorkflowMappingAdapter.js";
import { resolveRunningHubWorkflowResourceId } from "../../../../api/adapters/RunningHubAdapter.js";
import { showProviderApiKeyMissingToast } from "../../../modules/providerApiKeyMissingToast.js";
export function imageHdText(_0x5562f3, _0x11256a = {}) {
  return t("nodeToolbar.imageHd." + _0x5562f3, _0x11256a);
}
export function imageHdOutputText({
  model = imageHdText("modelLabel"),
  resolution = "",
  status = "",
  error = ""
} = {}) {
  const _0x206741 = imageHdText("outputText", {
    model: model,
    prompt: imageHdText("promptLabel"),
    resolution: resolution
  });
  const _0x40e3d5 = status ? imageHdText("outputTextWithStatus", {
    outputText: _0x206741,
    status: status
  }) : _0x206741;
  if (error) {
    return imageHdText("outputTextWithError", {
      outputText: _0x40e3d5,
      error: error
    });
  } else {
    return _0x40e3d5;
  }
}
export async function submitImageHdTask(_0x4b7488, _0x3c59d7, _0x220e9b) {
  const {
    toolbarEl: toolbarEl,
    nodeId: nodeId,
    getNodeData: getNodeData,
    _hdTaskMachine: _hdTaskMachine,
    store: store,
    submitTask: submitTask,
    buildSourceMediaNodePayload: buildSourceMediaNodePayload,
    buildImageGenerationFailurePatch: buildImageGenerationFailurePatch,
    buildImageGenerationResultPatch: buildImageGenerationResultPatch,
    calcDisplaySizeByMedia: calcDisplaySizeByMedia,
    runRunninghubWorkflow: runRunninghubWorkflow,
    runRunninghubAiApp: runRunninghubAiApp,
    resumeRunninghubWorkflowTask: resumeRunninghubWorkflowTask,
    processInputImages: processInputImages,
    parseRhTaskId: parseRhTaskId,
    getProviderConfig: getProviderConfig,
    ensureConfig: ensureConfig,
    calcSafeSpawnPosNearNode: calcSafeSpawnPosNearNode,
    isRunningHubToolbarTaskCancelled: isRunningHubToolbarTaskCancelled,
    saveRemoteImageResultLocally: saveRemoteImageResultLocally,
    extractFirstImageUrl: extractFirstImageUrl,
    resolveApiInputRatioBasis: resolveApiInputRatioBasis,
    resolveFinalResultDisplaySize: resolveFinalResultDisplaySize,
    createToolbarCancelledError: createToolbarCancelledError,
    isToolbarCancelledError: isToolbarCancelledError,
    createLocalSaveFailureError: createLocalSaveFailureError,
    isLocalSaveFailure: isLocalSaveFailure,
    throwIfToolbarTaskCancelled: throwIfToolbarTaskCancelled,
    cancelRunningHubRemoteTaskQuietly: cancelRunningHubRemoteTaskQuietly,
    selectToolbarTaskNode: selectToolbarTaskNode,
    notifyImageToolbarTaskChange: notifyImageToolbarTaskChange,
    buildClearedImageMediaFields: buildClearedImageMediaFields,
    IMAGE_LOCAL_SAVE_FAILURE_MESSAGE: IMAGE_LOCAL_SAVE_FAILURE_MESSAGE
  } = _0x4b7488;
  const modelExecution = resolveModelExecution(_0x3c59d7.modelId);
  if (!modelExecution) {
    throw new Error("高清工作流配置缺失");
  }
  const {
    modelManifest: modelManifest,
    executionManifest: executionManifest
  } = modelExecution;
  const _0x19247a = {
    "runninghub-task-create": runRunninghubWorkflow,
    "openapi-v2-ai-app": runRunninghubAiApp
  }[executionManifest.submitMode];
  if (!_0x19247a) {
    throw new Error("不支持的高清提交方式：" + executionManifest.submitMode);
  }
  const _0x3f6fd9 = executionManifest.queryMode === "openapi-v2-query";
  const _0x55c2a0 = sanitizeModelUiSchemaParams(modelManifest.modelId, _0x3c59d7.generationParams);
  const rhResolution = _0x55c2a0.rhResolution;
  const element_c32b5a = toolbarEl.querySelector(".act-hd");
  const _0x57db92 = nodeId;
  const element_54df90 = element_c32b5a.querySelector("svg");
  if (element_54df90) {
    element_54df90.classList.add("v2-spinning");
  }
  const abortController = new AbortController();
  let _0x178a5d = "";
  let _0x43ce8d = "";
  let _0x389d2a = "";
  let _0x242031 = "";
  let _0x36d1aa = null;
  let _0x4df4bd = "";
  let _0x10d49d = "";
  let _0x3ece55 = "";
  try {
    const nodeData = getNodeData();
    const _0x17d057 = nodeData?.images?.[nodeData.mainImageIndex || 0] || nodeData;
    const originalLocalPath = _0x17d057?.originalLocalPath || _0x17d057?.localPath;
    const _0x3b5903 = originalLocalPath ? "/" + originalLocalPath : _0x17d057?.sourceUrl || _0x17d057?.imageUrl || _0x17d057?.src;
    if (!_0x3b5903) {
      window.showToast?.(imageHdText("noProcessableImage"), "error");
      return;
    }
    await ensureConfig();
    if (!_0x220e9b()) {
      return;
    }
    const providerConfig = getProviderConfig(_0x3c59d7.providerProfileId || modelManifest.provider);
    _0x43ce8d = String(providerConfig?.apiKey || "").trim();
    _0x389d2a = String(_0x3c59d7.providerProfileId || providerConfig?.providerProfileId || "").trim();
    _0x242031 = String(providerConfig?.apiUrl || "").trim();
    if (!_0x43ce8d) {
      showProviderApiKeyMissingToast(imageHdText("apiKeyMissing"), {
        providerId: _0x389d2a || "runninghubwf",
        type: "error"
      });
      return;
    }
    const _0x593dfd = store.getState().nodes[_0x57db92] || nodeData;
    if (!_0x593dfd) {
      window.showToast?.(imageHdText("sourceNodeMissing"), "error");
      return;
    }
    const apiInputRatioBasis = await resolveApiInputRatioBasis(_0x593dfd, _0x3b5903);
    const {
      width: width,
      height: height
    } = calcDisplaySizeByMedia(apiInputRatioBasis.width, apiInputRatioBasis.height);
    const {
      x: x,
      y: y
    } = calcSafeSpawnPosNearNode(store.getState().nodes, _0x593dfd, width, height);
    if (!_0x220e9b()) {
      return;
    }
    const runningHubWorkflowResourceId = resolveRunningHubWorkflowResourceId(executionManifest, {
      providerProfileId: _0x389d2a
    });
    const modelId = modelManifest.modelId;
    const _0x6ed2ae = "source-image-hd-" + Date.now() + "-" + Math.random().toString(36).slice(2, 6);
    const _0x19b3f9 = imageHdOutputText({
      model: modelManifest.displayName,
      resolution: rhResolution
    });
    const response_5b8a44 = await submitTask({
      sourceNodeId: _0x593dfd.id,
      trigger: "toolbar",
      taskType: "image-hd",
      provider: "runninghubwf",
      adapterType: "workflow",
      modelId: modelId,
      executionId: executionManifest.id,
      payload: {
        apiKey: _0x43ce8d,
        providerProfileId: _0x389d2a,
        runningHubApiUrl: _0x242031,
        imgUrl: _0x3b5903,
        inputBasis: apiInputRatioBasis,
        generationParams: _0x55c2a0,
        outputText: _0x19b3f9
      },
      cancellable: true,
      resumable: true,
      onTaskChange: notifyImageToolbarTaskChange,
      createTargetNode: ({
        startedAt: _0x24a8f9,
        startPatch: _0x34d7cb,
        protocolPatch: _0x3e357b
      }) => buildSourceMediaNodePayload({
        id: _0x6ed2ae,
        type: "source-image",
        x: x,
        y: y,
        width: width,
        height: height,
        needsAutoResize: false,
        name: imageHdText("processingName"),
        src: "",
        outputText: _0x19b3f9,
        localPath: "",
        fileName: "hd_" + Date.now() + ".jpg",
        provider: "runninghubwf",
        model: modelId,
        rhTaskUseOpenapiQuery: _0x3f6fd9,
        ..._0x34d7cb,
        ..._0x3e357b,
        generationStartTime: _0x24a8f9,
        rhTaskStartedAt: _0x24a8f9
      }),
      submit: async (_0x5e2cc8, _0x45f2d6) => {
        selectToolbarTaskNode(_0x45f2d6.targetNodeId);
        _hdTaskMachine.activate({
          button: element_c32b5a,
          apiKey: _0x43ce8d,
          providerProfileId: _0x389d2a,
          abortController: abortController,
          outNodeId: _0x45f2d6.targetNodeId
        });
        const _0x4714c1 = await processInputImages([_0x5e2cc8.imgUrl], _0x5e2cc8.apiKey, {
          applyInputQualityProfile: true,
          provider: "runninghub",
          apiUrl: _0x5e2cc8.runningHubApiUrl
        });
        if (_0x4714c1.length === 0) {
          throw new Error(imageHdText("uploadEmpty"));
        }
        const _0x22bdef = String(_0x4714c1[0] || "").trim();
        if (!_0x22bdef) {
          throw new Error(imageHdText("uploadFailed"));
        }
        throwIfToolbarTaskCancelled(_0x45f2d6.targetNodeId);
        const _0x3eeda3 = await _0x19247a({
          apiKey: _0x5e2cc8.apiKey,
          providerProfileId: _0x5e2cc8.providerProfileId,
          runningHubApiUrl: _0x5e2cc8.runningHubApiUrl,
          workflowId: runningHubWorkflowResourceId,
          addMetadata: false,
          nodeInfoList: await buildRunningHubNodeInfoListFromManifest({
            mapping: executionManifest.mapping,
            payload: _0x5e2cc8,
            sourceResolvers: {
              imageInput: () => _0x22bdef
            }
          }),
          instanceType: _0x5e2cc8.generationParams[executionManifest.instanceType.field],
          usePersonalQueue: "false"
        }, {
          signal: abortController.signal,
          runningHubWorkflowQueueLease: _0x45f2d6.runningHubWorkflowQueueLease
        });
        _0x178a5d = parseRhTaskId(_0x3eeda3);
        if (!_0x178a5d) {
          throw new Error(imageHdText("taskIdMissing"));
        }
        _hdTaskMachine.setTaskId(_0x178a5d);
        _0x45f2d6.onTaskId(_0x178a5d);
        if (_hdTaskMachine.isCancelled() || isRunningHubToolbarTaskCancelled(_0x45f2d6.targetNodeId)) {
          await cancelRunningHubRemoteTaskQuietly({
            apiKey: _0x5e2cc8.apiKey,
            taskId: _0x178a5d,
            label: "ImageHD",
            providerProfileId: _0x5e2cc8.providerProfileId
          });
          throw createToolbarCancelledError();
        }
        return {
          taskId: _0x178a5d
        };
      },
      poll: async ({
        taskId: _0x3c12ef,
        signal: _0x527d57,
        targetNodeId: _0x18548e
      }) => {
        if (_hdTaskMachine.isCancelled() || isRunningHubToolbarTaskCancelled(_0x18548e)) {
          throw createToolbarCancelledError();
        }
        const _0x40d0a8 = await resumeRunninghubWorkflowTask({
          apiKey: _0x43ce8d,
          taskId: _0x3c12ef,
          providerProfileId: _0x389d2a,
          runningHubApiUrl: _0x242031
        }, {
          signal: _0x527d57,
          taskKind: "image",
          useOpenapiQuery: _0x3f6fd9
        });
        if (_hdTaskMachine.isCancelled() || isRunningHubToolbarTaskCancelled(_0x18548e)) {
          throw createToolbarCancelledError();
        }
        const firstImageUrl = extractFirstImageUrl(_0x40d0a8);
        if (!firstImageUrl) {
          throw new Error(imageHdText("missingResultImage"));
        }
        return {
          resultUrl: firstImageUrl
        };
      },
      cancel: ({
        taskId: _0x32417e
      }) => cancelRunningHubRemoteTaskQuietly({
        apiKey: _0x43ce8d,
        taskId: _0x32417e,
        label: "ImageHD",
        providerProfileId: _0x389d2a
      }),
      resultBuilder: async (_0x4c427f, _0x5548e6) => {
        const _0x2f8963 = String(_0x4c427f?.resultUrl || "").trim();
        if (!_0x2f8963) {
          throw new Error(imageHdText("missingResultImage"));
        }
        _0x4df4bd = _0x2f8963;
        let _0x2b13b2 = null;
        try {
          _0x2b13b2 = await saveRemoteImageResultLocally(_0x2f8963, {
            projectId: window.currentProjectId || "default_v2_project",
            includeSrc: true
          });
        } catch (error_590323) {
          console.error("保存图片失败:", error_590323);
        }
        _0x3ece55 = _0x2b13b2?.localPath || "";
        _0x10d49d = _0x2b13b2?.thumbUrl || _0x2f8963;
        if (!_0x3ece55) {
          throw createLocalSaveFailureError();
        }
        _0x36d1aa = await resolveFinalResultDisplaySize(apiInputRatioBasis, {
          localPath: _0x3ece55,
          imageUrl: _0x2f8963,
          sourceUrl: _0x2f8963,
          thumbUrl: _0x10d49d,
          src: _0x10d49d || _0x2f8963
        });
        return {
          name: imageHdText("resultName"),
          ...buildImageGenerationResultPatch(_0x2b13b2.fields, {
            startedAt: _0x5548e6.startedAt
          }),
          ..._0x2b13b2.fields,
          fileName: "hd_" + Date.now() + ".jpg",
          width: _0x36d1aa.width,
          height: _0x36d1aa.height,
          outputText: _0x19b3f9
        };
      },
      failureBuilder: async (_0x42e62a, _0x312056) => {
        const _0x347068 = _0x42e62a instanceof Error ? _0x42e62a.message : String(_0x42e62a || imageHdText("unknownError"));
        if (isLocalSaveFailure(_0x42e62a)) {
          _0x36d1aa ||= await resolveFinalResultDisplaySize(apiInputRatioBasis, {
            localPath: _0x3ece55,
            imageUrl: _0x4df4bd,
            sourceUrl: _0x4df4bd,
            thumbUrl: _0x10d49d,
            src: _0x10d49d || _0x4df4bd
          });
          return {
            name: imageHdText("resultName"),
            ...buildClearedImageMediaFields(),
            width: _0x36d1aa.width,
            height: _0x36d1aa.height,
            outputText: _0x19b3f9,
            ...buildImageGenerationFailurePatch({
              error: IMAGE_LOCAL_SAVE_FAILURE_MESSAGE,
              startedAt: _0x312056.startedAt
            }),
            rhStatusMessage: IMAGE_LOCAL_SAVE_FAILURE_MESSAGE
          };
        }
        return {
          name: imageHdText("failedName"),
          ...buildImageGenerationFailurePatch({
            error: _0x347068,
            startedAt: _0x312056.startedAt
          }),
          outputText: imageHdText("outputTextWithError", {
            outputText: _0x19b3f9,
            error: _0x347068
          })
        };
      },
      cancelledBuilder: () => ({
        name: imageHdText("cancelledName"),
        outputText: imageHdOutputText({
          model: modelManifest.displayName,
          resolution: rhResolution,
          status: imageHdText("status.cancelled")
        })
      })
    }, {
      abortController: abortController,
      store: store,
      isTargetCurrent: _0x220e9b
    });
    if (response_5b8a44.status === "success") {
      window.showToast?.(imageHdText("successToast"), "success");
    } else if (response_5b8a44.status === "failed") {
      if (isLocalSaveFailure(response_5b8a44.error)) {
        window.showToast?.("⚠️ " + IMAGE_LOCAL_SAVE_FAILURE_MESSAGE, "warn");
      } else {
        const _0x19e039 = response_5b8a44.error instanceof Error ? response_5b8a44.error.message : String(response_5b8a44.error || imageHdText("unknownError"));
        window.showToast?.(imageHdText("failedWithError", {
          error: _0x19e039
        }), "error");
      }
    } else if (response_5b8a44.status === "cancelled") {
      window.showToast?.(imageHdText("cancelledToast"), "info");
    }
  } catch (error_379597) {
    const _0x7ec3b9 = error_379597 instanceof Error ? error_379597.message : String(error_379597 || "");
    if (isToolbarCancelledError(error_379597)) {
      window.showToast?.(imageHdText("cancelledToast"), "info");
    } else {
      console.error("RH高清放大失败:", error_379597);
      window.showToast?.(imageHdText("failedWithError", {
        error: _0x7ec3b9
      }), "error");
    }
  } finally {
    if (element_54df90) {
      element_54df90.classList.remove("v2-spinning");
    }
    _hdTaskMachine.reset(element_c32b5a);
  }
}
