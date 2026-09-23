import { t } from "../../../i18n/index.js";
function videoToolbarText(_0x237587, _0xb01d0 = {}) {
  return t("nodeToolbar.video." + _0x237587, _0xb01d0);
}
export function bindVideoExtractKeyframesAction(_0x298bf6) {
  const {
    toolbarEl: toolbarEl,
    nodeData: nodeData,
    getStateSnapshot: getStateSnapshot,
    VideoClipController: VideoClipController,
    VideoKeyingController: VideoKeyingController,
    runSmartClipKeyframeExtractionFromVideoNode: runSmartClipKeyframeExtractionFromVideoNode
  } = _0x298bf6;
  const element_15f9ee = toolbarEl?.querySelector?.(".act-extract-keyframes");
  if (!element_15f9ee) {
    return;
  }
  const _0x572e04 = videoToolbarText("extractKeyframes");
  const _0x214346 = element_15f9ee.querySelector?.("svg");
  const _0x4c9c02 = (_0x1c83b6, _0x88caf2 = _0x572e04) => {
    element_15f9ee.dataset.loading = _0x1c83b6 ? "true" : "false";
    element_15f9ee.disabled = !!_0x1c83b6;
    element_15f9ee.setAttribute?.("aria-busy", _0x1c83b6 ? "true" : "false");
    element_15f9ee.setAttribute?.("data-tooltip", _0x88caf2);
    _0x214346?.classList?.toggle?.("v2-spinning", !!_0x1c83b6);
  };
  element_15f9ee.addEventListener("click", async event_4402ff => {
    event_4402ff.stopPropagation();
    if (element_15f9ee.dataset.loading === "true") {
      return;
    }
    const stateSnapshot = getStateSnapshot();
    if (stateSnapshot.videoKeying?.active) {
      window.showToast?.(videoToolbarText("exitCurrentEditMode"), "info");
      return;
    }
    if (stateSnapshot.videoClip?.active) {
      window.showToast?.(videoToolbarText("exitClipMode"), "info");
      return;
    }
    if (typeof runSmartClipKeyframeExtractionFromVideoNode !== "function") {
      window.showToast?.(videoToolbarText("extractUnavailable"), "error");
      return;
    }
    VideoClipController?.exit?.({
      silent: true
    });
    VideoKeyingController?.exit?.({
      silent: true
    });
    _0x4c9c02(true, videoToolbarText("extractPreparing"));
    window.showToast?.(videoToolbarText("extractStarted"), "info");
    try {
      const _0x3ca030 = await runSmartClipKeyframeExtractionFromVideoNode({
        nodeId: nodeData?.id,
        onProgress: _0x50bee7 => {
          if (!_0x50bee7?.text) {
            return;
          }
          _0x4c9c02(true, videoToolbarText("extractProgress", {
            progress: _0x50bee7.text
          }));
        }
      });
      if (!_0x3ca030?.ok) {
        window.showToast?.(_0x3ca030?.reason === "no-segments" ? videoToolbarText("extractNoSegments") : videoToolbarText("extractNoKeyframes"), _0x3ca030?.reason === "no-segments" ? "info" : "error");
        return;
      }
      window.showToast?.(videoToolbarText("extractComplete", {
        count: _0x3ca030.nodeIds.length
      }), "success");
    } catch (error_14d306) {
      const _0x2abe5c = error_14d306 instanceof Error ? error_14d306.message : String(error_14d306 || videoToolbarText("smartClipFailed"));
      window.showToast?.(videoToolbarText("extractFailed", {
        error: _0x2abe5c
      }), "error");
    } finally {
      _0x4c9c02(false);
    }
  });
}
