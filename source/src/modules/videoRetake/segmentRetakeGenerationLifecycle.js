import { t } from "../../i18n/index.js";
import { applySegmentRetakeTaskPayload, getSegmentRetakeSubmitErrorKey, validateSegmentRetakeSubmitNode } from "./segmentRetakeSubmit.js";
import { SEGMENT_RETAKE_PHASE_SUBMITTED, applySegmentRetakeSubmitParameterPolicy, buildSegmentRetakePhasePatch, buildSegmentRetakeSessionClearPatch } from "./segmentRetakeModelPolicy.js";
export { applySegmentRetakeSubmitParameterPolicy, applySegmentRetakeTaskPayload };
export function clearSegmentRetakeSessionOnSuccess(_0x367ab7, _0x4bca00) {
  if (_0x4bca00 && _0x367ab7?.segmentRetake) {
    Object.assign(_0x4bca00, buildSegmentRetakeSessionClearPatch(_0x367ab7));
  }
}
export function createSegmentRetakeGenerationLifecycle(_0x848d11, {
  nodeData = {},
  store: _0x9ecd6e,
  startLoading: _0x4e20f,
  stopLoading: _0xcdad1a
} = {}) {
  const response_2ac714 = validateSegmentRetakeSubmitNode(nodeData);
  const phase = nodeData?.segmentRetake?.phase || "";
  let _0x119726 = false;
  let _0x49a321 = false;
  return {
    ok: response_2ac714.ok,
    isSegmentRetake: response_2ac714.isSegmentRetake === true,
    reject() {
      if (response_2ac714.ok) {
        return false;
      }
      globalThis.window?.showToast?.(t("segmentRetake.errors." + getSegmentRetakeSubmitErrorKey(response_2ac714.reason)), "warn");
      return true;
    },
    begin() {
      if (!response_2ac714.isSegmentRetake) {
        return false;
      }
      _0x848d11._segmentRetakePreparing = true;
      _0x848d11._isGenerating = true;
      _0x848d11._setGenerateButtonBusyUi({
        cancellable: false
      });
      _0x848d11.btnEl?.setAttribute?.("aria-busy", "true");
      const segmentRetakePhasePatch = buildSegmentRetakePhasePatch(nodeData, SEGMENT_RETAKE_PHASE_SUBMITTED);
      if (segmentRetakePhasePatch) {
        _0x9ecd6e.updateNodeData(_0x848d11.nodeId, segmentRetakePhasePatch);
        _0x848d11._data = {
          ...(_0x848d11._data || {}),
          ...segmentRetakePhasePatch
        };
      }
      _0x4e20f(_0x848d11.previewEl);
      _0x119726 = true;
      return true;
    },
    hasStartedPresentation() {
      return _0x119726;
    },
    markTaskStarted() {
      _0x49a321 = true;
      _0x848d11._segmentRetakePreparing = false;
      _0x848d11.btnEl?.removeAttribute?.("aria-busy");
    },
    restoreBeforeTaskStart() {
      if (!_0x119726 || _0x49a321) {
        return false;
      }
      _0x848d11._segmentRetakePreparing = false;
      _0x848d11.btnEl?.removeAttribute?.("aria-busy");
      const _data = _0x9ecd6e.getState().nodes?.[_0x848d11.nodeId] || _0x848d11._data || {};
      const segmentRetakePhasePatch = buildSegmentRetakePhasePatch(_data, phase);
      if (segmentRetakePhasePatch) {
        _0x9ecd6e.updateNodeData(_0x848d11.nodeId, segmentRetakePhasePatch);
        _0x848d11._data = {
          ...(_0x848d11._data || {}),
          ...segmentRetakePhasePatch
        };
      }
      _0x848d11._isGenerating = false;
      _0x848d11._resetGenerateButtonIdleUi({
        cancellable: false
      });
      _0xcdad1a(_0x848d11.previewEl);
      _0x848d11._updateSubmitButtonState?.();
      if (phase === "editing") {
        globalThis.window?.v2Renderer?.flushNode?.(_0x848d11.nodeId);
      }
      return true;
    }
  };
}
