import { RH_VIDEO_DEPTH_MODEL_ID, resolveModelExecution } from "../../../manifests/index.js";
import { t } from "../../../i18n/index.js";
import { showProviderApiKeyMissingToast } from "../../../modules/providerApiKeyMissingToast.js";
import { openVideoDepthEditor } from "./videoDepthEditor.js";
function uniqueList(_0x25514e) {
  return Array.from(new Set(_0x25514e.map(_0x1ff05d => String(_0x1ff05d || "").trim()).filter(Boolean)));
}
function getDepthVideoActionConfig() {
  const modelExecution = resolveModelExecution(RH_VIDEO_DEPTH_MODEL_ID);
  const videoToolbarAction = modelExecution?.modelManifest?.extensions?.videoToolbarAction;
  if (!modelExecution?.modelManifest || !modelExecution?.executionManifest || !videoToolbarAction?.action || !videoToolbarAction?.taskType || !videoToolbarAction?.i18nKey) {
    throw new Error("Video depth toolbar manifest extension missing");
  }
  return {
    modelId: modelExecution.modelManifest.modelId,
    provider: modelExecution.modelManifest.provider,
    adapterType: modelExecution.modelManifest.adapterType,
    executionId: modelExecution.executionManifest.id,
    instanceType: modelExecution.executionManifest.instanceType?.defaultValue || "default",
    action: String(videoToolbarAction.action),
    taskType: String(videoToolbarAction.taskType),
    i18nKey: String(videoToolbarAction.i18nKey),
    nodeIdPrefix: String(videoToolbarAction.nodeIdPrefix || "source-video-result"),
    fileNamePrefix: String(videoToolbarAction.fileNamePrefix || "video_result"),
    toolbarTaskOutputTextIncludes: Array.isArray(videoToolbarAction.toolbarTaskOutputTextIncludes) ? videoToolbarAction.toolbarTaskOutputTextIncludes : []
  };
}
function getActionText(_0x39b59b, _0xdd65f1, _0xb490c5 = {}) {
  return t("nodeToolbar." + _0x39b59b.i18nKey + "." + _0xdd65f1, _0xb490c5);
}
function getOutputText(_0x547cae, _0x38568d, {
  error = ""
} = {}) {
  const actionText = getActionText(_0x547cae, "outputText", {
    model: getActionText(_0x547cae, "modelLabel"),
    status: _0x38568d
  });
  if (error) {
    return getActionText(_0x547cae, "outputTextWithError", {
      outputText: actionText,
      error: error
    });
  } else {
    return actionText;
  }
}
export function bindVideoDepthAction(_0x5539e3) {
  const {
    toolbarEl: toolbarEl,
    nodeData: nodeData,
    store: store,
    submitTask: submitTask,
    generateVideo: generateVideo,
    createRunningHubTaskStateMachine: createRunningHubTaskStateMachine,
    getProviderConfig: getProviderConfig,
    ensureConfig: ensureConfig,
    calcSafeSpawnPosNearNode: calcSafeSpawnPosNearNode,
    buildSourceMediaNodePayload: buildSourceMediaNodePayload,
    getAutoMediaSizeByShortSide: getAutoMediaSizeByShortSide,
    buildVideoGenerationFailurePatch: buildVideoGenerationFailurePatch,
    buildVideoGenerationResultPatch: buildVideoGenerationResultPatch,
    bindRunningHubToolbarTaskButton: bindRunningHubToolbarTaskButton,
    cancelRunningHubResultTask: cancelRunningHubResultTask,
    cancelRunningHubRemoteTaskQuietly: cancelRunningHubRemoteTaskQuietly,
    findRunningHubToolbarTaskForNode: findRunningHubToolbarTaskForNode,
    notifyRunningHubToolbarTasksChanged: notifyRunningHubToolbarTasksChanged,
    _getCurrentVideoUrl: _getCurrentVideoUrl,
    openDepthPanel = openVideoDepthEditor
  } = _0x5539e3;
  const depthVideoActionConfig = getDepthVideoActionConfig();
  const element_439792 = toolbarEl.querySelector(".act-" + depthVideoActionConfig.action);
  if (!element_439792) {
    return;
  }
  const runningHubTaskStateMachine = createRunningHubTaskStateMachine();
  const state = runningHubTaskStateMachine.state;
  const _0x35a6ff = (_0x22213a, _0x3628ce = {}) => getActionText(depthVideoActionConfig, _0x22213a, _0x3628ce);
  const _0x4f4219 = (_0x4a4fe0, _0x3baa84) => getOutputText(depthVideoActionConfig, _0x4a4fe0, _0x3baa84);
  const _0x1c2853 = () => _0x4f4219(_0x35a6ff("status.cancelled"));
  let _0x186ef1 = false;
  runningHubTaskStateMachine.bindButton(element_439792);
  bindRunningHubToolbarTaskButton({
    button: element_439792,
    getTask: () => findRunningHubToolbarTaskForNode(nodeData.id, {
      models: [depthVideoActionConfig.modelId],
      taskTypes: [depthVideoActionConfig.taskType],
      outputTextIncludes: uniqueList([...depthVideoActionConfig.toolbarTaskOutputTextIncludes, _0x35a6ff("modelLabel")])
    }),
    cancelTask: _0x5058a1 => cancelRunningHubResultTask(_0x5058a1, {
      name: _0x35a6ff("cancelledName"),
      outputText: _0x1c2853(),
      notifyMessage: _0x35a6ff("cancelledToast")
    }),
    cancelTooltip: _0x35a6ff("cancelTooltip")
  });
  element_439792.addEventListener("click", event_1dce51 => {
    event_1dce51.stopPropagation();
    event_1dce51.preventDefault();
    if (_0x186ef1) {
      return;
    }
    if (state.active) {
      (async () => {
        try {
          if (state.outNodeId) {
            await cancelRunningHubResultTask({
              outId: state.outNodeId,
              taskId: state.taskId,
              apiKey: state.apiKey,
              providerProfileId: state.providerProfileId,
              sourceNodeId: nodeData.id
            }, {
              name: _0x35a6ff("cancelledName"),
              outputText: _0x1c2853(),
              notifyMessage: _0x35a6ff("cancelledToast")
            });
          } else {
            await runningHubTaskStateMachine.cancel();
          }
        } finally {
          runningHubTaskStateMachine.reset(element_439792);
        }
      })();
      return;
    }
    (async () => {
      let _0x50dc5e;
      const currentProjectId = globalThis.window?.currentProjectId;
      const abortController = new AbortController();
      try {
        let _0x215ad0 = store.getState().nodes?.[nodeData.id];
        if (!_0x215ad0) {
          window.showToast?.(_0x35a6ff("sourceNodeMissing"), "error");
          return;
        }
        const _0x97955 = _getCurrentVideoUrl();
        if (!_0x97955) {
          window.showToast?.(_0x35a6ff("noProcessableVideo"), "error");
          return;
        }
        _0x186ef1 = true;
        _0x5539e3.closeToolbarMoreMenu?.();
        globalThis.window?.v2FocusOnNode?.(_0x215ad0.id);
        const _0x322e3c = await openDepthPanel({
          store: store,
          sourceNodeId: _0x215ad0.id,
          videoUrl: _0x97955,
          modelId: depthVideoActionConfig.modelId,
          returnFocus: element_439792
        });
        if (!_0x322e3c) {
          return;
        }
        _0x215ad0 = store.getState().nodes?.[nodeData.id];
        if (!_0x215ad0) {
          return;
        }
        await ensureConfig();
        if (window.currentProjectId !== currentProjectId || !store.getState().nodes?.[nodeData.id]) {
          return;
        }
        _0x50dc5e = Date.now();
        const providerConfig = getProviderConfig(_0x322e3c.providerProfileId || "runninghubwf") || {};
        const _0x268e24 = String(providerConfig.apiKey || "").trim();
        const _0x23c7a1 = String(_0x322e3c.providerProfileId || providerConfig.providerProfileId || "").trim();
        const _0x66c174 = String(providerConfig.apiUrl || "").trim();
        if (!_0x268e24) {
          showProviderApiKeyMissingToast(_0x35a6ff("apiKeyMissing"), {
            providerId: _0x23c7a1 || "runninghubwf",
            type: "error"
          });
          return;
        }
        const {
          width: width,
          height: height
        } = getAutoMediaSizeByShortSide(_0x215ad0.width || 300, _0x215ad0.height || 300);
        const {
          x: x,
          y: y
        } = calcSafeSpawnPosNearNode(store.getState().nodes, _0x215ad0, width, height);
        const _0x8c362 = depthVideoActionConfig.nodeIdPrefix + "-" + Date.now() + "-" + Math.random().toString(36).slice(2, 6);
        const _0x1fe5b4 = () => depthVideoActionConfig.fileNamePrefix + "_" + Date.now() + ".mp4";
        const response_319bde = await submitTask({
          sourceNodeId: _0x215ad0.id,
          trigger: "toolbar",
          taskType: depthVideoActionConfig.taskType,
          provider: depthVideoActionConfig.provider,
          adapterType: depthVideoActionConfig.adapterType,
          modelId: depthVideoActionConfig.modelId,
          executionId: depthVideoActionConfig.executionId,
          payload: {
            apiKey: _0x268e24,
            provider: depthVideoActionConfig.provider,
            model: depthVideoActionConfig.modelId,
            providerProfileId: _0x23c7a1,
            rhProviderProfileId: _0x23c7a1,
            runningHubApiUrl: _0x66c174,
            videoUrl: _0x97955,
            generationParams: _0x322e3c.generationParams,
            rhInstanceType: _0x322e3c.generationParams?.rhInstanceType || depthVideoActionConfig.instanceType,
            prompt: ""
          },
          cancellable: true,
          resumable: true,
          pauseOnAbort: "afterTaskId",
          onTaskChange: ({
            sourceNodeId: _0x16136d,
            targetNodeId: _0x2539b3
          }) => notifyRunningHubToolbarTasksChanged({
            sourceNodeId: _0x16136d,
            outId: _0x2539b3
          }),
          createTargetNode: ({
            startPatch: _0x42bea3,
            protocolPatch: _0x3bddd2
          }) => buildSourceMediaNodePayload({
            id: _0x8c362,
            type: "source-video",
            x: x,
            y: y,
            width: width,
            height: height,
            name: _0x35a6ff("processingName"),
            src: "",
            localPath: "",
            fileName: _0x1fe5b4(),
            ..._0x42bea3,
            provider: depthVideoActionConfig.provider,
            model: depthVideoActionConfig.modelId,
            rhTaskUseOpenapiQuery: true,
            ..._0x3bddd2,
            outputText: _0x4f4219(_0x35a6ff("status.processing"))
          }),
          cancel: ({
            taskId: _0x75d3a3
          }) => cancelRunningHubRemoteTaskQuietly({
            apiKey: _0x268e24,
            taskId: _0x75d3a3,
            label: "VideoDepth",
            providerProfileId: _0x23c7a1
          }),
          submit: async (_0x2d3a9f, _0x21a327) => {
            runningHubTaskStateMachine.activate({
              button: element_439792,
              apiKey: _0x268e24,
              providerProfileId: _0x23c7a1,
              abortController: abortController,
              outNodeId: _0x21a327.targetNodeId
            });
            store.setSelectedNodes([_0x21a327.targetNodeId]);
            window.showToast?.(_0x35a6ff("uploading"), "info");
            let _0x2c75ef = false;
            return generateVideo(_0x2d3a9f, {
              signal: _0x21a327.signal,
              runningHubWorkflowQueueLease: _0x21a327.runningHubWorkflowQueueLease,
              onRunningHubWorkflowQueueChange: _0x21a327.onRunningHubWorkflowQueueChange,
              onTaskMeta: ({
                taskId: _0xc48750
              }) => {
                const _0x134755 = String(_0xc48750 || "").trim();
                if (_0x134755) {
                  runningHubTaskStateMachine.setTaskId(_0x134755);
                  _0x21a327.onTaskId?.(_0x134755);
                }
                if (!_0x2c75ef) {
                  _0x2c75ef = true;
                  window.showToast?.(_0x35a6ff("processingToast"), "info");
                }
              }
            });
          },
          resultBuilder: (_0x4ac426, _0x2a8e44) => ({
            name: _0x35a6ff("resultName"),
            ...buildVideoGenerationResultPatch(_0x4ac426, {
              startedAt: _0x2a8e44.startedAt
            }),
            fileName: _0x1fe5b4(),
            outputText: _0x4f4219(_0x35a6ff("status.complete"))
          }),
          failureBuilder: (_0x41da07, _0x6cd5d4) => {
            const _0x50ae6a = _0x41da07 instanceof Error ? _0x41da07.message : String(_0x41da07 || "");
            return {
              name: _0x35a6ff("failedName"),
              ...buildVideoGenerationFailurePatch({
                error: _0x50ae6a,
                startedAt: _0x6cd5d4.startedAt
              }),
              fileName: _0x1fe5b4(),
              outputText: _0x4f4219(_0x35a6ff("status.failed"), {
                error: _0x50ae6a
              })
            };
          },
          cancelledBuilder: () => ({
            name: _0x35a6ff("cancelledName"),
            outputText: _0x1c2853()
          })
        }, {
          store: store,
          abortController: abortController,
          startedAt: _0x50dc5e
        });
        if (response_319bde.status === "success") {
          window._triggerLocalCacheSave?.();
          window.showToast?.(_0x35a6ff("successToast"), "success");
        } else if (response_319bde.status === "failed") {
          const _0x2b2cda = response_319bde.error instanceof Error ? response_319bde.error.message : String(response_319bde.error || "");
          window.showToast?.(_0x35a6ff("failedWithError", {
            error: _0x2b2cda
          }), "error");
        } else if (response_319bde.status === "cancelled") {
          window.showToast?.(_0x35a6ff("cancelledToast"), "info");
        }
      } catch (error_2763f3) {
        const _0x1e56fa = error_2763f3 instanceof Error ? error_2763f3.message : String(error_2763f3 || "");
        const cancelRequested = state.cancelRequested || runningHubTaskStateMachine.isCancelled() || _0x1e56fa === "CANCELLED" || _0x1e56fa.includes("aborted");
        if (!cancelRequested) {
          window.showToast?.(_0x35a6ff("failedWithError", {
            error: _0x1e56fa
          }), "error");
        }
      } finally {
        _0x186ef1 = false;
        runningHubTaskStateMachine.reset(element_439792);
      }
    })();
  });
}
