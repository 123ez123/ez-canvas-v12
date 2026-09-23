import { getRecoverablePersonReplacementGenerationTask, isPersonReplacementGenerationTaskActive, normalizePersonReplacementGenerationTaskIdentity } from "./personReplacementGenerationTaskIdentity.js";
const PERSON_REPLACEMENT_VIDEO_GENERATION_STATUSES = new Set(["idle", "queued", "submitting", "running", "succeeded", "failed"]);
function normalizeText(_0x257a4c) {
  return String(_0x257a4c ?? "").trim();
}
export function isPersonReplacementVideoGenerationActive(_0xb2889b) {
  return isPersonReplacementGenerationTaskActive(_0xb2889b);
}
export function normalizePersonReplacementVideoGenerationState(_0xa58554 = {}, _0xb0baf0 = "") {
  const response_4d803e = _0xa58554 && typeof _0xa58554 === "object" && !Array.isArray(_0xa58554) ? _0xa58554 : {};
  const _0x52229b = normalizeText(response_4d803e.status).toLowerCase();
  const text = normalizeText(response_4d803e.requestId);
  const personReplacementGenerationTaskIdentity = normalizePersonReplacementGenerationTaskIdentity(response_4d803e);
  const _0x322e7d = Number(response_4d803e.queueIndex);
  const _0x8443f8 = Number(response_4d803e.queueLength);
  return {
    status: PERSON_REPLACEMENT_VIDEO_GENERATION_STATUSES.has(_0x52229b) ? _0x52229b : "idle",
    shotId: normalizeText(response_4d803e.shotId) || normalizeText(_0xb0baf0),
    error: normalizeText(response_4d803e.error),
    ...(text ? {
      requestId: text
    } : {}),
    ...personReplacementGenerationTaskIdentity,
    ...(Number.isFinite(_0x322e7d) ? {
      queueIndex: _0x322e7d
    } : {}),
    ...(Number.isFinite(_0x8443f8) && _0x8443f8 >= 0 ? {
      queueLength: _0x8443f8
    } : {})
  };
}
export function getRecoverablePersonReplacementVideoTask(_0x151ffa = {}) {
  return getRecoverablePersonReplacementGenerationTask(normalizePersonReplacementVideoGenerationState(_0x151ffa));
}
export function normalizePersonReplacementVideoGenerationsByShotId(_0x53998d = {}, _0x1f1b7b = [], _0xf27014 = {}) {
  const set = new Set((Array.isArray(_0x1f1b7b) ? _0x1f1b7b : []).map(_0x54b72d => normalizeText(_0x54b72d?.id)).filter(Boolean));
  const _0xc7dbed = _0x53998d && typeof _0x53998d === "object" && !Array.isArray(_0x53998d) ? _0x53998d : {};
  const _0x2f3461 = Object.fromEntries(Object.entries(_0xc7dbed).flatMap(([_0x46aff3, _0x3cab62]) => {
    const text = normalizeText(_0x46aff3);
    if (!set.has(text)) {
      return [];
    }
    return [[text, normalizePersonReplacementVideoGenerationState(_0x3cab62, text)]];
  }));
  const personReplacementVideoGenerationState = normalizePersonReplacementVideoGenerationState(_0xf27014);
  if (set.has(personReplacementVideoGenerationState.shotId) && !_0x2f3461[personReplacementVideoGenerationState.shotId]) {
    _0x2f3461[personReplacementVideoGenerationState.shotId] = personReplacementVideoGenerationState;
  }
  return _0x2f3461;
}
export function resolvePersonReplacementVideoGenerationState(_0x907bb0 = {}, _0x1010b4 = "") {
  const text = normalizeText(_0x1010b4);
  const _0x27c353 = _0x907bb0?.videoGenerationsByShotId?.[text];
  if (_0x27c353 && typeof _0x27c353 === "object") {
    return normalizePersonReplacementVideoGenerationState(_0x27c353, text);
  }
  const personReplacementVideoGenerationState = normalizePersonReplacementVideoGenerationState(_0x907bb0?.videoGeneration);
  if (personReplacementVideoGenerationState.shotId === text) {
    return personReplacementVideoGenerationState;
  } else {
    return normalizePersonReplacementVideoGenerationState({}, text);
  }
}
export function updatePersonReplacementVideoGenerationState(_0x286884 = {}, _0x2e0343 = {}) {
  const personReplacementVideoGenerationState = normalizePersonReplacementVideoGenerationState(_0x2e0343);
  if (!personReplacementVideoGenerationState.shotId) {
    return {
      ..._0x286884
    };
  }
  const _0x2b28ac = {
    ...(_0x286884?.videoGenerationsByShotId && typeof _0x286884.videoGenerationsByShotId === "object" && !Array.isArray(_0x286884.videoGenerationsByShotId) ? _0x286884.videoGenerationsByShotId : {}),
    [personReplacementVideoGenerationState.shotId]: personReplacementVideoGenerationState
  };
  const personReplacementVideoGenerationState2 = normalizePersonReplacementVideoGenerationState(_0x286884?.videoGeneration);
  const _0x1083ac = isPersonReplacementVideoGenerationActive(personReplacementVideoGenerationState2) && isPersonReplacementVideoGenerationActive(_0x2b28ac[personReplacementVideoGenerationState2.shotId]) ? _0x2b28ac[personReplacementVideoGenerationState2.shotId] : null;
  const _0x526d0d = Object.values(_0x2b28ac).find(isPersonReplacementVideoGenerationActive);
  const _0x270767 = isPersonReplacementVideoGenerationActive(personReplacementVideoGenerationState) ? personReplacementVideoGenerationState : _0x1083ac || _0x526d0d || (personReplacementVideoGenerationState.status === "idle" ? normalizePersonReplacementVideoGenerationState() : personReplacementVideoGenerationState);
  return {
    ..._0x286884,
    videoGeneration: _0x270767,
    videoGenerationsByShotId: _0x2b28ac
  };
}
function createVideoGenerationUiRevision(_0x4da16d = {}, _0x15c157 = "") {
  const text = normalizeText(_0x15c157);
  const _0x2af585 = (Array.isArray(_0x4da16d?.shots) ? _0x4da16d.shots : []).find(_0x20ca3c => normalizeText(_0x20ca3c?.id) === text);
  return JSON.stringify({
    shotId: text,
    videoRef: normalizeText(_0x2af585?.videoRef),
    videoIterationReferenceRef: normalizeText(_0x2af585?.videoIterationReferenceRef),
    videoIterationInputRef: normalizeText(_0x2af585?.videoIterationInputRef),
    keyframeRef: normalizeText(_0x2af585?.keyframeRef),
    isReversed: _0x2af585?.isReversed === true,
    materializedIsReversed: _0x2af585?.materializedIsReversed === true,
    materializationStatus: normalizeText(_0x2af585?.materializationStatus),
    generationStatus: normalizeText(_0x2af585?.generationStatus),
    error: normalizeText(_0x2af585?.error),
    resultVideoRef: normalizeText(_0x2af585?.resultVideoRef),
    replacementVideo: _0x2af585?.replacementVideo || null,
    replacementVideoInputsBySlot: _0x2af585?.replacementVideoInputsBySlot || null,
    generation: resolvePersonReplacementVideoGenerationState(_0x4da16d?.workspace, text)
  });
}
function createVideoGenerationTimelineRevision(_0x17b9c1 = {}) {
  return JSON.stringify((Array.isArray(_0x17b9c1?.shots) ? _0x17b9c1.shots : []).map(_0x2ee0af => createVideoGenerationUiRevision(_0x17b9c1, _0x2ee0af?.id)));
}
export function resolvePersonReplacementVideoGenerationUiRefreshScope(_0x2b8970 = {}, _0x27857e = {}) {
  const text = normalizeText(_0x27857e?.workspace?.selectedShotId);
  if (createVideoGenerationUiRevision(_0x2b8970, text) !== createVideoGenerationUiRevision(_0x27857e, text)) {
    return "selected-shot";
  }
  if (createVideoGenerationTimelineRevision(_0x2b8970) !== createVideoGenerationTimelineRevision(_0x27857e)) {
    return "timeline";
  } else {
    return "";
  }
}
