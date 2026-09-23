import { AUDIO_VOICE_PANEL_OPEN_EVENT } from "../../../modules/audioVoicePanelEvents.js";
import { t } from "../../../i18n/index.js";
function videoToolbarText(_0x2f62b2) {
  return t("nodeToolbar.video." + _0x2f62b2);
}
export function bindVideoVoiceReplaceAction(_0x38c354) {
  const {
    toolbarEl: toolbarEl,
    nodeData: nodeData,
    getStateSnapshot: getStateSnapshot,
    VideoClipController: VideoClipController,
    VideoKeyingController: VideoKeyingController
  } = _0x38c354;
  const element_4b25ae = toolbarEl.querySelector(".act-voice-replace");
  if (!element_4b25ae) {
    return;
  }
  element_4b25ae.addEventListener("click", event_2bb226 => {
    event_2bb226.stopPropagation();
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
    window.dispatchEvent(new CustomEvent(AUDIO_VOICE_PANEL_OPEN_EVENT, {
      detail: {
        sourceNodeId: nodeData?.id || ""
      }
    }));
  });
}
