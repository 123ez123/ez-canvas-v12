import { t } from "../../../i18n/index.js";
function imageToolbarText(_0x2d48dc) {
  return t("nodeToolbar.image." + _0x2d48dc);
}
export function bindImageExpandAction(_0x60a8b7) {
  const {
    toolbarEl: toolbarEl,
    nodeId: nodeId,
    ImageExpandController: ImageExpandController,
    bindRunningHubToolbarTaskButton: bindRunningHubToolbarTaskButton,
    cancelRunningHubResultTask: cancelRunningHubResultTask,
    findRunningHubToolbarTaskForNode: findRunningHubToolbarTaskForNode
  } = _0x60a8b7;
  const element_1975b6 = toolbarEl.querySelector(".act-expand");
  if (element_1975b6) {
    bindRunningHubToolbarTaskButton({
      button: element_1975b6,
      getTask: () => findRunningHubToolbarTaskForNode(nodeId, {
        taskTypes: ["image-expand"]
      }),
      cancelTask: _0x1f3255 => cancelRunningHubResultTask(_0x1f3255, {
        name: imageToolbarText("expandCancelledName"),
        outputText: imageToolbarText("expandCancelledOutput"),
        notifyMessage: imageToolbarText("expandCancelledToast")
      }),
      cancelTooltip: imageToolbarText("cancelExpand")
    });
    element_1975b6.addEventListener("click", event_2c99cc => {
      event_2c99cc.stopPropagation();
      if (window.v2FocusOnNode) {
        window.v2FocusOnNode(nodeId, 260, 1200);
      }
      ImageExpandController.init(nodeId);
    });
  }
}
