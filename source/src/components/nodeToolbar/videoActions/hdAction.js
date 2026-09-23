import { appendToolbarActionMenuTitle, createRunningHubActionIcon, createToolbarActionDescription, createToolbarActionMenuBody, createToolbarActionMenuItem, createToolbarActionTitle, createToolbarActionTitleRow, createToolbarActionVipBadge, createToolbarActionPopupAnchorPositionGetter, positionToolbarActionSubmenuAbove } from "../actionMenu.js";
import { t } from "../../../i18n/index.js";
import { showProviderApiKeyMissingToast } from "../../../modules/providerApiKeyMissingToast.js";
const VIDEO_HD_LEGACY_PROMPT_LABEL = "高清修复视频";
function videoHdText(_0x1b5970, _0x54659a = {}) {
  return t("nodeToolbar.videoHd." + _0x1b5970, _0x54659a);
}
function uniqueList(_0x102cee) {
  return Array.from(new Set(_0x102cee.map(_0x1f0771 => String(_0x1f0771 || "").trim()).filter(Boolean)));
}
function videoHdOptionTitle(_0x55c455) {
  return videoHdText("options." + _0x55c455.key + ".title");
}
function videoHdOptionDesc(_0x532f1e) {
  return videoHdText("options." + _0x532f1e.key + ".desc");
}
function videoHdOutputText(_0x470a44, {
  status = "",
  error = ""
} = {}) {
  const _0x2c7405 = videoHdText("outputText", {
    model: videoHdOptionTitle(_0x470a44),
    prompt: videoHdText("promptLabel")
  });
  const _0xdc8f91 = status ? videoHdText("outputTextWithStatus", {
    outputText: _0x2c7405,
    status: status
  }) : _0x2c7405;
  if (error) {
    return videoHdText("outputTextWithError", {
      outputText: _0xdc8f91,
      error: error
    });
  } else {
    return _0xdc8f91;
  }
}
export function bindVideoHdAction(_0x2dd84a) {
  const {
    toolbarEl: toolbarEl,
    nodeData: nodeData,
    store: store,
    submitTask: submitTask,
    createRunningHubTaskStateMachine: createRunningHubTaskStateMachine,
    runRunninghubAiApp: runRunninghubAiApp,
    runRunninghubWorkflow: runRunninghubWorkflow,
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
    RH_VIDEO_HD_BASIC_WORKFLOW_ID: RH_VIDEO_HD_BASIC_WORKFLOW_ID,
    RH_VIDEO_HD_VIP_MODEL_ID: RH_VIDEO_HD_VIP_MODEL_ID,
    RH_VIDEO_HD_VIP_APP_ID: RH_VIDEO_HD_VIP_APP_ID,
    VIDEO_HD_STANDARD_INSTANCE_TYPE: VIDEO_HD_STANDARD_INSTANCE_TYPE,
    VIDEO_HD_VIP_INSTANCE_TYPE: VIDEO_HD_VIP_INSTANCE_TYPE,
    _getCurrentVideoUrl: _getCurrentVideoUrl,
    _ensureVideoHdDurationAllowed: _ensureVideoHdDurationAllowed,
    _ensureVideoHdVipAllowed: _ensureVideoHdVipAllowed,
    _extractFirstUrl: _extractFirstUrl,
    _saveRemoteVideoResult: _saveRemoteVideoResult
  } = _0x2dd84a;
  const runningHubTaskStateMachine = createRunningHubTaskStateMachine();
  const state = runningHubTaskStateMachine.state;
  const element_27b8b5 = toolbarEl.querySelector(".act-hd");
  if (element_27b8b5) {
    runningHubTaskStateMachine.bindButton(element_27b8b5);
    bindRunningHubToolbarTaskButton({
      button: element_27b8b5,
      getTask: () => findRunningHubToolbarTaskForNode(nodeData.id, {
        models: [RH_VIDEO_HD_VIP_MODEL_ID, "runninghub/" + RH_VIDEO_HD_BASIC_WORKFLOW_ID],
        taskTypes: ["video-hd"],
        outputTextIncludes: uniqueList([VIDEO_HD_LEGACY_PROMPT_LABEL, videoHdText("promptLabel")])
      }),
      cancelTask: async _0x6cf4b5 => {
        try {
          if (state.active && String(state.outNodeId || "") === _0x6cf4b5.outId) {
            try {
              await runningHubTaskStateMachine.cancel();
            } catch (error_505437) {
              console.warn("[VideoHD] cancel request failed:", error_505437);
            }
          }
          return await cancelRunningHubResultTask(_0x6cf4b5, {
            name: videoHdText("cancelledName"),
            outputText: videoHdText("cancelledOutput", {
              model: videoHdText("modelFallback"),
              prompt: videoHdText("promptLabel"),
              status: videoHdText("status.cancelled")
            }),
            notifyMessage: videoHdText("cancelledToast")
          });
        } finally {
          if (state.active && String(state.outNodeId || "") === _0x6cf4b5.outId) {
            runningHubTaskStateMachine.reset(element_27b8b5);
          }
        }
      },
      cancelTooltip: videoHdText("cancelTooltip")
    });
    element_27b8b5.addEventListener("click", event_3272e7 => {
      event_3272e7.stopPropagation();
      event_3272e7.preventDefault();
      if (state.active) {
        (async () => {
          let _0x2ceaaa = null;
          try {
            const _0x550f9c = state.outNodeId ? {
              outId: state.outNodeId,
              targetNodeId: state.outNodeId,
              taskId: state.taskId,
              apiKey: state.apiKey,
              sourceNodeId: nodeData.id
            } : null;
            if (_0x550f9c) {
              await cancelRunningHubResultTask(_0x550f9c, {
                name: videoHdText("cancelledName"),
                outputText: videoHdText("cancelledOutput", {
                  model: videoHdText("modelFallback"),
                  prompt: videoHdText("promptLabel"),
                  status: videoHdText("status.cancelled")
                }),
                notifyMessage: videoHdText("cancelledToast")
              });
            } else {
              await runningHubTaskStateMachine.cancel();
              window.showToast?.(videoHdText("taskCancelled"), "info");
            }
          } catch (error_327fc8) {
            _0x2ceaaa = error_327fc8;
          }
          try {
            if (_0x2ceaaa) {
              console.warn("[VideoHD] cancel request failed:", _0x2ceaaa);
            }
          } finally {
            runningHubTaskStateMachine.reset(element_27b8b5);
          }
        })();
        return;
      }
      const _0x2023ce = document.querySelector(".v2-hd-popup");
      if (_0x2023ce) {
        const __v2HdAnchorBtn = _0x2023ce.__v2HdAnchorBtn && _0x2023ce.__v2HdAnchorBtn === element_27b8b5;
        const _0x841135 = typeof _0x2023ce.__v2HdClose === "function" ? _0x2023ce.__v2HdClose : () => _0x2023ce.remove();
        _0x841135();
        if (__v2HdAnchorBtn) {
          return;
        }
      }
      const element = document.createElement("div");
      element.className = "v2-hd-popup node-toolbar-action-menu";
      element.__v2HdAnchorBtn = element_27b8b5;
      const toolbarActionPopupAnchorPositionGetter = createToolbarActionPopupAnchorPositionGetter(element_27b8b5);
      const _0x465e1a = toolbarActionPopupAnchorPositionGetter();
      Object.assign(element.style, {
        position: "fixed",
        left: _0x465e1a.left + "px",
        top: _0x465e1a.top + "px",
        transform: "translateY(10px)",
        opacity: "0",
        pointerEvents: "none"
      });
      appendToolbarActionMenuTitle(element, videoHdText("choosePlan"));
      let _0x765bd8 = () => {};
      let _0x55f3a1 = 0;
      const _0x59c036 = () => {
        if (!document.body.contains(element)) {
          _0x765bd8();
          return;
        }
        if (element.__v2HdClosing) {
          return;
        }
        element.__v2HdClosing = true;
        _0x765bd8();
        element.style.opacity = "0";
        element.style.pointerEvents = "none";
        element.style.transform = "translateY(10px)";
        const _0xb5ca = () => {
          element.removeEventListener("transitionend", _0xb5ca);
          if (document.body.contains(element)) {
            element.remove();
          }
        };
        element.addEventListener("transitionend", _0xb5ca);
        window.setTimeout(_0xb5ca, 280);
      };
      element.__v2HdClose = _0x59c036;
      const _0x6d9b8b = [{
        key: "sharp",
        vip: true,
        model: RH_VIDEO_HD_VIP_MODEL_ID,
        appId: RH_VIDEO_HD_VIP_APP_ID,
        index: "1",
        instanceType: VIDEO_HD_VIP_INSTANCE_TYPE,
        useOpenapiQuery: true
      }, {
        key: "quality",
        vip: true,
        model: RH_VIDEO_HD_VIP_MODEL_ID,
        appId: RH_VIDEO_HD_VIP_APP_ID,
        index: "0",
        instanceType: VIDEO_HD_VIP_INSTANCE_TYPE,
        useOpenapiQuery: true
      }, {
        key: "basic",
        vip: false,
        model: "runninghub/" + RH_VIDEO_HD_BASIC_WORKFLOW_ID,
        workflowId: RH_VIDEO_HD_BASIC_WORKFLOW_ID,
        instanceType: VIDEO_HD_STANDARD_INSTANCE_TYPE,
        useOpenapiQuery: false
      }];
      const _0x108a7f = _0x25c02f => {
        const toolbarActionMenuItem = createToolbarActionMenuItem();
        toolbarActionMenuItem.appendChild(createRunningHubActionIcon());
        const toolbarActionMenuBody = createToolbarActionMenuBody();
        const toolbarActionTitleRow = createToolbarActionTitleRow();
        const toolbarActionTitle = createToolbarActionTitle(videoHdOptionTitle(_0x25c02f));
        toolbarActionTitleRow.appendChild(toolbarActionTitle);
        if (_0x25c02f.vip) {
          toolbarActionTitleRow.appendChild(createToolbarActionVipBadge());
        }
        toolbarActionMenuBody.appendChild(toolbarActionTitleRow);
        toolbarActionMenuBody.appendChild(createToolbarActionDescription(videoHdOptionDesc(_0x25c02f)));
        toolbarActionMenuItem.appendChild(toolbarActionMenuBody);
        toolbarActionMenuItem.addEventListener("click", async event_4943f7 => {
          event_4943f7.stopPropagation();
          _0x59c036();
          let _0x367e51 = null;
          const _0xcdd3fb = Date.now();
          const abortController = new AbortController();
          try {
            const _0xf2964c = store.getState().nodes?.[nodeData.id];
            if (!_0xf2964c) {
              window.showToast?.(videoHdText("sourceNodeMissing"), "error");
              return;
            }
            const _0x598c02 = _getCurrentVideoUrl();
            if (!_0x598c02) {
              window.showToast?.(videoHdText("noProcessableVideo"), "error");
              return;
            }
            if (!(await _ensureVideoHdDurationAllowed(_0x598c02))) {
              return;
            }
            if (_0x25c02f.vip && !(await _ensureVideoHdVipAllowed(_0x25c02f.model, () => {
              toolbarActionMenuItem.dispatchEvent(new MouseEvent("click", {
                bubbles: true,
                cancelable: true
              }));
            }))) {
              return;
            }
            await ensureConfig();
            const providerConfig = getProviderConfig("runninghubwf");
            const _0x31822f = String(providerConfig?.apiKey || "").trim();
            const _0xed456e = String(providerConfig?.providerProfileId || "").trim();
            const _0x4a6d91 = String(providerConfig?.apiUrl || "").trim();
            if (!_0x31822f) {
              showProviderApiKeyMissingToast(videoHdText("apiKeyMissing"), {
                providerId: _0xed456e || "runninghubwf",
                type: "error"
              });
              return;
            }
            const width2 = _0xf2964c.width || 300;
            const height2 = _0xf2964c.height || 300;
            const {
              width: width,
              height: height
            } = getAutoMediaSizeByShortSide(width2, height2);
            const {
              x: x,
              y: y
            } = calcSafeSpawnPosNearNode(store.getState().nodes, _0xf2964c, width, height);
            _0x367e51 = "source-video-hd-" + Date.now() + "-" + Math.random().toString(36).slice(2, 6);
            const _0x516316 = _0x25c02f.instanceType === VIDEO_HD_VIP_INSTANCE_TYPE ? VIDEO_HD_VIP_INSTANCE_TYPE : VIDEO_HD_STANDARD_INSTANCE_TYPE;
            const response_415166 = await submitTask({
              sourceNodeId: _0xf2964c.id,
              trigger: "toolbar",
              taskType: "video-hd",
              provider: "runninghubwf",
              adapterType: "workflow",
              modelId: _0x25c02f.model,
              executionId: _0x25c02f.appId ? "runninghub.ai-app." + _0x25c02f.appId : "runninghub.workflow." + _0x25c02f.workflowId,
              payload: {
                apiKey: _0x31822f,
                providerProfileId: _0xed456e,
                runningHubApiUrl: _0x4a6d91,
                inputVideoUrl: _0x598c02,
                option: _0x25c02f,
                instanceType: _0x516316
              },
              cancellable: true,
              resumable: true,
              pauseOnAbort: "afterTaskId",
              onTaskChange: ({
                sourceNodeId: _0x14db96,
                targetNodeId: _0x504706
              }) => notifyRunningHubToolbarTasksChanged({
                sourceNodeId: _0x14db96,
                outId: _0x504706
              }),
              createTargetNode: ({
                startPatch: _0x53fa12,
                protocolPatch: _0x1a292b
              }) => buildSourceMediaNodePayload({
                id: _0x367e51,
                type: "source-video",
                x: x,
                y: y,
                width: width,
                height: height,
                name: videoHdText("processingName"),
                src: "",
                localPath: "",
                fileName: "hd_" + Date.now() + ".mp4",
                ..._0x53fa12,
                provider: "runninghubwf",
                model: _0x25c02f.model,
                rhTaskUseOpenapiQuery: _0x25c02f.useOpenapiQuery === true,
                ..._0x1a292b,
                outputText: videoHdOutputText(_0x25c02f)
              }),
              cancel: async ({
                taskId: _0x8adc3d
              }) => {
                if (!_0x31822f || !_0x8adc3d) {
                  return;
                }
                await cancelRunningHubResultTask({
                  outId: _0x367e51,
                  taskId: _0x8adc3d,
                  sourceNodeId: _0xf2964c.id,
                  apiKey: _0x31822f,
                  providerProfileId: _0xed456e
                }, {
                  name: videoHdText("cancelledName"),
                  outputText: videoHdText("cancelledOutput", {
                    model: videoHdText("modelFallback"),
                    prompt: videoHdText("promptLabel"),
                    status: videoHdText("status.cancelled")
                  }),
                  notify: false
                });
              },
              submit: async (_0x347c7e, _0x20abef) => {
                runningHubTaskStateMachine.activate({
                  button: element_27b8b5,
                  apiKey: _0x31822f,
                  providerProfileId: _0xed456e,
                  abortController: abortController,
                  outNodeId: _0x20abef.targetNodeId
                });
                store.setSelectedNodes([_0x20abef.targetNodeId]);
                window.showToast?.(videoHdText("uploading"), "info");
                const _0x41cc28 = await processInputVideos([_0x347c7e.inputVideoUrl], _0x347c7e.apiKey, {
                  apiUrl: _0x347c7e.runningHubApiUrl
                });
                const _0x197b35 = _0x41cc28[0];
                if (!_0x197b35) {
                  throw new Error(videoHdText("uploadNoDownloadUrl"));
                }
                if (isRunningHubToolbarTaskCancelled(_0x20abef.targetNodeId)) {
                  throw new Error("CANCELLED");
                }
                window.showToast?.(videoHdText("processingToast"), "info");
                const _0x3cef70 = _0x25c02f.appId ? [{
                  nodeId: "10",
                  fieldName: "index",
                  fieldValue: _0x25c02f.index,
                  description: "index"
                }, {
                  nodeId: "12",
                  fieldName: "video",
                  fieldValue: _0x197b35,
                  description: "video"
                }] : [{
                  nodeId: "9",
                  fieldName: "video",
                  fieldValue: _0x197b35
                }];
                const _0x1ee753 = _0x25c02f.appId ? await runRunninghubAiApp({
                  apiKey: _0x347c7e.apiKey,
                  providerProfileId: _0x347c7e.providerProfileId,
                  runningHubApiUrl: _0x347c7e.runningHubApiUrl,
                  appId: _0x25c02f.appId,
                  nodeInfoList: _0x3cef70,
                  instanceType: _0x516316,
                  usePersonalQueue: "false"
                }, {
                  signal: _0x20abef.signal,
                  runningHubWorkflowQueueLease: _0x20abef.runningHubWorkflowQueueLease
                }) : await runRunninghubWorkflow({
                  apiKey: _0x347c7e.apiKey,
                  providerProfileId: _0x347c7e.providerProfileId,
                  runningHubApiUrl: _0x347c7e.runningHubApiUrl,
                  workflowId: _0x25c02f.workflowId,
                  addMetadata: false,
                  nodeInfoList: _0x3cef70,
                  instanceType: _0x516316,
                  usePersonalQueue: "false"
                }, {
                  signal: _0x20abef.signal,
                  runningHubWorkflowQueueLease: _0x20abef.runningHubWorkflowQueueLease
                });
                const _0x199130 = String(_0x1ee753?.data?.taskId || _0x1ee753?.data?.task_id || _0x1ee753?.taskId || _0x1ee753?.task_id || "").trim();
                if (!_0x199130) {
                  throw new Error(videoHdText("taskIdMissing"));
                }
                runningHubTaskStateMachine.setTaskId(_0x199130);
                _0x20abef.onTaskId?.(_0x199130);
                if (runningHubTaskStateMachine.isCancelled() || isRunningHubToolbarTaskCancelled(_0x20abef.targetNodeId)) {
                  await cancelRunningHubResultTask({
                    outId: _0x20abef.targetNodeId,
                    taskId: _0x199130,
                    sourceNodeId: _0xf2964c.id,
                    apiKey: _0x347c7e.apiKey,
                    providerProfileId: _0x347c7e.providerProfileId
                  }, {
                    name: videoHdText("cancelledName"),
                    outputText: videoHdText("cancelledOutput", {
                      model: videoHdText("modelFallback"),
                      prompt: videoHdText("promptLabel"),
                      status: videoHdText("status.cancelled")
                    }),
                    notify: false
                  });
                  throw new Error("CANCELLED");
                }
                return {
                  taskId: _0x199130
                };
              },
              poll: async ({
                taskId: _0x2fac7c,
                signal: _0x3f38d0,
                targetNodeId: _0x2642b2
              }) => {
                if (runningHubTaskStateMachine.isCancelled() || isRunningHubToolbarTaskCancelled(_0x2642b2)) {
                  throw new Error("CANCELLED");
                }
                const _0x541c7e = await resumeRunninghubWorkflowTask({
                  apiKey: _0x31822f,
                  taskId: _0x2fac7c,
                  providerProfileId: _0xed456e,
                  runningHubApiUrl: _0x4a6d91
                }, {
                  signal: _0x3f38d0,
                  useOpenapiQuery: _0x25c02f.useOpenapiQuery === true,
                  taskKind: "video"
                });
                const _0x588d54 = _extractFirstUrl(_0x541c7e);
                if (!_0x588d54) {
                  throw new Error(videoHdText("missingOutputUrl"));
                }
                if (isRunningHubToolbarTaskCancelled(_0x2642b2)) {
                  throw new Error("CANCELLED");
                }
                let _0x298d39 = "";
                try {
                  _0x298d39 = await _saveRemoteVideoResult(_0x588d54);
                } catch {
                  throw new Error(videoHdText("localSaveFailed"));
                }
                if (isRunningHubToolbarTaskCancelled(_0x2642b2)) {
                  throw new Error("CANCELLED");
                }
                if (!_0x298d39) {
                  throw new Error(videoHdText("localSaveFailed"));
                }
                return {
                  resultUrl: _0x588d54,
                  localVideoFields: buildCanvasLocalVideoFields({
                    localPath: _0x298d39,
                    videoUrl: _0x588d54
                  })
                };
              },
              resultBuilder: ({
                localVideoFields: _0x20cca4
              }, _0x5dd3a2) => {
                const _0x2e7b88 = Date.now() - Number(_0x5dd3a2.getTaskNode?.()?.generationStartTime || _0xcdd3fb);
                return {
                  name: videoHdText("resultName"),
                  ...buildVideoGenerationResultPatch(_0x20cca4, {
                    duration: _0x2e7b88
                  }),
                  ..._0x20cca4,
                  fileName: "hd_" + Date.now() + ".mp4",
                  outputText: videoHdOutputText(_0x25c02f)
                };
              },
              failureBuilder: (_0x3f1679, _0x24361c) => {
                const _0x4afa19 = _0x3f1679 instanceof Error ? _0x3f1679.message : String(_0x3f1679 || "");
                const _0x1257b2 = Date.now() - Number(_0x24361c.getTaskNode?.()?.generationStartTime || _0xcdd3fb);
                return {
                  name: _0x4afa19 === videoHdText("localSaveFailed") ? videoHdText("resultName") : videoHdText("failedName"),
                  ...buildVideoGenerationFailurePatch({
                    error: _0x4afa19,
                    duration: _0x1257b2
                  }),
                  ...(_0x4afa19 === videoHdText("localSaveFailed") ? {
                    src: "",
                    videoUrl: "",
                    localPath: "",
                    thumbUrl: "",
                    videoMetaSrc: "",
                    fileName: "hd_" + Date.now() + ".mp4",
                    rhStatusMessage: _0x4afa19
                  } : {}),
                  outputText: _0x4afa19 === videoHdText("localSaveFailed") ? videoHdOutputText(_0x25c02f) : videoHdOutputText(_0x25c02f, {
                    error: _0x4afa19
                  })
                };
              },
              cancelledBuilder: () => ({
                name: videoHdText("cancelledName"),
                outputText: videoHdOutputText(_0x25c02f, {
                  status: videoHdText("status.cancelled")
                })
              })
            }, {
              store: store,
              abortController: abortController,
              startedAt: _0xcdd3fb
            });
            if (response_415166.status === "success") {
              window._triggerLocalCacheSave?.();
              window.showToast?.(videoHdText("successToast"), "success");
            } else if (response_415166.status === "cancelled") {
              if (!state.cancelRequested) {
                window.showToast?.(videoHdText("taskCancelled"), "info");
              }
            } else if (response_415166.status === "failed") {
              const _0x3eabed = response_415166.error instanceof Error ? response_415166.error.message : String(response_415166.error || "");
              window.showToast?.(videoHdText("failedWithError", {
                error: _0x3eabed
              }), "error");
            }
          } catch (error_3ac7a1) {
            const _0x1b3833 = error_3ac7a1 instanceof Error ? error_3ac7a1.message : String(error_3ac7a1 || "");
            const cancelRequested = state.cancelRequested || runningHubTaskStateMachine.isCancelled() || _0x1b3833 === "CANCELLED" || _0x1b3833 === videoHdText("taskCancelled") || _0x1b3833 === "任务已取消" || _0x1b3833.includes("aborted");
            if (cancelRequested) {
              if (!state.cancelRequested) {
                window.showToast?.(videoHdText("taskCancelled"), "info");
              }
            } else {
              window.showToast?.(videoHdText("failedWithError", {
                error: _0x1b3833
              }), "error");
            }
          } finally {
            runningHubTaskStateMachine.reset(element_27b8b5);
          }
        });
        return toolbarActionMenuItem;
      };
      _0x6d9b8b.forEach(_0x1f9260 => {
        element.appendChild(_0x108a7f(_0x1f9260));
      });
      document.body.appendChild(element);
      positionToolbarActionSubmenuAbove(toolbarActionPopupAnchorPositionGetter(), element);
      element.offsetHeight;
      element.style.pointerEvents = "auto";
      element.style.opacity = "1";
      element.style.transform = "translateY(0)";
      let _0x3d25cf = null;
      _0x765bd8 = () => {
        if (_0x55f3a1) {
          cancelAnimationFrame(_0x55f3a1);
          _0x55f3a1 = 0;
        }
        if (_0x3d25cf) {
          document.removeEventListener("pointerdown", _0x3d25cf, true);
          _0x3d25cf = null;
        }
      };
      const _0x5122f5 = () => {
        if (!document.body.contains(element) || !document.body.contains(element_27b8b5)) {
          _0x765bd8();
          return;
        }
        if (!toolbarActionPopupAnchorPositionGetter.hasVisibleAnchor()) {
          _0x55f3a1 = requestAnimationFrame(_0x5122f5);
          return;
        }
        positionToolbarActionSubmenuAbove(toolbarActionPopupAnchorPositionGetter(), element);
        _0x55f3a1 = requestAnimationFrame(_0x5122f5);
      };
      _0x55f3a1 = requestAnimationFrame(_0x5122f5);
      _0x3d25cf = _0x320609 => {
        if (element.__v2HdClosing) {
          return;
        }
        if (!element.contains(_0x320609.target) && !element_27b8b5.contains(_0x320609.target)) {
          _0x59c036();
        }
      };
      document.addEventListener("pointerdown", _0x3d25cf, true);
    });
  }
}
