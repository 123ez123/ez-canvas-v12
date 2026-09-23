export function bindImageCropAction(_0x74395a) {
  const {
    toolbarEl: toolbarEl,
    nodeId: nodeId,
    ImageCropController: ImageCropController
  } = _0x74395a;
  const element_371ab5 = toolbarEl.querySelector(".act-crop");
  if (element_371ab5) {
    element_371ab5.addEventListener("click", event_27086a => {
      event_27086a.stopPropagation();
      if (window.v2FocusOnNode) {
        window.v2FocusOnNode(nodeId, 120, 800);
      }
      ImageCropController.init(nodeId);
    });
  }
}
