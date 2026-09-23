import { t } from "../../../i18n/index.js";
import { showProviderApiKeyMissingToast } from "../../../modules/providerApiKeyMissingToast.js";
const PANORAMA360_LEGACY_LABELS = Object.freeze(["360°全景图", "360全景图"]);
function panorama360Text(_0x41764f, _0x3a0727 = {}) {
  return t("nodeToolbar.panorama360." + _0x41764f, _0x3a0727);
}
function uniqueList(_0x3446db) {
  return Array.from(new Set(_0x3446db.map(_0x450c21 => String(_0x450c21 || "").trim()).filter(Boolean)));
}
function panorama360OutputText({
  status = "",
  error = ""
} = {}) {
  const _0x5f3c88 = panorama360Text("outputText", {
    model: panorama360Text("modelLabel")
  });
  const _0x2cd8d5 = status ? panorama360Text("outputTextWithStatus", {
    outputText: _0x5f3c88,
    status: status
  }) : _0x5f3c88;
  if (error) {
    return panorama360Text("outputTextWithError", {
      outputText: _0x2cd8d5,
      error: error
    });
  } else {
    return _0x2cd8d5;
  }
}
export function bindImagePanorama360Action(_0x20ff60) {
  const {
    toolbarEl: toolbarEl,
    nodeId: nodeId,
    getNodeData: getNodeData,
    store: store,
    submitTask: submitTask,
    buildSourceMediaNodePayload: buildSourceMediaNodePayload,
    resolveCanvasImagePreviewUrl: resolveCanvasImagePreviewUrl,
    localPathToUrl: localPathToUrl,
    buildImageGenerationFailurePatch: buildImageGenerationFailurePatch,
    buildImageGenerationResultPatch: buildImageGenerationResultPatch,
    calcDisplaySizeByMedia: calcDisplaySizeByMedia,
    resumeRunningHubImageTask: resumeRunningHubImageTask,
    runRunninghubAiApp: runRunninghubAiApp,
    processInputImages: processInputImages,
    getProviderConfig: getProviderConfig,
    ensureConfig: ensureConfig,
    calcSafeSpawnPosNearNode: calcSafeSpawnPosNearNode,
    bindRunningHubToolbarTaskButton: bindRunningHubToolbarTaskButton,
    cancelRunningHubResultTask: cancelRunningHubResultTask,
    findRunningHubToolbarTaskForNode: findRunningHubToolbarTaskForNode,
    isRunningHubToolbarTaskCancelled: isRunningHubToolbarTaskCancelled,
    buildToolbarImageFields: buildToolbarImageFields,
    saveOutputImageResult: saveOutputImageResult,
    extractFirstImageUrl: extractFirstImageUrl,
    parseRhCode: parseRhCode,
    parseRhTaskId: parseRhTaskId,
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
  } = _0x20ff60;
  const element_1f4d3d = toolbarEl.querySelector(".act-panorama-360");
  if (element_1f4d3d) {
    const _0x414f7c = "2044874075721441281";
    const _0x248703 = "runninghub/" + _0x414f7c;
    const _0x4a7ef4 = "147";
    let _0x12c67a = false;
    const _0x428206 = _0xacab8c => {
      _0x12c67a = !!_0xacab8c;
      element_1f4d3d.style.opacity = _0xacab8c ? "0.65" : "1";
      const element_45fb04 = element_1f4d3d.querySelector("svg");
      if (element_45fb04) {
        if (_0xacab8c) {
          element_45fb04.classList.add("v2-spinning");
        } else {
          element_45fb04.classList.remove("v2-spinning");
        }
      }
    };
    bindRunningHubToolbarTaskButton({
      button: element_1f4d3d,
      getTask: () => findRunningHubToolbarTaskForNode(nodeId, {
        models: [_0x248703],
        taskTypes: ["image-panorama-360"],
        outputTextIncludes: uniqueList([...PANORAMA360_LEGACY_LABELS, panorama360Text("modelLabel")]),
        nameIncludes: uniqueList([...PANORAMA360_LEGACY_LABELS, panorama360Text("resultName")])
      }),
      cancelTask: _0xe12778 => cancelRunningHubResultTask(_0xe12778, {
        name: panorama360Text("cancelledName"),
        outputText: panorama360OutputText({
          status: panorama360Text("status.cancelled")
        }),
        notifyMessage: panorama360Text("cancelledToast")
      }),
      cancelTooltip: panorama360Text("cancelTooltip")
    });
    element_1f4d3d.addEventListener("click", event_814c16 => {
      event_814c16.stopPropagation();
      event_814c16.preventDefault();
      if (_0x12c67a) {
        window.showToast?.(panorama360Text("busy"), "info");
        return;
      }
      (async () => {
        let _0x2633a1 = null;
        let _0x44e67d = "";
        let _0x2df28a = "";
        let _0x2463ef = "";
        let _0xf44795 = null;
        try {
          _0x428206(true);
          const nodeData = getNodeData() || {};
          const localPath = nodeData?.localPath || nodeData?.images && nodeData.images[nodeData.mainImageIndex || 0]?.localPath;
          const canvasImagePreviewUrl = localPathToUrl(localPath) || resolveCanvasImagePreviewUrl(nodeData);
          if (!canvasImagePreviewUrl) {
            window.showToast?.(panorama360Text("noProcessableImage"), "error");
            return;
          }
          await ensureConfig();
          const providerConfig = getProviderConfig("runninghubwf");
          const _0x4db453 = String(providerConfig?.apiKey || "").trim();
          const _0x56431d = String(providerConfig?.providerProfileId || "").trim();
          const _0x465a0a = String(providerConfig?.apiUrl || "").trim();
          if (!_0x4db453) {
            showProviderApiKeyMissingToast(panorama360Text("apiKeyMissing"), {
              providerId: _0x56431d || "runninghubwf",
              type: "error"
            });
            return;
          }
          const _0x1ac1da = store.getState().nodes[nodeId] || nodeData;
          if (!_0x1ac1da) {
            window.showToast?.(panorama360Text("sourceNodeMissing"), "error");
            return;
          }
          const apiInputRatioBasis = await resolveApiInputRatioBasis(_0x1ac1da, canvasImagePreviewUrl);
          const {
            width: width,
            height: height
          } = calcDisplaySizeByMedia(apiInputRatioBasis.width, apiInputRatioBasis.height);
          const {
            x: x,
            y: y
          } = calcSafeSpawnPosNearNode(store.getState().nodes, _0x1ac1da, width, height);
          const _0x3efdad = "source-image-panorama-360-" + Date.now() + "-" + Math.random().toString(36).slice(2, 6);
          const _0x58f2ca = panorama360OutputText();
          const response_24620d = await submitTask({
            sourceNodeId: _0x1ac1da.id,
            trigger: "toolbar",
            taskType: "image-panorama-360",
            provider: "runninghubwf",
            adapterType: "workflow",
            modelId: _0x248703,
            executionId: "runninghub.image-panorama-360",
            payload: {
              apiKey: _0x4db453,
              providerProfileId: _0x56431d,
              runningHubApiUrl: _0x465a0a,
              imgUrl: canvasImagePreviewUrl,
              inputBasis: apiInputRatioBasis,
              outputText: _0x58f2ca
            },
            cancellable: true,
            resumable: true,
            onTaskChange: notifyImageToolbarTaskChange,
            createTargetNode: ({
              startedAt: _0x13f120,
              startPatch: _0x1573da,
              protocolPatch: _0x478d23
            }) => buildSourceMediaNodePayload({
              id: _0x3efdad,
              type: "source-image",
              x: x,
              y: y,
              width: width,
              height: height,
              needsAutoResize: false,
              name: panorama360Text("processingName"),
              src: "",
              outputText: _0x58f2ca,
              localPath: "",
              fileName: "panorama_360_" + Date.now() + ".png",
              provider: "runninghubwf",
              model: _0x248703,
              rhTaskUseOpenapiQuery: true,
              ..._0x1573da,
              ..._0x478d23,
              generationStartTime: _0x13f120,
              rhTaskStartedAt: _0x13f120
            }),
            submit: async (_0x438b8e, _0x57a191) => {
              selectToolbarTaskNode(_0x57a191.targetNodeId);
              const _0x42802b = await processInputImages([_0x438b8e.imgUrl], _0x438b8e.apiKey, {
                applyInputQualityProfile: true,
                provider: "runninghub",
                apiUrl: _0x438b8e.runningHubApiUrl
              });
              const _0x17ed23 = String(_0x42802b?.[0] || "").trim();
              if (!_0x17ed23) {
                throw new Error(panorama360Text("uploadFailed"));
              }
              throwIfToolbarTaskCancelled(_0x57a191.targetNodeId);
              const _0x54c105 = await runRunninghubAiApp({
                apiKey: _0x438b8e.apiKey,
                providerProfileId: _0x438b8e.providerProfileId,
                runningHubApiUrl: _0x438b8e.runningHubApiUrl,
                appId: _0x414f7c,
                nodeInfoList: [{
                  nodeId: _0x4a7ef4,
                  fieldName: "image",
                  fieldValue: _0x17ed23,
                  description: "image"
                }],
                instanceType: "default",
                usePersonalQueue: "false"
              }, {
                signal: _0x57a191.signal,
                runningHubWorkflowQueueLease: _0x57a191.runningHubWorkflowQueueLease
              });
              const rhCode = parseRhCode(_0x54c105);
              if (rhCode !== null && rhCode !== 0) {
                throw new Error(String(_0x54c105?.msg || _0x54c105?.message || panorama360Text("createTaskFailed")));
              }
              const rhTaskId = parseRhTaskId(_0x54c105);
              if (rhTaskId) {
                _0x57a191.onTaskId(rhTaskId);
              }
              if (isRunningHubToolbarTaskCancelled(_0x57a191.targetNodeId)) {
                await cancelRunningHubRemoteTaskQuietly({
                  apiKey: _0x438b8e.apiKey,
                  taskId: rhTaskId,
                  label: "Panorama360",
                  providerProfileId: _0x438b8e.providerProfileId
                });
                throw createToolbarCancelledError();
              }
              if (rhTaskId) {
                return {
                  taskId: rhTaskId
                };
              } else {
                return {
                  result: {
                    resultUrl: extractFirstImageUrl(_0x54c105)
                  }
                };
              }
            },
            poll: async ({
              taskId: _0x56d570,
              targetNodeId: _0xb6035b
            }) => {
              const _0x13e532 = await resumeRunningHubImageTask(_0x56d570, {
                provider: "runninghubwf",
                model: _0x248703,
                apiKey: _0x4db453,
                providerProfileId: _0x56431d,
                rhProviderProfileId: _0x56431d,
                runningHubApiUrl: _0x465a0a
              }, {
                useOpenapiQuery: true,
                softTimeout: true
              });
              if (_0x13e532?.pending) {
                return _0x13e532;
              }
              throwIfToolbarTaskCancelled(_0xb6035b);
              const _0x238d0a = _0x13e532?.isBatch && Array.isArray(_0x13e532.images) ? _0x13e532.images[0] : _0x13e532;
              if (!_0x238d0a || _0x238d0a.error) {
                throw new Error(String(_0x238d0a?.error || panorama360Text("missingResultImage")));
              }
              const _0x704354 = String(_0x238d0a.sourceUrl || _0x238d0a.imageUrl || _0x238d0a.thumbUrl || _0x238d0a.src || "").trim();
              if (!_0x704354) {
                throw new Error(panorama360Text("missingResultImage"));
              }
              return {
                resultUrl: _0x704354,
                resumedImage: _0x238d0a
              };
            },
            cancel: ({
              taskId: _0x3496aa
            }) => cancelRunningHubRemoteTaskQuietly({
              apiKey: _0x4db453,
              taskId: _0x3496aa,
              label: "Panorama360",
              providerProfileId: _0x56431d
            }),
            resultBuilder: async (_0x457c23, _0x531663) => {
              const _0x1b9a35 = String(_0x457c23?.resultUrl || "").trim();
              if (!_0x1b9a35) {
                throw new Error(panorama360Text("missingResultImage"));
              }
              _0x44e67d = _0x1b9a35;
              _0xf44795 = _0x457c23?.resumedImage || null;
              let _0x32f7b4;
              try {
                _0x32f7b4 = await saveOutputImageResult(_0x1b9a35, {
                  resumedImage: _0xf44795,
                  ext: "png",
                  includeSrc: true,
                  taskKey: _0x531663.taskId ? "runninghubwf:image:" + _0x531663.taskId : ""
                });
              } catch (error_924c43) {
                console.warn("[Panorama360] saveOutputFromUrlToServer failed:", error_924c43);
                _0x32f7b4 = {
                  localPath: "",
                  thumbUrl: _0x1b9a35,
                  fields: buildToolbarImageFields({
                    localPath: "",
                    resultUrl: _0x1b9a35,
                    thumbUrl: _0x1b9a35,
                    includeSrc: true
                  })
                };
              }
              _0x2df28a = _0x32f7b4.thumbUrl || _0x1b9a35;
              _0x2463ef = _0x32f7b4.localPath || "";
              const fields = _0x32f7b4.fields;
              _0x2633a1 = await resolveFinalResultDisplaySize(apiInputRatioBasis, {
                localPath: _0x2463ef,
                imageUrl: _0x2df28a || _0x1b9a35,
                sourceUrl: _0x1b9a35,
                thumbUrl: _0x2df28a,
                src: _0x2df28a || _0x1b9a35
              });
              if (!_0x2463ef) {
                throw createLocalSaveFailureError();
              }
              return {
                name: panorama360Text("resultName"),
                ...buildImageGenerationResultPatch(fields, {
                  startedAt: _0x531663.startedAt
                }),
                ...fields,
                sourceUrl: _0x1b9a35 || fields.sourceUrl || "",
                fileName: _0xf44795?.fileName || fields.fileName || "panorama_360_" + Date.now() + ".png",
                width: _0x2633a1.width,
                height: _0x2633a1.height,
                outputText: _0x58f2ca
              };
            },
            failureBuilder: async (_0x2a27dd, _0x283409) => {
              const _0x3a5a1a = _0x2a27dd instanceof Error ? _0x2a27dd.message : String(_0x2a27dd || panorama360Text("unknownError"));
              if (isLocalSaveFailure(_0x2a27dd)) {
                _0x2633a1 ||= await resolveFinalResultDisplaySize(apiInputRatioBasis, {
                  localPath: _0x2463ef,
                  imageUrl: _0x2df28a || _0x44e67d,
                  sourceUrl: _0x44e67d,
                  thumbUrl: _0x2df28a,
                  src: _0x2df28a || _0x44e67d
                });
                return {
                  name: panorama360Text("resultName"),
                  ...buildClearedImageMediaFields(),
                  fileName: "panorama_360_" + Date.now() + ".png",
                  width: _0x2633a1.width,
                  height: _0x2633a1.height,
                  outputText: _0x58f2ca,
                  ...buildImageGenerationFailurePatch({
                    error: IMAGE_LOCAL_SAVE_FAILURE_MESSAGE,
                    startedAt: _0x283409.startedAt
                  }),
                  rhStatusMessage: IMAGE_LOCAL_SAVE_FAILURE_MESSAGE
                };
              }
              return {
                name: panorama360Text("failedName"),
                ...buildImageGenerationFailurePatch({
                  error: _0x3a5a1a,
                  startedAt: _0x283409.startedAt
                }),
                outputText: panorama360Text("outputTextWithError", {
                  outputText: _0x58f2ca,
                  error: _0x3a5a1a
                })
              };
            },
            cancelledBuilder: () => ({
              name: panorama360Text("cancelledName"),
              outputText: panorama360OutputText({
                status: panorama360Text("status.cancelled")
              })
            })
          });
          if (response_24620d.status === "success") {
            window.showToast?.(panorama360Text("successToast"), "success");
          } else if (response_24620d.status === "pending") {
            window.showToast?.(panorama360Text("pendingToast"), "info");
          } else if (response_24620d.status === "failed") {
            if (isLocalSaveFailure(response_24620d.error)) {
              window.showToast?.("⚠️ " + IMAGE_LOCAL_SAVE_FAILURE_MESSAGE, "warn");
            } else {
              const _0x2e40e0 = response_24620d.error instanceof Error ? response_24620d.error.message : String(response_24620d.error || panorama360Text("unknownError"));
              window.showToast?.(panorama360Text("failedWithError", {
                error: _0x2e40e0
              }), "error");
            }
          } else if (response_24620d.status === "cancelled") {
            window.showToast?.(panorama360Text("cancelledToast"), "info");
          }
        } catch (error_146edb) {
          const _0x2461e9 = error_146edb instanceof Error ? error_146edb.message : String(error_146edb || panorama360Text("unknownError"));
          if (isToolbarCancelledError(error_146edb)) {
            window.showToast?.(panorama360Text("cancelledToast"), "info");
            return;
          }
          window.showToast?.(panorama360Text("failedWithError", {
            error: _0x2461e9
          }), "error");
        } finally {
          _0x428206(false);
        }
      })();
    });
  }
}
