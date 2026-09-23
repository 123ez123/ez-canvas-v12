export function bindImageMattingAction(_0x3b27af) {
  const {
    toolbarEl: toolbarEl,
    nodeId: nodeId,
    ImageMattingController: ImageMattingController
  } = _0x3b27af;
  const element_541d79 = toolbarEl.querySelector(".act-matting");
  if (element_541d79) {
    element_541d79.addEventListener("click", event_45f285 => {
      event_45f285.stopPropagation();
      if (window.v2FocusOnNode) {
        window.v2FocusOnNode(nodeId);
      }
      ImageMattingController.init(nodeId);
    });
  }
}
