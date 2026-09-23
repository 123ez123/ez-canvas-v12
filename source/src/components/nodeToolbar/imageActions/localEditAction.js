import { t } from "../../../i18n/index.js";
function imageToolbarText(_0x30036a) {
  return t("nodeToolbar.image." + _0x30036a);
}
export function bindImageLocalEditAction(_0x51a754) {
  const {
    toolbarEl: toolbarEl,
    nodeId: nodeId,
    ImageAnnotateController: ImageAnnotateController,
    bindRunningHubToolbarTaskButton: bindRunningHubToolbarTaskButton,
    cancelRunningHubResultTask: cancelRunningHubResultTask,
    findRunningHubToolbarTaskForNode: findRunningHubToolbarTaskForNode
  } = _0x51a754;
  const element_25f693 = toolbarEl.querySelector(".act-local-edit");
  if (!element_25f693) {
    return;
  }
  bindRunningHubToolbarTaskButton({
    button: element_25f693,
    getTask: () => findRunningHubToolbarTaskForNode(nodeId, {
      taskTypes: ["image-repaint", "image-erase"]
    }),
    cancelTask: _0x1e1014 => {
      const _0x37c7f3 = _0x1e1014.node?.rhToolbarTaskType === "image-erase" ? "erase" : "repaint";
      return cancelRunningHubResultTask(_0x1e1014, {
        name: imageToolbarText(_0x37c7f3 + "CancelledName"),
        outputText: imageToolbarText(_0x37c7f3 + "CancelledOutput"),
        notifyMessage: imageToolbarText(_0x37c7f3 + "CancelledToast")
      });
    },
    cancelTooltip: imageToolbarText("cancelLocalEdit"),
    eventTypes: ["click", "image-local-edit-open"]
  });
  const _0x2bf111 = event_284726 => {
    event_284726.stopPropagation();
    window.v2FocusOnNode?.(nodeId);
    const scene = event_284726.detail?.scene;
    ImageAnnotateController.init(nodeId, {
      scene: scene === "repaint" || scene === "erase" ? scene : "local-edit",
      submitLabel: imageToolbarText("generate"),
      submitBusyLabel: imageToolbarText("generating"),
      submitNoop: true
    });
  };
  element_25f693.addEventListener("click", _0x2bf111);
  element_25f693.addEventListener("image-local-edit-open", _0x2bf111);
}
