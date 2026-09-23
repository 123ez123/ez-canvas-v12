import { bindAIGenImageModelSelector, renderAIGenImageModelSelectorMarkup } from "../../aigenImage/modelSelector.js";
import { openCanvasGenerationEditor } from "../../shared/canvasGenerationEditor.js";
import { RH_IMAGE_DEPTH_MODEL_ID } from "../../../manifests/image/runninghub/runningHubImageDepthManifest.js";
import { IMAGE_DEPTH_TASK_TYPE, imageDepthText, submitImageDepthTask } from "./depthImageTask.js";
export function bindImageDepthAction(_0x85e746) {
  const {
    toolbarEl: toolbarEl,
    nodeId: nodeId,
    store: store,
    closeToolbarMoreMenu: closeToolbarMoreMenu,
    bindRunningHubToolbarTaskButton: bindRunningHubToolbarTaskButton,
    findRunningHubToolbarTaskForNode: findRunningHubToolbarTaskForNode,
    cancelRunningHubResultTask: cancelRunningHubResultTask,
    openDepthPanel = openCanvasGenerationEditor
  } = _0x85e746;
  const element_5d7abd = toolbarEl.querySelector(".act-depth-image");
  if (!element_5d7abd) {
    return;
  }
  let _0x352bd2 = false;
  bindRunningHubToolbarTaskButton({
    button: element_5d7abd,
    getTask: () => findRunningHubToolbarTaskForNode(nodeId, {
      models: [RH_IMAGE_DEPTH_MODEL_ID],
      taskTypes: [IMAGE_DEPTH_TASK_TYPE]
    }),
    cancelTask: _0x329610 => cancelRunningHubResultTask(_0x329610, {
      name: imageDepthText("cancelled")
    }),
    cancelTooltip: imageDepthText("cancel")
  });
  element_5d7abd.addEventListener("click", async event_219851 => {
    event_219851.stopPropagation();
    event_219851.preventDefault();
    if (_0x352bd2) {
      return;
    }
    _0x352bd2 = true;
    const currentProjectId = globalThis.window?.currentProjectId;
    let _0x11ba24 = false;
    const _0x6fdc9f = () => {
      _0x11ba24 = true;
    };
    window.addEventListener("aicanvas:active-canvas-changed", _0x6fdc9f);
    const _0x428fe3 = () => (store.getStateRaw?.() || store.getState()).nodes?.[nodeId];
    const _0x5ab4db = () => !_0x11ba24 && globalThis.window?.currentProjectId === currentProjectId && !!_0x428fe3();
    try {
      closeToolbarMoreMenu?.();
      window.v2FocusOnNode?.(nodeId);
      const _0x5c591d = await openDepthPanel({
        store: store,
        sourceNodeId: nodeId,
        modelId: RH_IMAGE_DEPTH_MODEL_ID,
        returnFocus: element_5d7abd,
        settingsKey: "imageDepthSettings",
        overlayDataKey: "imageDepthEditor",
        renderSelector: renderAIGenImageModelSelectorMarkup,
        bindSelector: bindAIGenImageModelSelector,
        selectorOptions: {
          allowedWorkflowModelIds: [RH_IMAGE_DEPTH_MODEL_ID],
          showSchemaControls: true
        }
      });
      if (!_0x5c591d || !_0x5ab4db()) {
        return;
      }
      element_5d7abd.setAttribute("aria-busy", "true");
      element_5d7abd.querySelector("svg")?.classList.add("v2-spinning");
      const _0x4a6e85 = await submitImageDepthTask(_0x85e746, _0x5c591d, _0x428fe3(), _0x5ab4db);
      if (_0x4a6e85?.status === "failed") {
        throw _0x4a6e85.error;
      }
    } catch (error_435da8) {
      window.showToast?.(error_435da8?.message || String(error_435da8), "error");
    } finally {
      _0x352bd2 = false;
      element_5d7abd.removeAttribute("aria-busy");
      element_5d7abd.querySelector("svg")?.classList.remove("v2-spinning");
      window.removeEventListener("aicanvas:active-canvas-changed", _0x6fdc9f);
    }
  });
}
