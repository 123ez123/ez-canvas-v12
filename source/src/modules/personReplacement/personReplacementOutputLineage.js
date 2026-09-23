export const PERSON_REPLACEMENT_OUTPUT_TRANSITIONS = Object.freeze({
  INVALIDATE: "invalidate",
  FINAL_MUX_INVALIDATE: "final-mux-invalidate",
  SOURCE_GRAPH_CHANGED: "source-graph-changed",
  COMPOSITION_SUCCEEDED: "composition-succeeded",
  FINAL_MUX_SUCCEEDED: "final-mux-succeeded"
});
function normalizeText(_0x175924) {
  return String(_0x175924 ?? "").trim();
}
function invalidateOutput(_0x2a441a) {
  const output = _0x2a441a.output || {};
  const _0x3e0b2c = Boolean(normalizeText(output.originalMasterRef) && normalizeText(output.visualMasterRef || output.finalVideoRef));
  if (_0x3e0b2c) {
    return {
      ..._0x2a441a,
      output: {
        ...output,
        composeStatus: "pending"
      },
      workspace: {
        ...(_0x2a441a.workspace || {}),
        compositePreviewMode: "full"
      }
    };
  }
  return {
    ..._0x2a441a,
    audio: {
      ...(_0x2a441a.audio || {}),
      originalAudioRef: ""
    },
    output: {
      ...output,
      originalMasterRef: "",
      visualMasterRef: "",
      finalVideoRef: "",
      finalAudioTrack: "",
      composeStatus: "pending",
      composedShotIds: []
    },
    workspace: {
      ...(_0x2a441a.workspace || {}),
      compositePreviewMode: "shot"
    }
  };
}
function completeComposition(_0x5aaf0f, _0xd7fbd7) {
  const text = normalizeText(_0xd7fbd7.originalMasterRef);
  const text2 = normalizeText(_0xd7fbd7.visualMasterRef);
  if (!text || !text2) {
    throw new TypeError("Replacement Studio composition requires original and visual masters");
  }
  const _0x35e59a = Array.isArray(_0xd7fbd7.composedShotIds) ? _0xd7fbd7.composedShotIds.map(normalizeText).filter(Boolean) : [];
  return {
    ..._0x5aaf0f,
    status: "completed",
    audio: {
      ...(_0x5aaf0f.audio || {}),
      originalAudioRef: text
    },
    output: {
      ...(_0x5aaf0f.output || {}),
      originalMasterRef: text,
      visualMasterRef: text2,
      finalVideoRef: "",
      finalAudioTrack: "",
      composeStatus: "succeeded",
      composedShotIds: _0x35e59a
    },
    workspace: {
      ...(_0x5aaf0f.workspace || {}),
      compositePreviewMode: "full"
    }
  };
}
function invalidateFinalMux(_0x62376d) {
  return {
    ..._0x62376d,
    output: {
      ...(_0x62376d.output || {}),
      finalVideoRef: "",
      finalAudioTrack: ""
    }
  };
}
function applySourceGraphChange(_0x424a22, _0x3b9b56) {
  return {
    ..._0x424a22,
    audio: {
      ...(_0x424a22.audio || {}),
      originalAudioRef: normalizeText(_0x3b9b56.nextOriginalAudioRef)
    },
    output: {
      ...(_0x424a22.output || {}),
      originalMasterRef: "",
      visualMasterRef: "",
      finalVideoRef: "",
      finalAudioTrack: "",
      composeStatus: normalizeText(_0x3b9b56.composeStatus) || "pending",
      composedShotIds: []
    },
    workspace: {
      ...(_0x424a22.workspace || {}),
      compositePreviewMode: "shot"
    }
  };
}
function completeFinalMux(_0x5df3ed, _0xea04fa) {
  const text = normalizeText(_0xea04fa.finalVideoRef);
  const text2 = normalizeText(_0xea04fa.finalAudioTrack);
  if (!text || !["original", "replacement"].includes(text2)) {
    throw new TypeError("Replacement Studio final mux requires a video and audio track");
  }
  return {
    ..._0x5df3ed,
    output: {
      ...(_0x5df3ed.output || {}),
      finalVideoRef: text,
      finalAudioTrack: text2
    }
  };
}
export function transitionPersonReplacementOutput(_0x2acc24 = {}, _0xb9fa64 = {}) {
  const text = normalizeText(_0xb9fa64.type);
  if (text === PERSON_REPLACEMENT_OUTPUT_TRANSITIONS.INVALIDATE) {
    return invalidateOutput(_0x2acc24);
  }
  if (text === PERSON_REPLACEMENT_OUTPUT_TRANSITIONS.FINAL_MUX_INVALIDATE) {
    return invalidateFinalMux(_0x2acc24);
  }
  if (text === PERSON_REPLACEMENT_OUTPUT_TRANSITIONS.SOURCE_GRAPH_CHANGED) {
    return applySourceGraphChange(_0x2acc24, _0xb9fa64);
  }
  if (text === PERSON_REPLACEMENT_OUTPUT_TRANSITIONS.COMPOSITION_SUCCEEDED) {
    return completeComposition(_0x2acc24, _0xb9fa64);
  }
  if (text === PERSON_REPLACEMENT_OUTPUT_TRANSITIONS.FINAL_MUX_SUCCEEDED) {
    return completeFinalMux(_0x2acc24, _0xb9fa64);
  }
  throw new TypeError("Unknown Replacement Studio output transition: " + text);
}
