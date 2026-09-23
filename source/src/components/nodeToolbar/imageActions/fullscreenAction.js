export function bindImageFullscreenAction(_0x1f6b6b) {
  const {
    toolbarEl: toolbarEl,
    closeActiveImagePreview: closeActiveImagePreview,
    getNodeData: getNodeData,
    openNodeImagePreview: openNodeImagePreview
  } = _0x1f6b6b;
  const element_1156e4 = toolbarEl.querySelector(".act-fullscreen");
  if (element_1156e4) {
    element_1156e4.addEventListener("click", event_466ee3 => {
      event_466ee3.stopPropagation();
      if (closeActiveImagePreview?.()) {
        return;
      }
      const nodeData = getNodeData();
      const _0x32494d = toolbarEl.closest?.(".v2-node")?.querySelector?.("img.node-img, img.aigen-image-media, img.v2-media-preview");
      if (nodeData) {
        openNodeImagePreview(nodeData, {
          currentSrc: _0x32494d?.currentSrc || _0x32494d?.src || ""
        });
      }
    });
  }
}
