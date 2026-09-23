import { openImageHdEditor } from "./imageHdEditor.js";
import { imageHdText, imageHdOutputText, submitImageHdTask } from "./imageHdTask.js";
import { getImageHdModelIds } from "../../../modules/imageHdModelMenu.js";
export function bindImageHdAction(_0x2aff59) {
  const {
    toolbarEl: toolbarEl,
    nodeId: nodeId,
    store: store,
    _hdTaskMachine: _hdTaskMachine,
    _hdState: _hdState,
    bindRunningHubToolbarTaskButton: bindRunningHubToolbarTaskButton,
    findRunningHubToolbarTaskForNode: findRunningHubToolbarTaskForNode,
    cancelRunningHubResultTask: cancelRunningHubResultTask,
    closeToolbarMoreMenu: closeToolbarMoreMenu,
    openHdPanel = openImageHdEditor,
    submitHdTask = submitImageHdTask
  } = _0x2aff59;
  const _0x209957 = _0x3b296a => {
    const outputText = (store.getStateRaw?.() || store.getState()).nodes?.[_0x3b296a]?.outputText;
    if (outputText) {
      return imageHdText("outputTextWithStatus", {
        outputText: outputText,
        status: imageHdText("status.cancelled")
      });
    } else {
      return imageHdOutputText({
        status: imageHdText("status.cancelled")
      });
    }
  };
  let _0x3e320a = false;
  const element_5c5da6 = toolbarEl.querySelector(".act-hd");
  if (element_5c5da6) {
    _hdTaskMachine.bindButton(element_5c5da6);
    bindRunningHubToolbarTaskButton({
      button: element_5c5da6,
      getTask: () => findRunningHubToolbarTaskForNode(nodeId, {
        models: getImageHdModelIds(),
        taskTypes: ["image-hd"],
        outputTextIncludes: [imageHdText("modelLabel"), "RH高清放大"]
      }),
      cancelTask: async _0x361651 => {
        try {
          if (_hdState.active && String(_hdState.outNodeId || "") === _0x361651.outId) {
            try {
              await _hdTaskMachine.cancel();
            } catch (error_4df892) {
              console.warn("[ImageHD] cancel request failed:", error_4df892);
            }
          }
          return await cancelRunningHubResultTask(_0x361651, {
            name: imageHdText("cancelledName"),
            outputText: _0x209957(_0x361651.outId),
            notifyMessage: imageHdText("cancelledToast")
          });
        } finally {
          if (_hdState.active && String(_hdState.outNodeId || "") === _0x361651.outId) {
            _hdTaskMachine.reset(element_5c5da6);
          }
        }
      },
      cancelTooltip: imageHdText("cancelTooltip")
    });
    element_5c5da6.addEventListener("click", async event_29f0e3 => {
      event_29f0e3.stopPropagation();
      event_29f0e3.preventDefault();
      if (_hdState.active) {
        (async () => {
          let _0xf5fb27 = null;
          try {
            const _0x54f057 = _hdState.outNodeId ? {
              outId: _hdState.outNodeId,
              targetNodeId: _hdState.outNodeId,
              taskId: _hdState.taskId,
              apiKey: _hdState.apiKey,
              sourceNodeId: nodeId
            } : null;
            if (_0x54f057) {
              await cancelRunningHubResultTask(_0x54f057, {
                name: imageHdText("cancelledName"),
                outputText: _0x209957(_0x54f057.outId),
                notifyMessage: imageHdText("cancelledToast")
              });
            } else {
              await _hdTaskMachine.cancel();
              window.showToast?.(imageHdText("taskCancelled"), "info");
            }
          } catch (error_227471) {
            _0xf5fb27 = error_227471;
          }
          try {
            if (_0xf5fb27) {
              console.warn("[ImageHD] cancel request failed:", _0xf5fb27);
            }
          } finally {
            _hdTaskMachine.reset(element_5c5da6);
          }
        })();
        return;
      }
      if (_0x3e320a) {
        return;
      }
      _0x3e320a = true;
      const currentProjectId = window.currentProjectId;
      let _0x38e52e = false;
      const _0x26422e = () => {
        _0x38e52e = true;
      };
      const _0x3a5e0f = () => !_0x38e52e && window.currentProjectId === currentProjectId && !!(store.getStateRaw?.() || store.getState()).nodes?.[nodeId];
      window.addEventListener("aicanvas:active-canvas-changed", _0x26422e);
      try {
        closeToolbarMoreMenu?.();
        const _0x4982b9 = await openHdPanel({
          store: store,
          sourceNodeId: nodeId,
          returnFocus: element_5c5da6
        });
        if (!_0x4982b9 || !_0x3a5e0f()) {
          return;
        }
        await submitHdTask(_0x2aff59, _0x4982b9, _0x3a5e0f);
      } catch (error_284710) {
        window.showToast?.(error_284710?.message || String(error_284710), "error");
      } finally {
        _0x3e320a = false;
        window.removeEventListener("aicanvas:active-canvas-changed", _0x26422e);
      }
    });
  }
}
