import { t } from "../../../i18n/index.js";
function videoToolbarText(_0x7ca9fe) {
  return t("nodeToolbar.video." + _0x7ca9fe);
}
export function bindVideoClipAction(_0x4a072a) {
  const {
    toolbarEl: toolbarEl,
    nodeData: nodeData,
    getStateSnapshot: getStateSnapshot,
    VideoClipController: VideoClipController,
    VideoKeyingController: VideoKeyingController,
    VIDEO_TOOLBAR_FOCUS_PADDING: VIDEO_TOOLBAR_FOCUS_PADDING,
    VIDEO_TOOLBAR_FOCUS_DURATION_MS: VIDEO_TOOLBAR_FOCUS_DURATION_MS,
    VIDEO_TOOLBAR_FOCUS_MAX_ZOOM: VIDEO_TOOLBAR_FOCUS_MAX_ZOOM
  } = _0x4a072a;
  const element_4b2443 = toolbarEl.querySelector(".act-clip");
  if (element_4b2443) {
    element_4b2443.addEventListener("click", event_4c0456 => {
      event_4c0456.stopPropagation();
      const stateSnapshot = getStateSnapshot();
      if (stateSnapshot.videoKeying?.active) {
        window.showToast?.(videoToolbarText("exitKeyingMode"), "info");
        return;
      }
      if (stateSnapshot.videoClip?.active) {
        window.showToast?.(videoToolbarText("exitClipMode"), "info");
        return;
      }
      VideoKeyingController.exit({
        silent: true
      });
      if (window.v2FocusOnNode) {
        window.v2FocusOnNode(nodeData.id, VIDEO_TOOLBAR_FOCUS_PADDING, VIDEO_TOOLBAR_FOCUS_DURATION_MS, VIDEO_TOOLBAR_FOCUS_MAX_ZOOM);
        setTimeout(() => {
          VideoClipController.init(nodeData.id);
        }, VIDEO_TOOLBAR_FOCUS_DURATION_MS);
      } else {
        VideoClipController.init(nodeData.id);
      }
    });
  }
}
