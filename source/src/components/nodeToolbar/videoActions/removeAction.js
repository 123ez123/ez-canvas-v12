import { t } from "../../../i18n/index.js";
import { cancelVideoKeyingTaskForNode, getRunningVideoKeyingTaskForNode, hasRunningVideoKeyingTaskForNode } from "../../../modules/videoKeyingTaskRuntime.js";
function videoToolbarText(_0x5dbdf3) {
  return t("nodeToolbar.video." + _0x5dbdf3);
}
export function bindVideoRemoveAction(_0xa04fe6) {
  const {
    toolbarEl: toolbarEl,
    nodeData: nodeData,
    getStateSnapshot: getStateSnapshot,
    VideoClipController: VideoClipController,
    VideoKeyingController: VideoKeyingController,
    VIDEO_TOOLBAR_FOCUS_PADDING: VIDEO_TOOLBAR_FOCUS_PADDING,
    VIDEO_TOOLBAR_FOCUS_DURATION_MS: VIDEO_TOOLBAR_FOCUS_DURATION_MS,
    VIDEO_TOOLBAR_FOCUS_MAX_ZOOM: VIDEO_TOOLBAR_FOCUS_MAX_ZOOM,
    bindRunningHubToolbarTaskButton: bindRunningHubToolbarTaskButton
  } = _0xa04fe6;
  const element_38ebb3 = toolbarEl.querySelector(".act-remove");
  if (element_38ebb3) {
    bindRunningHubToolbarTaskButton({
      button: element_38ebb3,
      getTask: () => getRunningVideoKeyingTaskForNode(nodeData.id, {
        mode: "remove"
      }),
      cancelTask: () => cancelVideoKeyingTaskForNode(nodeData.id, {
        mode: "remove",
        notify: true
      }),
      cancelTooltip: videoToolbarText("cancelRemoveTask")
    });
    element_38ebb3.addEventListener("click", event_231aed => {
      if (hasRunningVideoKeyingTaskForNode(nodeData.id, {
        mode: "remove"
      })) {
        event_231aed.preventDefault();
        event_231aed.stopPropagation();
        cancelVideoKeyingTaskForNode(nodeData.id, {
          mode: "remove",
          notify: true
        });
        return;
      }
      event_231aed.stopPropagation();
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
      if (window.v2FocusOnNode) {
        window.v2FocusOnNode(nodeData.id, VIDEO_TOOLBAR_FOCUS_PADDING, VIDEO_TOOLBAR_FOCUS_DURATION_MS, VIDEO_TOOLBAR_FOCUS_MAX_ZOOM);
        setTimeout(() => {
          VideoKeyingController.init(nodeData.id, {
            uiMode: "remove"
          });
        }, VIDEO_TOOLBAR_FOCUS_DURATION_MS);
      } else {
        VideoKeyingController.init(nodeData.id, {
          uiMode: "remove"
        });
      }
    });
  }
}
