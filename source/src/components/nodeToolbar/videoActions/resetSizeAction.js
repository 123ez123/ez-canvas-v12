export function bindVideoResetSizeAction(_0x34b8e8) {
  const {
    toolbarEl: toolbarEl,
    nodeData: nodeData,
    getStateSnapshot: getStateSnapshot,
    executeCommand: executeCommand
  } = _0x34b8e8;
  const element_44857e = toolbarEl.querySelector(".act-reset-size");
  if (element_44857e) {
    element_44857e.addEventListener("click", event_20022b => {
      event_20022b.stopPropagation();
      if (getStateSnapshot().ui?.imageVideoNodeResizeEnabled !== true) {
        return;
      }
      if (!nodeData?.id) {
        return;
      }
      executeCommand("reset_source_media_size", {
        ids: [nodeData.id]
      });
    });
  }
}
