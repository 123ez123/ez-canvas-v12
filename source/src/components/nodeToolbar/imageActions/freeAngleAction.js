import { t } from "../../../i18n/index.js";
function imageToolbarText(_0x274c44) {
  return t("nodeToolbar.image." + _0x274c44);
}
export function bindImageFreeAngleAction(_0x1e9a80) {
  const {
    toolbarEl: toolbarEl,
    nodeId: nodeId,
    bindRunningHubToolbarTaskButton: bindRunningHubToolbarTaskButton,
    cancelRunningHubResultTask: cancelRunningHubResultTask,
    findRunningHubToolbarTaskForNode: findRunningHubToolbarTaskForNode
  } = _0x1e9a80;
  const element_1a482f = toolbarEl.querySelector(".act-multiangle");
  if (element_1a482f) {
    bindRunningHubToolbarTaskButton({
      button: element_1a482f,
      getTask: () => findRunningHubToolbarTaskForNode(nodeId, {
        taskTypes: ["image-free-angle"]
      }),
      cancelTask: _0x4183d5 => cancelRunningHubResultTask(_0x4183d5, {
        name: imageToolbarText("rotateCancelledName"),
        outputText: imageToolbarText("rotateCancelledOutput"),
        notifyMessage: imageToolbarText("rotateCancelledToast")
      }),
      cancelTooltip: imageToolbarText("cancelRotate")
    });
    element_1a482f.addEventListener("click", event_2d1cac => {
      event_2d1cac.stopPropagation();
      toolbarEl.dispatchEvent(new CustomEvent("v2-node:free-angle", {
        bubbles: true,
        detail: {
          nodeId: nodeId
        }
      }));
    });
  }
}
