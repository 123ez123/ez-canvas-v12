export function bindImageResetSizeAction(_0x10b0fb) {
  const {
    toolbarEl: toolbarEl,
    nodeId: nodeId,
    getStateSnapshot: getStateSnapshot,
    executeCommand: executeCommand
  } = _0x10b0fb;
  const element_59e78e = toolbarEl.querySelector(".act-reset-size");
  if (element_59e78e) {
    element_59e78e.addEventListener("click", event_2fc9c9 => {
      event_2fc9c9.stopPropagation();
      if (getStateSnapshot().ui?.imageVideoNodeResizeEnabled !== true) {
        return;
      }
      executeCommand("reset_source_media_size", {
        ids: [nodeId]
      });
    });
  }
}
