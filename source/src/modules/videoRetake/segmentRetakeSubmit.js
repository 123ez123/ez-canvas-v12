import { cutVideoRangeToLocal } from "../../services/videoCutService.js";
import { localPathToUrl } from "../../utils/localMediaPath.js";
import { getSegmentRetakeValidation } from "./segmentRetakeSession.js";
import { applySegmentRetakeSubmitParameterPolicy, decorateSegmentRetakeParameterNodeData, isSegmentRetakeModelSupported } from "./segmentRetakeModelPolicy.js";
import { t } from "../../i18n/index.js";
import { commit } from "../history.js";
import { bindSegmentRetakeInput, getSegmentRetakeVideoEdges } from "./segmentRetakeInputBinding.js";
const VALIDATION_I18N_KEY_BY_REASON = Object.freeze({
  "range-too-short": "rangeTooShort",
  "range-too-long": "rangeTooLong",
  "annotation-outside-range": "annotationOutsideRange",
  "clip-unavailable": "clipUnavailable",
  "range-changed": "rangeChanged",
  "unsupported-model": "unsupportedModel"
});
export function getSegmentRetakeSubmitErrorKey(_0x4ba329) {
  return VALIDATION_I18N_KEY_BY_REASON[String(_0x4ba329 || "")] || "clipUnavailable";
}
export function validateSegmentRetakeSubmitNode(_0x467030 = {}) {
  const segmentRetake = _0x467030?.segmentRetake;
  if (!segmentRetake) {
    return {
      ok: true,
      reason: "",
      isSegmentRetake: false
    };
  }
  if (!isSegmentRetakeModelSupported(_0x467030?.model)) {
    return {
      ok: false,
      reason: "unsupported-model",
      isSegmentRetake: true
    };
  }
  return {
    ...getSegmentRetakeValidation(segmentRetake),
    isSegmentRetake: true
  };
}
function buildClipSignature(_0x400ad4 = {}) {
  return [_0x400ad4.sourceMediaKey || _0x400ad4.sourceLocalPath || _0x400ad4.sourceUrl || "", Number(_0x400ad4.range?.startSec) || 0, Number(_0x400ad4.range?.endSec) || 0].join("|");
}
function isVideoProviderAssetRef(_0x157335 = {}) {
  const _0x3bc000 = String(_0x157335.sourceKind || _0x157335.kind || _0x157335.type || "").trim().toLowerCase();
  return _0x3bc000 === "video";
}
function replaceVideoInputs(_0x37236a, _0x13c855, _0x11d85a) {
  if (!_0x37236a || typeof _0x37236a !== "object") {
    return;
  }
  const _0x4f36bd = Array.isArray(_0x37236a.videoEntries) ? _0x37236a.videoEntries[0] || {} : {};
  _0x37236a.videos = [_0x13c855];
  _0x37236a.videoEntries = [{
    ..._0x4f36bd,
    url: _0x13c855,
    duration: _0x11d85a
  }];
  if (Array.isArray(_0x37236a.videoRefs)) {
    _0x37236a.videoRefs = [{
      refSlot: "referenceVideo",
      url: _0x13c855
    }];
  }
  if (Array.isArray(_0x37236a.providerAssetRefs)) {
    _0x37236a.providerAssetRefs = _0x37236a.providerAssetRefs.filter(_0x255f7f => !isVideoProviderAssetRef(_0x255f7f));
  }
}
export async function prepareSegmentRetakeSubmit({
  nodeData: _0x250e81,
  inputMaterials: _0x400c03,
  nodeId: _0xdc63ee,
  cutVideoRange = cutVideoRangeToLocal,
  getLatestNodeData: _0x41b320
} = {}) {
  const segmentRetake = _0x250e81?.segmentRetake;
  if (!segmentRetake) {
    return {
      ok: true,
      inputMaterials: _0x400c03,
      nodePatch: null,
      payloadPatch: null
    };
  }
  const response_467e83 = validateSegmentRetakeSubmitNode(_0x250e81);
  if (!response_467e83.ok) {
    return {
      ...response_467e83,
      inputMaterials: _0x400c03,
      nodePatch: null,
      payloadPatch: null
    };
  }
  const clipSignature = buildClipSignature(segmentRetake);
  const _0x1dca74 = localPathToUrl(segmentRetake.sourceLocalPath) || String(segmentRetake.sourceUrl || "").trim();
  const _0xa78700 = Number(segmentRetake.sourceDurationSec) > 0 && Math.abs(Number(segmentRetake.range.startSec)) <= 0.001 && Math.abs(Number(segmentRetake.range.endSec) - Number(segmentRetake.sourceDurationSec)) <= 0.001;
  let _0x5efab3 = "";
  let materializedClip = segmentRetake.materializedClip;
  if (_0xa78700) {
    materializedClip = null;
  } else if (materializedClip?.signature === clipSignature && materializedClip?.localPath) {
    _0x5efab3 = String(materializedClip.localPath).trim();
  } else {
    const _0x32fa0e = await cutVideoRange({
      src: _0x1dca74,
      startSec: segmentRetake.range.startSec,
      endSec: segmentRetake.range.endSec,
      nodeId: _0xdc63ee
    });
    _0x5efab3 = String(_0x32fa0e?.localPath || "").trim();
    materializedClip = {
      signature: clipSignature,
      localPath: _0x5efab3,
      durationSec: Number(segmentRetake.range.endSec) - Number(segmentRetake.range.startSec)
    };
  }
  const _0x4d82e5 = _0x41b320?.();
  if (_0x41b320 && (!_0x4d82e5?.segmentRetake || buildClipSignature(_0x4d82e5.segmentRetake) !== clipSignature)) {
    return {
      ok: false,
      reason: "range-changed",
      inputMaterials: _0x400c03,
      nodePatch: null,
      payloadPatch: null
    };
  }
  const _0x21b6db = _0xa78700 ? _0x1dca74 : localPathToUrl(_0x5efab3);
  if (!_0x21b6db) {
    return {
      ok: false,
      reason: "clip-unavailable",
      inputMaterials: _0x400c03,
      nodePatch: null,
      payloadPatch: null
    };
  }
  const _0x49f3b6 = _0xa78700 ? Number(segmentRetake.sourceDurationSec) : materializedClip.durationSec;
  replaceVideoInputs(_0x400c03?.modelApi, _0x21b6db, _0x49f3b6);
  replaceVideoInputs(_0x400c03?.dreamina, _0x21b6db, _0x49f3b6);
  return {
    ok: true,
    fullLength: _0xa78700,
    inputMaterials: _0x400c03,
    nodePatch: {
      segmentRetake: {
        ...(_0x4d82e5?.segmentRetake || segmentRetake),
        materializedClip: materializedClip
      }
    },
    payloadPatch: {
      omniReferenceTaskType: "edit",
      videos: [_0x21b6db]
    }
  };
}
export async function applySegmentRetakeTaskPayload(_0x13d98f, {
  inputMaterials: _0x117cec,
  payload: _0xefdfe4,
  store: _0x244ccd,
  cutVideoRange: _0x32feb1,
  commitHistory = commit
} = {}) {
  const nodes = _0x244ccd?.getStateRaw?.()?.nodes;
  const _0x38c7ea = () => JSON.stringify(getSegmentRetakeVideoEdges(_0x244ccd, _0x13d98f.nodeId).map(({
    id: _0x33af15,
    sourceId: _0x19841c,
    targetId: _0x1079c5,
    sourceMediaKey: _0x323007,
    refSlot: _0x3d504a
  }) => ({
    id: _0x33af15,
    sourceId: _0x19841c,
    targetId: _0x1079c5,
    sourceMediaKey: _0x323007,
    refSlot: _0x3d504a
  })));
  const _0x473480 = _0x13d98f?._data?.segmentRetake ? _0x38c7ea() : "";
  const _0xf3afb3 = () => {
    if (nodes && _0x244ccd.getStateRaw().nodes !== nodes) {
      return null;
    }
    if (_0x473480 !== _0x38c7ea()) {
      return null;
    }
    return _0x244ccd.getState().nodes?.[_0x13d98f?.nodeId];
  };
  const segmentRetakeSubmit = await prepareSegmentRetakeSubmit({
    nodeData: _0x13d98f?._data,
    inputMaterials: _0x117cec,
    nodeId: _0x13d98f?.nodeId,
    cutVideoRange: _0x32feb1,
    getLatestNodeData: _0xf3afb3
  });
  const _0x3423b5 = segmentRetakeSubmit.nodePatch ? _0xf3afb3()?.segmentRetake : null;
  if (segmentRetakeSubmit.nodePatch && (!_0x3423b5 || buildClipSignature(_0x3423b5) !== buildClipSignature(segmentRetakeSubmit.nodePatch.segmentRetake))) {
    segmentRetakeSubmit.ok = false;
    segmentRetakeSubmit.reason = "range-changed";
  }
  if (!segmentRetakeSubmit.ok) {
    const segmentRetakeSubmitErrorKey = getSegmentRetakeSubmitErrorKey(segmentRetakeSubmit.reason);
    globalThis.window?.showToast?.(t("segmentRetake.errors." + segmentRetakeSubmitErrorKey), "warn");
    return false;
  }
  if (segmentRetakeSubmit.nodePatch) {
    const _0x1aa5bd = bindSegmentRetakeInput({
      store: _0x244ccd,
      nodeId: _0x13d98f.nodeId,
      nodePatch: segmentRetakeSubmit.nodePatch,
      fullLength: segmentRetakeSubmit.fullLength
    });
    _0x13d98f._data = {
      ...(_0x13d98f._data || {}),
      ...segmentRetakeSubmit.nodePatch
    };
    if (_0x1aa5bd) {
      commitHistory();
      globalThis.window?._triggerLocalCacheSave?.();
    }
  }
  Object.assign(_0xefdfe4, segmentRetakeSubmit.payloadPatch || {});
  _0x13d98f._data = decorateSegmentRetakeParameterNodeData(_0x13d98f._data || {});
  applySegmentRetakeSubmitParameterPolicy(_0x13d98f._data, _0xefdfe4);
  return true;
}
