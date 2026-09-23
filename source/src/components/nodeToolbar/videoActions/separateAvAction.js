import { t } from "../../../i18n/index.js";
function videoToolbarText(_0x579649) {
  return t("nodeToolbar.video." + _0x579649);
}
export function bindVideoSeparateAvAction(_0x3ec7dc) {
  const {
    toolbarEl: toolbarEl,
    nodeData: nodeData,
    getStateSnapshot: getStateSnapshot,
    VideoClipController: VideoClipController,
    runVideoAudioSeparationFromNode: runVideoAudioSeparationFromNode,
    VideoKeyingController: VideoKeyingController
  } = _0x3ec7dc;
  const element_45b1a3 = toolbarEl.querySelector(".act-separate-av");
  if (element_45b1a3) {
    element_45b1a3.addEventListener("click", event_3314f4 => {
      event_3314f4.stopPropagation();
      const stateSnapshot = getStateSnapshot();
      if (stateSnapshot.videoKeying?.active) {
        window.showToast?.(videoToolbarText("exitCurrentEditMode"), "info");
        return;
      }
      if (stateSnapshot.videoClip?.active) {
        window.showToast?.(videoToolbarText("exitClipMode"), "info");
        return;
      }
      VideoClipController.exit({
        silent: true
      });
      VideoKeyingController.exit({
        silent: true
      });
      runVideoAudioSeparationFromNode(nodeData.id);
    });
  }
}
