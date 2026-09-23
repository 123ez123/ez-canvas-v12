import { t } from "../../../i18n/index.js";
import { VIDEO_KEYING_TASK_CHANGE_EVENT, cancelVideoKeyingTaskForNode, hasRunningVideoKeyingTaskForNode } from "../../../modules/videoKeyingTaskRuntime.js";
function videoToolbarText(_0x45c226) {
  return t("nodeToolbar.video." + _0x45c226);
}
export function bindVideoKeyingAction(_0x3dacc3) {
  const {
    toolbarEl: toolbarEl,
    nodeData: nodeData,
    getStateSnapshot: getStateSnapshot,
    VideoClipController: VideoClipController,
    VideoKeyingController: VideoKeyingController,
    VIDEO_TOOLBAR_FOCUS_PADDING: VIDEO_TOOLBAR_FOCUS_PADDING,
    VIDEO_TOOLBAR_FOCUS_DURATION_MS: VIDEO_TOOLBAR_FOCUS_DURATION_MS,
    VIDEO_TOOLBAR_FOCUS_MAX_ZOOM: VIDEO_TOOLBAR_FOCUS_MAX_ZOOM,
    KEYING_CANCEL_ICON_HTML: KEYING_CANCEL_ICON_HTML
  } = _0x3dacc3;
  const element_5857a0 = toolbarEl.querySelector(".act-keying");
  if (element_5857a0) {
    const _0x23fc7c = {
      html: element_5857a0.innerHTML,
      tooltip: element_5857a0.dataset.tooltip || "",
      aria: element_5857a0.getAttribute("aria-label") || "",
      title: element_5857a0.title || ""
    };
    const _0x2d2df1 = () => String(nodeData?.id || "").trim();
    let _0x45657d = null;
    const _0x5213f5 = () => {
      if (toolbarEl.isConnected === false) {
        window.removeEventListener?.(VIDEO_KEYING_TASK_CHANGE_EVENT, _0x5213f5);
        return;
      }
      const hasRunningVideoKeyingTaskForNode2 = hasRunningVideoKeyingTaskForNode(_0x2d2df1(), {
        mode: "keying"
      });
      if (_0x45657d === hasRunningVideoKeyingTaskForNode2) {
        return;
      }
      _0x45657d = hasRunningVideoKeyingTaskForNode2;
      element_5857a0.classList.toggle("is-task-cancel", hasRunningVideoKeyingTaskForNode2);
      if (hasRunningVideoKeyingTaskForNode2) {
        element_5857a0.innerHTML = KEYING_CANCEL_ICON_HTML;
        element_5857a0.dataset.tooltip = videoToolbarText("cancelKeyingTask");
        element_5857a0.setAttribute("aria-label", videoToolbarText("cancelKeyingTask"));
        element_5857a0.title = videoToolbarText("cancelKeyingTask");
        return;
      }
      element_5857a0.innerHTML = _0x23fc7c.html;
      if (_0x23fc7c.tooltip) {
        element_5857a0.dataset.tooltip = _0x23fc7c.tooltip;
      } else {
        delete element_5857a0.dataset.tooltip;
      }
      if (_0x23fc7c.aria) {
        element_5857a0.setAttribute("aria-label", _0x23fc7c.aria);
      } else {
        element_5857a0.removeAttribute("aria-label");
      }
      element_5857a0.title = _0x23fc7c.title;
    };
    window.addEventListener?.(VIDEO_KEYING_TASK_CHANGE_EVENT, _0x5213f5);
    element_5857a0._cleanupKeyingButtonState = () => {
      window.removeEventListener?.(VIDEO_KEYING_TASK_CHANGE_EVENT, _0x5213f5);
    };
    _0x5213f5();
    element_5857a0.addEventListener("click", event_3bae3c => {
      event_3bae3c.preventDefault();
      event_3bae3c.stopPropagation();
      if (hasRunningVideoKeyingTaskForNode(_0x2d2df1(), {
        mode: "keying"
      })) {
        cancelVideoKeyingTaskForNode(_0x2d2df1(), {
          mode: "keying",
          notify: true
        }).finally(_0x5213f5);
        return;
      }
      const stateSnapshot = getStateSnapshot();
      if (stateSnapshot.videoKeying?.active) {
        window.showToast?.(videoToolbarText("exitKeyingMode"), "info");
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
          VideoKeyingController.init(nodeData.id);
        }, VIDEO_TOOLBAR_FOCUS_DURATION_MS);
      } else {
        VideoKeyingController.init(nodeData.id);
      }
    });
    return element_5857a0._cleanupKeyingButtonState;
  }
  return () => {};
}
