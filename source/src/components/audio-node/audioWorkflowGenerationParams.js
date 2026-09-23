function getPlainParams(_0x338893) {
  if (_0x338893 && typeof _0x338893 === "object" && !Array.isArray(_0x338893)) {
    return {
      ..._0x338893
    };
  } else {
    return {};
  }
}
function hasOwnParam(_0x324ae1, _0x1c0a94) {
  return Object.prototype.hasOwnProperty.call(_0x324ae1, _0x1c0a94);
}
function resolvePersistedVoiceParams(_0x497796, _0x385712) {
  const hasOwnParam2 = hasOwnParam(_0x385712, "speakerId") || hasOwnParam(_0x385712, "voiceMode");
  const _0x34cf6e = String(_0x497796.speakerId ?? "").trim();
  const _0xaf4166 = hasOwnParam2 ? String(_0x385712.speakerId ?? "").trim() : _0x34cf6e;
  const _0x3bb027 = hasOwnParam2 ? String(_0x385712.voiceMode ?? (_0xaf4166 ? "custom" : "default")).trim() : String(_0x497796.voiceMode ?? (_0xaf4166 ? "custom" : "default")).trim();
  return {
    speakerId: _0xaf4166,
    voiceMode: _0x3bb027
  };
}
export function buildAudioWorkflowGenerationParams({
  schemaDefaults = {},
  savedParams = {},
  currentParams = {},
  extraParams = {},
  targetHasSpeakerId = false
} = {}) {
  const plainParams = getPlainParams(savedParams);
  const plainParams2 = getPlainParams(currentParams);
  const persistedVoiceParams = resolvePersistedVoiceParams(plainParams, plainParams2);
  delete plainParams.speakerId;
  delete plainParams.voiceMode;
  const _0x7557e2 = {
    ...getPlainParams(schemaDefaults),
    ...plainParams,
    ...getPlainParams(extraParams)
  };
  if (targetHasSpeakerId) {
    _0x7557e2.speakerId = persistedVoiceParams.speakerId;
    _0x7557e2.voiceMode = persistedVoiceParams.voiceMode;
  }
  return _0x7557e2;
}
