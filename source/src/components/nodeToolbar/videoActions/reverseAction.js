import { t } from "../../../i18n/index.js";
function videoReverseText(_0x2cee0e, _0x2dda75 = {}) {
  return t("nodeToolbar.video." + _0x2cee0e, _0x2dda75);
}
export function bindVideoReverseAction(_0x385ba7) {
  const {
    toolbarEl: toolbarEl,
    nodeData: nodeData,
    getStateSnapshot: getStateSnapshot,
    VideoClipController: VideoClipController,
    VideoKeyingController: VideoKeyingController,
    runVideoReverseFromNode: runVideoReverseFromNode
  } = _0x385ba7;
  const element_4b2cb8 = toolbarEl.querySelector(".act-reverse");
  if (element_4b2cb8) {
    const tooltip = element_4b2cb8.dataset?.tooltip || element_4b2cb8.getAttribute?.("data-tooltip") || "";
    const _0xd3d929 = !!element_4b2cb8.disabled;
    const _0x2af7bd = element_4b2cb8.getAttribute?.("aria-busy");
    const _0x5916cc = element_4b2cb8.querySelector?.("svg");
    const _0x372e7d = _0x318aad => {
      const _0x4acded = String(_0x318aad || "").trim();
      if (_0x4acded) {
        element_4b2cb8.setAttribute?.("data-tooltip", _0x4acded);
      } else {
        element_4b2cb8.removeAttribute?.("data-tooltip");
        if (element_4b2cb8.dataset) {
          delete element_4b2cb8.dataset.tooltip;
        }
      }
    };
    const _0x3fe255 = () => {
      if (_0x2af7bd == null) {
        element_4b2cb8.removeAttribute?.("aria-busy");
      } else {
        element_4b2cb8.setAttribute?.("aria-busy", _0x2af7bd);
      }
    };
    const _0x9d6548 = _0x338473 => {
      element_4b2cb8.dataset.loading = _0x338473 ? "true" : "false";
      element_4b2cb8.disabled = _0x338473 ? true : _0xd3d929;
      if (_0x338473) {
        element_4b2cb8.setAttribute?.("aria-busy", "true");
        _0x372e7d(tooltip ? videoReverseText("reverseBusyTooltip", {
          tooltip: tooltip
        }) : tooltip);
      } else {
        _0x3fe255();
        _0x372e7d(tooltip);
      }
      _0x5916cc?.classList?.toggle?.("v2-spinning", !!_0x338473);
    };
    element_4b2cb8.addEventListener("click", async event_5a3fbe => {
      event_5a3fbe.stopPropagation();
      if (element_4b2cb8.dataset.loading === "true") {
        return;
      }
      const stateSnapshot = getStateSnapshot();
      if (stateSnapshot.videoKeying?.active) {
        window.showToast?.(videoReverseText("exitCurrentEditMode"), "info");
        return;
      }
      if (stateSnapshot.videoClip?.active) {
        window.showToast?.(videoReverseText("exitClipMode"), "info");
        return;
      }
      if (typeof runVideoReverseFromNode !== "function") {
        window.showToast?.(videoReverseText("reverseUnavailable"), "error");
        return;
      }
      VideoClipController.exit({
        silent: true
      });
      VideoKeyingController.exit({
        silent: true
      });
      _0x9d6548(true);
      try {
        await runVideoReverseFromNode(nodeData.id);
      } catch (error_d4c0df) {
        const _0x2b0d11 = error_d4c0df instanceof Error ? error_d4c0df.message : String(error_d4c0df || videoReverseText("reverseFailed"));
        window.showToast?.(videoReverseText("reverseFailedWithError", {
          error: _0x2b0d11
        }), "error");
      } finally {
        _0x9d6548(false);
      }
    });
  }
}
