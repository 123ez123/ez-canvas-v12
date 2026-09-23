export function bindVideoToGifAction(_0x47874e) {
  const {
    toolbarEl: toolbarEl,
    nodeData: nodeData,
    VideoClipController: VideoClipController,
    VideoKeyingController: VideoKeyingController,
    VideoGifController: VideoGifController,
    _getCurrentVideoUrl: _getCurrentVideoUrl,
    _getCurrentVideoLocalPath: _getCurrentVideoLocalPath,
    _saveRemoteVideoResult: _saveRemoteVideoResult,
    closeToolbarMoreMenu: closeToolbarMoreMenu
  } = _0x47874e;
  const element_57ceac = toolbarEl.querySelector(".act-to-gif");
  if (!element_57ceac) {
    return () => {};
  }
  const _0x1063c1 = event_5b16d9 => {
    event_5b16d9.preventDefault();
    event_5b16d9.stopPropagation();
    closeToolbarMoreMenu?.();
    VideoClipController.exit({
      silent: true
    });
    VideoKeyingController.exit({
      silent: true
    });
    VideoGifController.exit({
      silent: true
    });
    VideoGifController.init({
      nodeId: nodeData.id,
      sourceUrl: _getCurrentVideoUrl(),
      sourceLocalPath: _getCurrentVideoLocalPath(),
      ensureLocalSource: _0x517553 => _saveRemoteVideoResult(_0x517553)
    });
  };
  element_57ceac.addEventListener("click", _0x1063c1);
  return () => element_57ceac.removeEventListener("click", _0x1063c1);
}
