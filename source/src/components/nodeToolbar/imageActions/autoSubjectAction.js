import { t } from "../../../i18n/index.js";
import { createToolbarActionPopupAnchorPositionGetter, positionToolbarActionSubmenu, positionToolbarActionSubmenuAbove } from "../actionMenu.js";
import { showProviderApiKeyMissingToast } from "../../../modules/providerApiKeyMissingToast.js";
function autoSubjectText(_0x3b5d6e, _0x3f2c7d = {}) {
  return t("nodeToolbar.autoSubject." + _0x3b5d6e, _0x3f2c7d);
}
export function bindImageAutoSubjectAction(_0x54755d) {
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
    runRunninghubAiApp: runRunninghubAiApp,
    resumeRunninghubWorkflowTask: resumeRunninghubWorkflowTask,
    processInputImages: processInputImages,
    getProviderConfig: getProviderConfig,
    ensureConfig: ensureConfig,
    calcSafeSpawnPosNearNode: calcSafeSpawnPosNearNode,
    bindRunningHubToolbarTaskButton: bindRunningHubToolbarTaskButton,
    cancelRunningHubResultTask: cancelRunningHubResultTask,
    findRunningHubToolbarTaskForNode: findRunningHubToolbarTaskForNode,
    isRunningHubToolbarTaskCancelled: isRunningHubToolbarTaskCancelled,
    buildToolbarImageFields: buildToolbarImageFields,
    saveRemoteImageResultLocally: saveRemoteImageResultLocally,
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
  } = _0x54755d;
  const element_486039 = toolbarEl.querySelector(".act-auto-subject");
  if (element_486039) {
    const _0xafd792 = "rh-matting";
    const _0x597719 = "RH抠图";
    const _0x511a33 = "runninghub/2042329021530247170";
    const _0x2853b2 = [{
      key: "transparent",
      labelKey: "transparent"
    }, {
      key: "white",
      labelKey: "white"
    }, {
      key: "black",
      labelKey: "black"
    }, {
      key: "gray",
      labelKey: "gray"
    }];
    const _0x56c61f = () => autoSubjectText("modeLabel");
    const _0x5c2fca = _0x2b7675 => autoSubjectText("backgrounds." + _0x2b7675);
    const _0x184d3f = () => {
      element_486039.dataset.tooltip = autoSubjectText("buttonTooltip");
    };
    _0x184d3f();
    bindRunningHubToolbarTaskButton({
      button: element_486039,
      getTask: () => findRunningHubToolbarTaskForNode(nodeId, {
        models: [_0x511a33],
        taskTypes: ["image-auto-subject"],
        outputTextIncludes: [_0x597719, _0x56c61f()]
      }),
      cancelTask: _0x5f2755 => cancelRunningHubResultTask(_0x5f2755, {
        name: autoSubjectText("cancelledName"),
        outputText: autoSubjectText("cancelledOutput", {
          model: _0x56c61f()
        }),
        notifyMessage: autoSubjectText("cancelledToast")
      }),
      cancelTooltip: autoSubjectText("cancelTooltip")
    });
    let element_2988be = null;
    let element_5875ef = null;
    let element_30f3e3 = null;
    let _0x3a9dae = 0;
    let _0xc79010 = 0;
    let _0x1424a3 = 0;
    let _0x3ed4c9 = null;
    let _0xcc6619 = null;
    let _0x16b88c = null;
    const _0x290fb3 = () => {
      if (_0x1424a3) {
        clearTimeout(_0x1424a3);
      }
      _0x1424a3 = 0;
      if (_0xc79010) {
        cancelAnimationFrame(_0xc79010);
      }
      _0xc79010 = 0;
      if (_0xcc6619) {
        document.removeEventListener("pointerdown", _0xcc6619);
        _0xcc6619 = null;
      }
    };
    const _0x519f4c = () => {
      if (!element_5875ef) {
        return;
      }
      const _0x1fb87d = element_5875ef;
      element_5875ef = null;
      if (element_30f3e3) {
        element_30f3e3.classList.remove("is-open");
      }
      _0x290fb3();
      if (document.body.contains(_0x1fb87d)) {
        _0x1fb87d.remove();
      }
      if (element_30f3e3) {
        element_30f3e3.__v2SubjectSubOpen = false;
      }
    };
    const _0x50dfe6 = () => {
      if (!element_5875ef) {
        return;
      }
      element_5875ef.querySelectorAll(".v2-subject-bg-item").forEach(element_368d1c => {
        element_368d1c.__v2IsActive = false;
        element_368d1c.classList.remove("is-active");
      });
    };
    const _0x26d5d7 = () => {
      if (!element_2988be) {
        return;
      }
      const _0xfbc626 = element_2988be;
      element_2988be = null;
      element_30f3e3 = null;
      _0x519f4c();
      if (_0x3ed4c9) {
        document.removeEventListener("pointerdown", _0x3ed4c9);
        _0x3ed4c9 = null;
      }
      if (_0x16b88c) {
        toolbarEl.removeEventListener("pointerdown", _0x16b88c, true);
        _0x16b88c = null;
      }
      if (_0x3a9dae) {
        cancelAnimationFrame(_0x3a9dae);
      }
      _0x3a9dae = 0;
      if (!document.body.contains(_0xfbc626)) {
        return;
      }
      _0xfbc626.style.opacity = "0";
      _0xfbc626.style.pointerEvents = "none";
      _0xfbc626.style.transform = "translateY(10px)";
      setTimeout(() => {
        if (document.body.contains(_0xfbc626)) {
          _0xfbc626.remove();
        }
      }, 250);
    };
    const _0x20ad18 = () => {
      if (_0x1424a3) {
        clearTimeout(_0x1424a3);
      }
      _0x1424a3 = setTimeout(() => _0x519f4c(), 160);
    };
    const _0x124b07 = () => {
      if (_0x1424a3) {
        clearTimeout(_0x1424a3);
      }
      _0x1424a3 = 0;
    };
    const _0x4d00b3 = element_1f73c3 => {
      if (element_5875ef && document.body.contains(element_5875ef)) {
        _0x50dfe6();
        return element_5875ef;
      }
      const _0x2c8884 = document.querySelector(".v2-subject-submenu");
      if (_0x2c8884) {
        _0x2c8884.remove();
      }
      element_5875ef = document.createElement("div");
      element_5875ef.className = "v2-subject-submenu node-toolbar-action-submenu";
      element_1f73c3.classList.add("is-open");
      Object.assign(element_5875ef.style, {
        position: "fixed",
        opacity: "0",
        pointerEvents: "none"
      });
      const _0x475247 = () => {
        if (!element_5875ef || !document.body.contains(element_5875ef) || !document.body.contains(element_1f73c3)) {
          if (_0xc79010) {
            cancelAnimationFrame(_0xc79010);
          }
          _0xc79010 = 0;
          return;
        }
        const boundingClientRect = element_1f73c3.getBoundingClientRect();
        if (boundingClientRect.width <= 0 || boundingClientRect.height <= 0) {
          _0xc79010 = requestAnimationFrame(_0x475247);
          return;
        }
        positionToolbarActionSubmenu(element_1f73c3, element_5875ef);
        _0xc79010 = requestAnimationFrame(_0x475247);
      };
      _0xc79010 = requestAnimationFrame(_0x475247);
      element_5875ef.addEventListener("pointerenter", _0x8e5ae2 => {
        if (_0x8e5ae2.pointerType !== "mouse") {
          return;
        }
        _0x124b07();
      });
      element_5875ef.addEventListener("pointerleave", _0x45249c => {
        if (_0x45249c.pointerType !== "mouse") {
          return;
        }
        _0x20ad18();
      });
      const element = document.createElement("div");
      element.className = "node-toolbar-action-menu-title";
      element.textContent = autoSubjectText("chooseBackground");
      element_5875ef.appendChild(element);
      _0x2853b2.forEach(_0x53221e => {
        const element2 = document.createElement("div");
        element2.className = "v2-subject-bg-item node-toolbar-action-menu-item node-toolbar-action-submenu-item";
        element2.dataset.bgKey = _0x53221e.key;
        element2.textContent = _0x5c2fca(_0x53221e.key);
        element2.addEventListener("click", event_5beb52 => {
          event_5beb52.stopPropagation();
          const _0x54fcf0 = {
            transparent: 0,
            white: 1,
            black: 2,
            gray: 3
          };
          const _0x5f49cb = _0x54fcf0[_0x53221e.key];
          if (_0x5f49cb === undefined) {
            window.showToast?.(autoSubjectText("invalidBackground"), "error");
            return;
          }
          _0x519f4c();
          _0x26d5d7();
          (async () => {
            const _0xcc5787 = _0x5c2fca(_0x53221e.key);
            const _0x324196 = autoSubjectText("outputText", {
              model: _0x56c61f(),
              background: _0xcc5787
            });
            let _0x65c17a = null;
            let _0x36aea3 = "";
            let _0x5bbd9f = "";
            let _0x111183 = "";
            try {
              const nodeData = getNodeData() || {};
              const localPath = nodeData?.localPath || nodeData?.images && nodeData.images[nodeData.mainImageIndex || 0]?.localPath;
              const canvasImagePreviewUrl = localPathToUrl(localPath) || resolveCanvasImagePreviewUrl(nodeData);
              if (!canvasImagePreviewUrl) {
                window.showToast?.(autoSubjectText("noProcessableImage"), "error");
                return;
              }
              await ensureConfig();
              const providerConfig = getProviderConfig("runninghubwf");
              const _0x3a4e10 = String(providerConfig?.apiKey || "").trim();
              const _0x3b9d27 = String(providerConfig?.providerProfileId || "").trim();
              const _0x10a873 = String(providerConfig?.apiUrl || "").trim();
              if (!_0x3a4e10) {
                showProviderApiKeyMissingToast(autoSubjectText("apiKeyMissing"), {
                  providerId: _0x3b9d27 || "runninghubwf",
                  type: "error"
                });
                return;
              }
              const _0x2d4fc6 = store.getState().nodes[nodeId] || nodeData;
              if (!_0x2d4fc6) {
                window.showToast?.(autoSubjectText("sourceNodeMissing"), "error");
                return;
              }
              const apiInputRatioBasis = await resolveApiInputRatioBasis(_0x2d4fc6, canvasImagePreviewUrl);
              const {
                width: width,
                height: height
              } = calcDisplaySizeByMedia(apiInputRatioBasis.width, apiInputRatioBasis.height);
              const {
                x: x,
                y: y
              } = calcSafeSpawnPosNearNode(store.getState().nodes, _0x2d4fc6, width, height);
              const _0x543c7a = "source-image-subject-" + Date.now() + "-" + Math.random().toString(36).slice(2, 6);
              const response_2dece6 = await submitTask({
                sourceNodeId: _0x2d4fc6.id,
                trigger: "toolbar",
                taskType: "image-auto-subject",
                provider: "runninghubwf",
                adapterType: "workflow",
                modelId: _0x511a33,
                executionId: "runninghub.image-auto-subject",
                payload: {
                  apiKey: _0x3a4e10,
                  providerProfileId: _0x3b9d27,
                  runningHubApiUrl: _0x10a873,
                  bgIndex: _0x5f49cb,
                  imgUrl: canvasImagePreviewUrl,
                  inputBasis: apiInputRatioBasis,
                  outputText: _0x324196
                },
                cancellable: true,
                resumable: true,
                onTaskChange: notifyImageToolbarTaskChange,
                createTargetNode: ({
                  startedAt: _0x3fccbf,
                  startPatch: _0x10ff4e,
                  protocolPatch: _0x2f4679
                }) => buildSourceMediaNodePayload({
                  id: _0x543c7a,
                  type: "source-image",
                  x: x,
                  y: y,
                  width: width,
                  height: height,
                  needsAutoResize: false,
                  name: autoSubjectText("processingName"),
                  src: "",
                  outputText: _0x324196,
                  localPath: "",
                  fileName: "subject_" + Date.now() + ".png",
                  provider: "runninghubwf",
                  model: _0x511a33,
                  rhTaskUseOpenapiQuery: true,
                  ..._0x10ff4e,
                  ..._0x2f4679,
                  generationStartTime: _0x3fccbf,
                  rhTaskStartedAt: _0x3fccbf
                }),
                submit: async (_0xd4882c, _0x1a6479) => {
                  selectToolbarTaskNode(_0x1a6479.targetNodeId);
                  const _0x492d7e = await processInputImages([_0xd4882c.imgUrl], _0xd4882c.apiKey, {
                    applyInputQualityProfile: true,
                    provider: "runninghub",
                    apiUrl: _0xd4882c.runningHubApiUrl
                  });
                  const _0x427813 = String(_0x492d7e?.[0] || "").trim();
                  if (!_0x427813) {
                    throw new Error(autoSubjectText("uploadFailed"));
                  }
                  throwIfToolbarTaskCancelled(_0x1a6479.targetNodeId);
                  const _0x3565ea = await runRunninghubAiApp({
                    apiKey: _0xd4882c.apiKey,
                    providerProfileId: _0xd4882c.providerProfileId,
                    runningHubApiUrl: _0xd4882c.runningHubApiUrl,
                    appId: "2042329021530247170",
                    nodeInfoList: [{
                      nodeId: "5",
                      fieldName: "image",
                      fieldValue: _0x427813,
                      description: "上传图片"
                    }, {
                      nodeId: "7",
                      fieldName: "index",
                      fieldValue: _0x5f49cb,
                      description: "背景颜色"
                    }],
                    instanceType: "default",
                    usePersonalQueue: "false"
                  }, {
                    signal: _0x1a6479.signal,
                    runningHubWorkflowQueueLease: _0x1a6479.runningHubWorkflowQueueLease
                  });
                  const rhCode = parseRhCode(_0x3565ea);
                  if (rhCode !== null && rhCode !== 0) {
                    throw new Error(String(_0x3565ea?.msg || _0x3565ea?.message || autoSubjectText("createTaskFailed")));
                  }
                  const rhTaskId = parseRhTaskId(_0x3565ea);
                  if (rhTaskId) {
                    _0x1a6479.onTaskId(rhTaskId);
                  }
                  if (isRunningHubToolbarTaskCancelled(_0x1a6479.targetNodeId)) {
                    await cancelRunningHubRemoteTaskQuietly({
                      apiKey: _0xd4882c.apiKey,
                      taskId: rhTaskId,
                      label: "AutoSubject",
                      providerProfileId: _0xd4882c.providerProfileId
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
                        resultUrl: extractFirstImageUrl(_0x3565ea)
                      }
                    };
                  }
                },
                poll: async ({
                  taskId: _0xa8853,
                  signal: _0x498b02,
                  targetNodeId: _0xf66b9f,
                  payload: _0x5e6fed
                }) => {
                  const _0x36a32f = _0xa8853 ? await resumeRunninghubWorkflowTask({
                    apiKey: _0x5e6fed.apiKey,
                    taskId: _0xa8853,
                    providerProfileId: _0x5e6fed.providerProfileId,
                    runningHubApiUrl: _0x5e6fed.runningHubApiUrl
                  }, {
                    signal: _0x498b02,
                    useOpenapiQuery: true,
                    taskKind: "image"
                  }) : null;
                  const firstImageUrl = extractFirstImageUrl(_0x36a32f);
                  throwIfToolbarTaskCancelled(_0xf66b9f);
                  if (!firstImageUrl) {
                    throw new Error(autoSubjectText("missingResultImage"));
                  }
                  return {
                    resultUrl: firstImageUrl
                  };
                },
                cancel: ({
                  taskId: _0x5269ab
                }) => cancelRunningHubRemoteTaskQuietly({
                  apiKey: _0x3a4e10,
                  taskId: _0x5269ab,
                  label: "AutoSubject",
                  providerProfileId: _0x3b9d27
                }),
                resultBuilder: async (_0x2f8f90, _0x24cd14) => {
                  const _0x4ab61d = String(_0x2f8f90?.resultUrl || "").trim();
                  if (!_0x4ab61d) {
                    throw new Error(autoSubjectText("missingResultImage"));
                  }
                  _0x36aea3 = _0x4ab61d;
                  let toolbarImageFields = buildToolbarImageFields({
                    localPath: "",
                    resultUrl: _0x4ab61d,
                    thumbUrl: _0x4ab61d
                  });
                  _0x5bbd9f = _0x4ab61d;
                  _0x111183 = "";
                  try {
                    const _0x22dd71 = await saveRemoteImageResultLocally(_0x4ab61d, {
                      projectId: window.currentProjectId || "default_v2_project"
                    });
                    toolbarImageFields = _0x22dd71.fields;
                    _0x5bbd9f = _0x22dd71.thumbUrl || _0x4ab61d;
                    _0x111183 = _0x22dd71.localPath || "";
                  } catch (error_57d49a) {
                    console.warn("[AutoSubject] saveRemoteImageLocally failed:", error_57d49a);
                  }
                  _0x65c17a = await resolveFinalResultDisplaySize(apiInputRatioBasis, {
                    localPath: _0x111183,
                    imageUrl: _0x4ab61d,
                    sourceUrl: _0x4ab61d,
                    thumbUrl: _0x5bbd9f,
                    src: _0x5bbd9f || _0x4ab61d
                  });
                  if (!_0x111183) {
                    throw createLocalSaveFailureError();
                  }
                  const _0x5dae1a = {
                    subjectDetectMode: _0xafd792,
                    subjectDetectBackground: _0x53221e.key
                  };
                  if (typeof _0x24cd14.updateNode === "function") {
                    _0x24cd14.updateNode(nodeId, _0x5dae1a, {
                      allowMissing: true
                    });
                  } else {
                    store.updateNodeData(nodeId, _0x5dae1a);
                  }
                  return {
                    name: autoSubjectText("resultName"),
                    ...buildImageGenerationResultPatch(toolbarImageFields, {
                      startedAt: _0x24cd14.startedAt
                    }),
                    ...toolbarImageFields,
                    fileName: "subject_" + Date.now() + ".png",
                    width: _0x65c17a.width,
                    height: _0x65c17a.height,
                    outputText: _0x324196
                  };
                },
                failureBuilder: async (_0x19f45d, _0x54f16f) => {
                  const _0x26f7a0 = _0x19f45d instanceof Error ? _0x19f45d.message : String(_0x19f45d || autoSubjectText("unknownError"));
                  if (isLocalSaveFailure(_0x19f45d)) {
                    _0x65c17a ||= await resolveFinalResultDisplaySize(apiInputRatioBasis, {
                      localPath: _0x111183,
                      imageUrl: _0x36aea3,
                      sourceUrl: _0x36aea3,
                      thumbUrl: _0x5bbd9f,
                      src: _0x5bbd9f || _0x36aea3
                    });
                    return {
                      name: autoSubjectText("resultName"),
                      ...buildClearedImageMediaFields(),
                      fileName: "subject_" + Date.now() + ".png",
                      width: _0x65c17a.width,
                      height: _0x65c17a.height,
                      outputText: _0x324196,
                      ...buildImageGenerationFailurePatch({
                        error: IMAGE_LOCAL_SAVE_FAILURE_MESSAGE,
                        startedAt: _0x54f16f.startedAt
                      }),
                      rhStatusMessage: IMAGE_LOCAL_SAVE_FAILURE_MESSAGE
                    };
                  }
                  return {
                    name: autoSubjectText("failedName"),
                    ...buildImageGenerationFailurePatch({
                      error: _0x26f7a0,
                      startedAt: _0x54f16f.startedAt
                    }),
                    outputText: autoSubjectText("outputTextWithError", {
                      outputText: _0x324196,
                      error: _0x26f7a0
                    })
                  };
                },
                cancelledBuilder: () => ({
                  name: autoSubjectText("cancelledName"),
                  outputText: autoSubjectText("cancelledOutput", {
                    model: _0x56c61f()
                  })
                })
              });
              _0x184d3f();
              if (response_2dece6.status === "success") {
                window.showToast?.(autoSubjectText("completed", {
                  background: _0xcc5787
                }), "success");
              } else if (response_2dece6.status === "failed") {
                if (isLocalSaveFailure(response_2dece6.error)) {
                  window.showToast?.("⚠️ " + IMAGE_LOCAL_SAVE_FAILURE_MESSAGE, "warn");
                } else {
                  const _0x26a472 = response_2dece6.error instanceof Error ? response_2dece6.error.message : String(response_2dece6.error || autoSubjectText("unknownError"));
                  window.showToast?.(autoSubjectText("failedWithError", {
                    error: _0x26a472
                  }), "error");
                }
              } else if (response_2dece6.status === "cancelled") {
                window.showToast?.(autoSubjectText("cancelledToast"), "info");
              }
            } catch (error_c5bd3a) {
              const _0x6d1a1c = error_c5bd3a instanceof Error ? error_c5bd3a.message : String(error_c5bd3a || autoSubjectText("unknownError"));
              if (isToolbarCancelledError(error_c5bd3a)) {
                window.showToast?.(autoSubjectText("cancelledToast"), "info");
                return;
              }
              window.showToast?.(autoSubjectText("failedWithError", {
                error: _0x6d1a1c
              }), "error");
            }
          })();
        });
        element_5875ef.appendChild(element2);
      });
      document.body.appendChild(element_5875ef);
      _0x50dfe6();
      element_5875ef.offsetHeight;
      element_5875ef.style.opacity = "1";
      element_5875ef.style.pointerEvents = "auto";
      _0xcc6619 = _0x8a2741 => {
        if (!element_5875ef) {
          return;
        }
        if (!element_5875ef.contains(_0x8a2741.target) && !element_1f73c3.contains(_0x8a2741.target)) {
          _0x519f4c();
        }
      };
      document.addEventListener("pointerdown", _0xcc6619);
      return element_5875ef;
    };
    const _0x28d360 = () => {
      if (element_2988be && document.body.contains(element_2988be)) {
        return element_2988be;
      }
      const _0x22cd38 = document.querySelector(".v2-hd-popup");
      if (_0x22cd38) {
        if (typeof _0x22cd38.__v2HdClose === "function") {
          _0x22cd38.__v2HdClose();
        } else {
          _0x22cd38.remove();
        }
      }
      const _0x46c299 = document.querySelector(".v2-subject-popup");
      if (_0x46c299) {
        if (typeof _0x46c299.__v2SubjectClose === "function") {
          _0x46c299.__v2SubjectClose();
        } else {
          _0x46c299.remove();
        }
      }
      element_2988be = document.createElement("div");
      element_2988be.className = "v2-subject-popup node-toolbar-action-menu";
      const toolbarActionPopupAnchorPositionGetter = createToolbarActionPopupAnchorPositionGetter(element_486039);
      const _0x2a0770 = toolbarActionPopupAnchorPositionGetter();
      Object.assign(element_2988be.style, {
        position: "fixed",
        left: _0x2a0770.left + "px",
        top: _0x2a0770.top + "px",
        transform: "translateY(10px)",
        opacity: "0",
        pointerEvents: "none"
      });
      const element = document.createElement("div");
      element.className = "node-toolbar-action-menu-title";
      element.textContent = autoSubjectText("chooseMode");
      element_2988be.appendChild(element);
      element_30f3e3 = document.createElement("div");
      element_30f3e3.className = "node-toolbar-action-menu-item";
      const element2 = document.createElement("div");
      element2.className = "node-toolbar-action-menu-icon";
      const element3 = document.createElement("img");
      element3.className = "node-toolbar-action-provider-logo";
      element3.src = "images/RH.png";
      element3.alt = "runninghub";
      element2.appendChild(element3);
      element_30f3e3.appendChild(element2);
      const element4 = document.createElement("div");
      element4.className = "node-toolbar-action-menu-body";
      const element5 = document.createElement("span");
      element5.className = "node-toolbar-action-menu-item-title";
      element5.textContent = _0x56c61f();
      element4.appendChild(element5);
      const element6 = document.createElement("span");
      element6.className = "node-toolbar-action-menu-item-desc";
      element6.textContent = autoSubjectText("modeDesc");
      element4.appendChild(element6);
      element_30f3e3.appendChild(element4);
      const element7 = document.createElement("div");
      element7.className = "node-toolbar-action-caret";
      element7.innerHTML = "&gt;";
      element_30f3e3.appendChild(element7);
      element_30f3e3.__v2LastPointerType = "mouse";
      element_30f3e3.__v2SubjectSubOpen = false;
      element_30f3e3.addEventListener("pointerdown", _0xb0d0b8 => {
        element_30f3e3.__v2LastPointerType = _0xb0d0b8.pointerType || "mouse";
      });
      element_30f3e3.addEventListener("click", event_387e32 => {
        event_387e32.stopPropagation();
        if (element_30f3e3.__v2LastPointerType === "touch") {
          if (element_5875ef && document.body.contains(element_5875ef)) {
            _0x519f4c();
          } else {
            _0x4d00b3(element_30f3e3);
            element_30f3e3.__v2SubjectSubOpen = true;
          }
          return;
        }
        _0x4d00b3(element_30f3e3);
        element_30f3e3.__v2SubjectSubOpen = true;
      });
      element_30f3e3.addEventListener("pointerenter", _0x525be2 => {
        if (_0x525be2.pointerType !== "mouse") {
          return;
        }
        _0x124b07();
        _0x4d00b3(element_30f3e3);
        element_30f3e3.__v2SubjectSubOpen = true;
      });
      element_30f3e3.addEventListener("pointerleave", _0x1a6412 => {
        if (_0x1a6412.pointerType !== "mouse") {
          return;
        }
        _0x20ad18();
      });
      element_2988be.appendChild(element_30f3e3);
      document.body.appendChild(element_2988be);
      positionToolbarActionSubmenuAbove(toolbarActionPopupAnchorPositionGetter(), element_2988be);
      element_2988be.offsetHeight;
      element_2988be.style.pointerEvents = "auto";
      element_2988be.style.opacity = "1";
      element_2988be.style.transform = "translateY(0)";
      element_2988be.__v2SubjectClose = _0x26d5d7;
      const _0xd3a80d = () => {
        if (!document.body.contains(element_2988be) || !document.body.contains(element_486039)) {
          if (_0x3a9dae) {
            cancelAnimationFrame(_0x3a9dae);
          }
          _0x3a9dae = 0;
          return;
        }
        if (!toolbarActionPopupAnchorPositionGetter.hasVisibleAnchor()) {
          _0x3a9dae = requestAnimationFrame(_0xd3a80d);
          return;
        }
        positionToolbarActionSubmenuAbove(toolbarActionPopupAnchorPositionGetter(), element_2988be);
        _0x3a9dae = requestAnimationFrame(_0xd3a80d);
      };
      _0x3a9dae = requestAnimationFrame(_0xd3a80d);
      _0x3ed4c9 = _0x440f7f => {
        if (!element_2988be) {
          return;
        }
        const _0x46be81 = element_2988be.contains(_0x440f7f.target);
        const _0x553c39 = element_5875ef && element_5875ef.contains(_0x440f7f.target);
        if (!_0x46be81 && !_0x553c39 && _0x440f7f.target !== element_486039) {
          _0x26d5d7();
        }
      };
      _0x16b88c = _0x5cb445 => {
        if (!element_2988be) {
          return;
        }
        const element_4edc59 = _0x5cb445.target?.closest?.(".ftb-btn");
        if (!element_4edc59) {
          return;
        }
        if (element_4edc59.classList.contains("act-auto-subject")) {
          return;
        }
        _0x26d5d7();
      };
      setTimeout(() => {
        if (_0x3ed4c9) {
          document.addEventListener("pointerdown", _0x3ed4c9);
        }
      }, 10);
      if (_0x16b88c) {
        toolbarEl.addEventListener("pointerdown", _0x16b88c, true);
      }
      return element_2988be;
    };
    element_486039.addEventListener("click", event_9ef91a => {
      event_9ef91a.stopPropagation();
      event_9ef91a.preventDefault();
      if (element_2988be && document.body.contains(element_2988be)) {
        _0x26d5d7();
        return;
      }
      _0x28d360();
    });
  }
}
