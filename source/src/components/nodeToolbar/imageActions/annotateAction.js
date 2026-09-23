export function bindImageAnnotateAction(_0x2afacb) {
  const {
    toolbarEl: toolbarEl,
    nodeId: nodeId,
    ImageAnnotateController: ImageAnnotateController
  } = _0x2afacb;
  const element_4a8c89 = toolbarEl.querySelector(".act-annotate");
  if (element_4a8c89) {
    element_4a8c89.addEventListener("click", event_3bec1d => {
      event_3bec1d.stopPropagation();
      if (window.v2FocusOnNode) {
        window.v2FocusOnNode(nodeId);
      }
      ImageAnnotateController.init(nodeId);
    });
  }
}
