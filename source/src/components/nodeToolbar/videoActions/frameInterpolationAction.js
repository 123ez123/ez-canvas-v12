import { RH_VIDEO_FRAME_INTERPOLATION_MODEL_ID, resolveModelExecution } from "../../../manifests/index.js";
import { t } from "../../../i18n/index.js";
import { showProviderApiKeyMissingToast } from "../../../modules/providerApiKeyMissingToast.js";
function frameInterpolationText(_0x5b1577, _0x27f307 = {}) {
  return t("nodeToolbar.videoFrameInterpolation." + _0x5b1577, _0x27f307);
}
function uniqueList(_0x248361) {
  return Array.from(new Set(_0x248361.map(_0x3f62aa => String(_0x3f62aa || "").trim()).filter(Boolean)));
}
function getFrameTaskOutputText(_0x55b270, {
  error = ""
} = {}) {
  const _0x54b6a9 = frameInterpolationText("outputText", {
    model: frameInterpolationText("modelLabel"),
    status: _0x55b270
  });
  if (error) {
    return frameInterpolationText("outputTextWithError", {
      outputText: _0x54b6a9,
      error: error
    });
  } else {
    return _0x54b6a9;
  }
}
function getFrameTaskOutputTextIncludes(_0x5b5819) {
  return uniqueList([...(_0x5b5819?.toolbarTaskOutputTextIncludes || []), frameInterpolationText("modelLabel")]);
}
function getVideoFrameInterpolationConfig() {
  const modelExecution = resolveModelExecution(RH_VIDEO_FRAME_INTERPOLATION_MODEL_ID);
  const videoFrameInterpolation = modelExecution?.modelManifest?.extensions?.videoFrameInterpolation || null;
  const sourceVideoNode = modelExecution?.executionManifest?.mapping?.sourceVideoNode || null;
  const _0x34d13b = String(modelExecution?.executionManifest?.appId || modelExecution?.executionManifest?.workflowId || "").trim();
  const _0x2002eb = String(videoFrameInterpolation?.taskType || "").trim();
  if (!modelExecution || !videoFrameInterpolation || !sourceVideoNode || !_0x34d13b || !_0x2002eb) {
    throw new Error("Video frame interpolation manifest extension missing");
  }
  return {
    modelId: modelExecution.modelManifest.modelId,
    provider: modelExecution.modelManifest.provider,
    adapterType: modelExecution.modelManifest.adapterType,
    executionId: modelExecution.executionManifest.id,
    appId: _0x34d13b,
    taskType: _0x2002eb,
    toolbarTaskOutputTextIncludes: Array.isArray(videoFrameInterpolation.toolbarTaskOutputTextIncludes) ? videoFrameInterpolation.toolbarTaskOutputTextIncludes.map(_0xf92a53 => String(_0xf92a53 || "").trim()).filter(Boolean) : [],
    sourceVideoNode: sourceVideoNode,
    instanceType: modelExecution.executionManifest.instanceType?.defaultValue || "default"
  };
}
export function bindVideoFrameInterpolationAction(_0x399be5) {
  const {
    toolbarEl: toolbarEl,
    nodeData: nodeData,
    store: store,
    submitTask: submitTask,
    createRunningHubTaskStateMachine: createRunningHubTaskStateMachine,
    runRunninghubAiApp: runRunninghubAiApp,
    resumeRunninghubWorkflowTask: resumeRunninghubWorkflowTask,
    processInputVideos: processInputVideos,
    getProviderConfig: getProviderConfig,
    ensureConfig: ensureConfig,
    calcSafeSpawnPosNearNode: calcSafeSpawnPosNearNode,
    buildSourceMediaNodePayload: buildSourceMediaNodePayload,
    getAutoMediaSizeByShortSide: getAutoMediaSizeByShortSide,
    buildCanvasLocalVideoFields: buildCanvasLocalVideoFields,
    buildVideoGenerationFailurePatch: buildVideoGenerationFailurePatch,
    buildVideoGenerationResultPatch: buildVideoGenerationResultPatch,
    bindRunningHubToolbarTaskButton: bindRunningHubToolbarTaskButton,
    cancelRunningHubResultTask: cancelRunningHubResultTask,
    findRunningHubToolbarTaskForNode: findRunningHubToolbarTaskForNode,
    isRunningHubToolbarTaskCancelled: isRunningHubToolbarTaskCancelled,
    notifyRunningHubToolbarTasksChanged: notifyRunningHubToolbarTasksChanged,
    _getCurrentVideoUrl: _getCurrentVideoUrl,
    _ensureVideoHdDurationAllowed: _ensureVideoHdDurationAllowed,
    _extractFirstUrl: _extractFirstUrl,
    _saveRemoteVideoResult: _saveRemoteVideoResult
  } = _0x399be5;
  const videoFrameInterpolationConfig = getVideoFrameInterpolationConfig();
  const runningHubTaskStateMachine = createRunningHubTaskStateMachine();
  const state = runningHubTaskStateMachine.state;
  const element_1c1ed6 = toolbarEl.querySelector(".act-replace");
  if (element_1c1ed6) {
    runningHubTaskStateMachine.bindButton(element_1c1ed6);
    bindRunningHubToolbarTaskButton({
      button: element_1c1ed6,
      getTask: () => findRunningHubToolbarTaskForNode(nodeData.id, {
        models: [videoFrameInterpolationConfig.modelId],
        taskTypes: [videoFrameInterpolationConfig.taskType],
        outputTextIncludes: getFrameTaskOutputTextIncludes(videoFrameInterpolationConfig)
      }),
      cancelTask: async _0x53ae33 => {
        try {
          if (state.active && String(state.outNodeId || "") === _0x53ae33.outId) {
            try {
              await runningHubTaskStateMachine.cancel();
            } catch (error_231724) {
              console.warn("[VideoFrameInterpolation] cancel request failed:", error_231724);
            }
          }
          return await cancelRunningHubResultTask(_0x53ae33, {
            name: frameInterpolationText("cancelledName"),
            outputText: getFrameTaskOutputText(frameInterpolationText("status.cancelled")),
            notifyMessage: frameInterpolationText("cancelledToast")
          });
        } finally {
          if (state.active && String(state.outNodeId || "") === _0x53ae33.outId) {
            runningHubTaskStateMachine.reset(element_1c1ed6);
          }
        }
      },
      cancelTooltip: frameInterpolationText("cancelTooltip")
    });
    element_1c1ed6.addEventListener("click", event_2b3a2b => {
      event_2b3a2b.stopPropagation();
      event_2b3a2b.preventDefault();
      if (state.active) {
        (async () => {
          let _0x425e87 = null;
          try {
            const _0x262591 = state.outNodeId ? {
              outId: state.outNodeId,
              targetNodeId: state.outNodeId,
              taskId: state.taskId,
              apiKey: state.apiKey,
              sourceNodeId: nodeData.id
            } : null;
            if (_0x262591) {
              await cancelRunningHubResultTask(_0x262591, {
                name: frameInterpolationText("cancelledName"),
                outputText: getFrameTaskOutputText(frameInterpolationText("status.cancelled")),
                notifyMessage: frameInterpolationText("cancelledToast")
              });
            } else {
              await runningHubTaskStateMachine.cancel();
              window.showToast?.(frameInterpolationText("taskCancelled"), "info");
            }
          } catch (error_1eef4f) {
            _0x425e87 = error_1eef4f;
          }
          try {
            if (_0x425e87) {
              console.warn("[VideoFrameInterpolation] cancel request failed:", _0x425e87);
            }
          } finally {
            runningHubTaskStateMachine.reset(element_1c1ed6);
          }
        })();
        return;
      }
      (async () => {
        let _0xc222bd = null;
        const _0x146850 = Date.now();
        const abortController = new AbortController();
        try {
          const _0x53a06f = store.getState().nodes?.[nodeData.id];
          if (!_0x53a06f) {
            window.showToast?.(frameInterpolationText("sourceNodeMissing"), "error");
            return;
          }
          const _0x3e379a = _getCurrentVideoUrl();
          if (!_0x3e379a) {
            window.showToast?.(frameInterpolationText("noProcessableVideo"), "error");
            return;
          }
          if (!(await _ensureVideoHdDurationAllowed(_0x3e379a))) {
            return;
          }
          await ensureConfig();
          const providerConfig = getProviderConfig("runninghubwf");
          const _0x44f7b8 = String(providerConfig?.apiKey || "").trim();
          const _0xd5facc = String(providerConfig?.providerProfileId || "").trim();
          const _0x35b9ba = String(providerConfig?.apiUrl || "").trim();
          if (!_0x44f7b8) {
            showProviderApiKeyMissingToast(frameInterpolationText("apiKeyMissing"), {
              providerId: _0xd5facc || "runninghubwf",
              type: "error"
            });
            return;
          }
          const width2 = _0x53a06f.width || 300;
          const height2 = _0x53a06f.height || 300;
          const {
            width: width,
            height: height
          } = getAutoMediaSizeByShortSide(width2, height2);
          const {
            x: x,
            y: y
          } = calcSafeSpawnPosNearNode(store.getState().nodes, _0x53a06f, width, height);
          _0xc222bd = "source-video-frame-" + Date.now() + "-" + Math.random().toString(36).slice(2, 6);
          const response_325358 = await submitTask({
            sourceNodeId: _0x53a06f.id,
            trigger: "toolbar",
            taskType: videoFrameInterpolationConfig.taskType,
            provider: videoFrameInterpolationConfig.provider,
            adapterType: videoFrameInterpolationConfig.adapterType,
            modelId: videoFrameInterpolationConfig.modelId,
            executionId: videoFrameInterpolationConfig.executionId,
            payload: {
              apiKey: _0x44f7b8,
              providerProfileId: _0xd5facc,
              runningHubApiUrl: _0x35b9ba,
              inputVideoUrl: _0x3e379a,
              appId: videoFrameInterpolationConfig.appId
            },
            cancellable: true,
            resumable: true,
            pauseOnAbort: "afterTaskId",
            onTaskChange: ({
              sourceNodeId: _0x14d08b,
              targetNodeId: _0x32934b
            }) => notifyRunningHubToolbarTasksChanged({
              sourceNodeId: _0x14d08b,
              outId: _0x32934b
            }),
            createTargetNode: ({
              startPatch: _0x58e5c9,
              protocolPatch: _0x3e0553
            }) => buildSourceMediaNodePayload({
              id: _0xc222bd,
              type: "source-video",
              x: x,
              y: y,
              width: width,
              height: height,
              name: frameInterpolationText("processingName"),
              src: "",
              localPath: "",
              fileName: "frame_" + Date.now() + ".mp4",
              ..._0x58e5c9,
              provider: videoFrameInterpolationConfig.provider,
              model: videoFrameInterpolationConfig.modelId,
              rhTaskUseOpenapiQuery: true,
              ..._0x3e0553,
              outputText: getFrameTaskOutputText(frameInterpolationText("status.processing"))
            }),
            cancel: async ({
              taskId: _0x3836fc
            }) => {
              if (!_0x44f7b8 || !_0x3836fc) {
                return;
              }
              await cancelRunningHubResultTask({
                outId: _0xc222bd,
                taskId: _0x3836fc,
                sourceNodeId: _0x53a06f.id,
                apiKey: _0x44f7b8,
                providerProfileId: _0xd5facc
              }, {
                name: frameInterpolationText("cancelledName"),
                outputText: getFrameTaskOutputText(frameInterpolationText("status.cancelled")),
                notify: false
              });
            },
            submit: async (_0x49b3d4, _0x19df70) => {
              runningHubTaskStateMachine.activate({
                button: element_1c1ed6,
                apiKey: _0x44f7b8,
                providerProfileId: _0xd5facc,
                abortController: abortController,
                outNodeId: _0x19df70.targetNodeId
              });
              store.setSelectedNodes([_0x19df70.targetNodeId]);
              window.showToast?.(frameInterpolationText("uploading"), "info");
              const _0x33323d = await processInputVideos([_0x49b3d4.inputVideoUrl], _0x49b3d4.apiKey, {
                apiUrl: _0x49b3d4.runningHubApiUrl
              });
              const _0x210cbb = _0x33323d[0];
              if (!_0x210cbb) {
                throw new Error(frameInterpolationText("uploadNoDownloadUrl"));
              }
              if (isRunningHubToolbarTaskCancelled(_0x19df70.targetNodeId)) {
                throw new Error("CANCELLED");
              }
              window.showToast?.(frameInterpolationText("processingToast"), "info");
              const _0x5b30d6 = await runRunninghubAiApp({
                apiKey: _0x49b3d4.apiKey,
                providerProfileId: _0x49b3d4.providerProfileId,
                runningHubApiUrl: _0x49b3d4.runningHubApiUrl,
                appId: _0x49b3d4.appId,
                nodeInfoList: [{
                  nodeId: String(videoFrameInterpolationConfig.sourceVideoNode.nodeId || ""),
                  fieldName: String(videoFrameInterpolationConfig.sourceVideoNode.fieldName || ""),
                  fieldValue: _0x210cbb,
                  description: String(videoFrameInterpolationConfig.sourceVideoNode.description || videoFrameInterpolationConfig.sourceVideoNode.fieldName || "video")
                }],
                instanceType: videoFrameInterpolationConfig.instanceType,
                usePersonalQueue: "false"
              }, {
                signal: _0x19df70.signal,
                runningHubWorkflowQueueLease: _0x19df70.runningHubWorkflowQueueLease
              });
              const _0x1266f0 = String(_0x5b30d6?.data?.taskId || _0x5b30d6?.data?.task_id || _0x5b30d6?.taskId || _0x5b30d6?.task_id || "").trim();
              if (!_0x1266f0) {
                throw new Error(frameInterpolationText("taskIdMissing"));
              }
              runningHubTaskStateMachine.setTaskId(_0x1266f0);
              _0x19df70.onTaskId?.(_0x1266f0);
              if (runningHubTaskStateMachine.isCancelled() || isRunningHubToolbarTaskCancelled(_0x19df70.targetNodeId)) {
                await cancelRunningHubResultTask({
                  outId: _0x19df70.targetNodeId,
                  taskId: _0x1266f0,
                  sourceNodeId: _0x53a06f.id,
                  apiKey: _0x49b3d4.apiKey,
                  providerProfileId: _0x49b3d4.providerProfileId
                }, {
                  name: frameInterpolationText("cancelledName"),
                  outputText: getFrameTaskOutputText(frameInterpolationText("status.cancelled")),
                  notify: false
                });
                throw new Error("CANCELLED");
              }
              return {
                taskId: _0x1266f0
              };
            },
            poll: async ({
              taskId: _0x4e8cd0,
              signal: _0x3329d6,
              targetNodeId: _0x110771
            }) => {
              const _0x396ea3 = await resumeRunninghubWorkflowTask({
                apiKey: _0x44f7b8,
                taskId: _0x4e8cd0,
                providerProfileId: _0xd5facc,
                runningHubApiUrl: _0x35b9ba
              }, {
                signal: _0x3329d6,
                useOpenapiQuery: true
              });
              if (isRunningHubToolbarTaskCancelled(_0x110771)) {
                throw new Error("CANCELLED");
              }
              const _0x5f4944 = _extractFirstUrl(_0x396ea3);
              if (!_0x5f4944) {
                throw new Error(frameInterpolationText("missingOutputUrl"));
              }
              const _0x58d059 = await _saveRemoteVideoResult(_0x5f4944);
              if (isRunningHubToolbarTaskCancelled(_0x110771)) {
                throw new Error("CANCELLED");
              }
              if (!_0x58d059) {
                throw new Error(frameInterpolationText("localSaveFailed"));
              }
              return {
                resultUrl: _0x5f4944,
                localVideoFields: buildCanvasLocalVideoFields({
                  localPath: _0x58d059,
                  videoUrl: _0x5f4944
                })
              };
            },
            resultBuilder: ({
              localVideoFields: _0x4f2e7a
            }, _0x23da8d) => {
              const _0x23dd14 = Date.now() - Number(_0x23da8d.getTaskNode?.()?.generationStartTime || _0x146850);
              return {
                name: frameInterpolationText("resultName"),
                ...buildVideoGenerationResultPatch(_0x4f2e7a, {
                  duration: _0x23dd14
                }),
                ..._0x4f2e7a,
                fileName: "frame_" + Date.now() + ".mp4",
                outputText: getFrameTaskOutputText(frameInterpolationText("status.complete"))
              };
            },
            failureBuilder: (_0x4bb8fc, _0x49d1f2) => {
              const _0x527b8e = _0x4bb8fc instanceof Error ? _0x4bb8fc.message : String(_0x4bb8fc || "");
              const _0x402fe3 = Date.now() - Number(_0x49d1f2.getTaskNode?.()?.generationStartTime || _0x146850);
              return {
                name: _0x527b8e === frameInterpolationText("localSaveFailed") ? frameInterpolationText("resultName") : frameInterpolationText("failedName"),
                ...buildVideoGenerationFailurePatch({
                  error: _0x527b8e,
                  duration: _0x402fe3
                }),
                ...(_0x527b8e === frameInterpolationText("localSaveFailed") ? {
                  src: "",
                  videoUrl: "",
                  localPath: "",
                  thumbUrl: "",
                  videoMetaSrc: "",
                  fileName: "frame_" + Date.now() + ".mp4",
                  rhStatusMessage: _0x527b8e
                } : {}),
                outputText: _0x527b8e === frameInterpolationText("localSaveFailed") ? getFrameTaskOutputText(frameInterpolationText("status.failed")) : getFrameTaskOutputText(frameInterpolationText("status.failed"), {
                  error: _0x527b8e
                })
              };
            },
            cancelledBuilder: () => ({
              name: frameInterpolationText("cancelledName"),
              outputText: getFrameTaskOutputText(frameInterpolationText("status.cancelled"))
            })
          }, {
            store: store,
            abortController: abortController,
            startedAt: _0x146850
          });
          if (response_325358.status === "success") {
            window._triggerLocalCacheSave?.();
            window.showToast?.(frameInterpolationText("successToast"), "success");
          } else if (response_325358.status === "cancelled") {
            if (!state.cancelRequested) {
              window.showToast?.(frameInterpolationText("taskCancelled"), "info");
            }
          } else if (response_325358.status === "failed") {
            const _0x49db1f = response_325358.error instanceof Error ? response_325358.error.message : String(response_325358.error || "");
            window.showToast?.(frameInterpolationText("failedWithError", {
              error: _0x49db1f
            }), "error");
          }
        } catch (error_3c905a) {
          const _0x3c813b = error_3c905a instanceof Error ? error_3c905a.message : String(error_3c905a || "");
          const cancelRequested = state.cancelRequested || runningHubTaskStateMachine.isCancelled() || _0x3c813b === "CANCELLED" || _0x3c813b === frameInterpolationText("taskCancelled") || _0x3c813b === "任务已取消" || _0x3c813b.includes("aborted");
          if (cancelRequested) {
            if (!state.cancelRequested) {
              window.showToast?.(frameInterpolationText("taskCancelled"), "info");
            }
          } else {
            window.showToast?.(frameInterpolationText("failedWithError", {
              error: _0x3c813b
            }), "error");
          }
        } finally {
          runningHubTaskStateMachine.reset(element_1c1ed6);
        }
      })();
    });
  }
}
