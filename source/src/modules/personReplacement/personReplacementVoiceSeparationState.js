import { localPathToUrl } from "../../utils/localMediaPath.js";
const PERSON_REPLACEMENT_VOICE_SEPARATION_STATUSES = new Set(["idle", "submitting", "running", "succeeded", "failed", "cancelled"]);
const PERSON_REPLACEMENT_ACTIVE_VOICE_SEPARATION_STATUSES = new Set(["submitting", "running"]);
function normalizeText(_0x1015ff) {
  return String(_0x1015ff ?? "").trim();
}
export function normalizePersonReplacementVoiceSeparationState(_0x3044cb = {}) {
  const response_11e176 = _0x3044cb && typeof _0x3044cb === "object" ? _0x3044cb : {};
  const _0x993383 = normalizeText(response_11e176.status).toLowerCase();
  return {
    sourceId: normalizeText(response_11e176.sourceId),
    status: PERSON_REPLACEMENT_VOICE_SEPARATION_STATUSES.has(_0x993383) ? _0x993383 : "idle",
    requestId: normalizeText(response_11e176.requestId),
    inputRevision: normalizeText(response_11e176.inputRevision),
    taskId: normalizeText(response_11e176.taskId),
    providerProfileId: normalizeText(response_11e176.providerProfileId),
    startedAt: normalizeText(response_11e176.startedAt),
    completedAt: normalizeText(response_11e176.completedAt),
    vocalsAudioRef: normalizeText(response_11e176.vocalsAudioRef),
    vocalsAudioUrl: normalizeText(response_11e176.vocalsAudioUrl),
    backgroundAudioRef: normalizeText(response_11e176.backgroundAudioRef),
    backgroundAudioUrl: normalizeText(response_11e176.backgroundAudioUrl),
    error: normalizeText(response_11e176.error)
  };
}
export function normalizePersonReplacementVoiceSeparationsBySourceId(_0x3b8ab4 = {}) {
  const _0x3ad337 = _0x3b8ab4 && typeof _0x3b8ab4 === "object" && !Array.isArray(_0x3b8ab4) ? _0x3b8ab4 : {};
  return Object.fromEntries(Object.entries(_0x3ad337).map(([_0x19bdec, _0x5eb3d2]) => {
    const text = normalizeText(_0x19bdec || _0x5eb3d2?.sourceId);
    if (text) {
      return [text, normalizePersonReplacementVoiceSeparationState({
        ..._0x5eb3d2,
        sourceId: text
      })];
    } else {
      return null;
    }
  }).filter(Boolean));
}
export function resolvePersonReplacementVoiceSeparationState(_0x85c900 = {}, _0x51fffe = "") {
  const text = normalizeText(_0x51fffe);
  return normalizePersonReplacementVoiceSeparationState({
    ...(_0x85c900?.audio?.voiceSeparationsBySourceId?.[text] || {}),
    sourceId: text
  });
}
export function updatePersonReplacementVoiceSeparationState(_0x3af312 = {}, _0x189a5f = {}) {
  const personReplacementVoiceSeparationState = normalizePersonReplacementVoiceSeparationState(_0x189a5f);
  if (!personReplacementVoiceSeparationState.sourceId) {
    return _0x3af312;
  }
  return {
    ..._0x3af312,
    voiceSeparationsBySourceId: {
      ...normalizePersonReplacementVoiceSeparationsBySourceId(_0x3af312.voiceSeparationsBySourceId),
      [personReplacementVoiceSeparationState.sourceId]: personReplacementVoiceSeparationState
    }
  };
}
export function isPersonReplacementVoiceSeparationActive(_0x51c367 = {}) {
  return PERSON_REPLACEMENT_ACTIVE_VOICE_SEPARATION_STATUSES.has(normalizePersonReplacementVoiceSeparationState(_0x51c367).status);
}
export function resolvePersonReplacementVoiceInput(_0x504c42 = {}, _0x9730be = "") {
  const text = normalizeText(_0x9730be);
  const _0x3a3389 = (Array.isArray(_0x504c42?.sources) ? _0x504c42.sources : []).find(_0x5513ae => normalizeText(_0x5513ae?.id) === text);
  const personReplacementVoiceSeparationState = resolvePersonReplacementVoiceSeparationState(_0x504c42, text);
  const text2 = normalizeText(personReplacementVoiceSeparationState.vocalsAudioRef || personReplacementVoiceSeparationState.vocalsAudioUrl);
  return {
    kind: text2 ? "clean-vocals" : "original-video",
    mediaRef: text2 || normalizeText(_0x3a3389?.videoRef),
    audioUrl: normalizeText(personReplacementVoiceSeparationState.vocalsAudioUrl || localPathToUrl(personReplacementVoiceSeparationState.vocalsAudioRef) || text2),
    separation: personReplacementVoiceSeparationState,
    source: _0x3a3389
  };
}
export function createPersonReplacementVoiceSeparationRevision({
  project = {},
  source = {}
} = {}) {
  return JSON.stringify({
    projectId: normalizeText(project?.id),
    sourceId: normalizeText(source?.id),
    videoRef: normalizeText(source?.videoRef)
  });
}
