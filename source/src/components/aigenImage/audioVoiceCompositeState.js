function normalizeText(_0x3840cf) {
  return String(_0x3840cf ?? "").trim();
}
export function resolveAudioVoiceCompositeState({
  voiceTypeValue = "",
  voiceTypeLabel = "",
  speakerIdValue = "",
  voiceModeValue = "",
  defaultModeValue = "default",
  customModeValue = "custom"
} = {}) {
  const text = normalizeText(speakerIdValue);
  const text2 = normalizeText(voiceModeValue);
  const text3 = normalizeText(defaultModeValue) || "default";
  const text4 = normalizeText(customModeValue) || "custom";
  const _0x64fd96 = String(voiceTypeLabel ?? voiceTypeValue ?? "").trim();
  const _0x2df6a3 = text2 ? text2 === text4 : text.length > 0;
  return {
    voiceTypeValue: voiceTypeValue,
    voiceTypeLabel: _0x64fd96,
    speakerIdValue: text,
    voiceModeValue: text2,
    defaultModeValue: text3,
    customModeValue: text4,
    isCustomMode: _0x2df6a3,
    customAreaDisabled: !_0x2df6a3,
    defaultAreaDisabled: _0x2df6a3,
    customAreaClassName: _0x2df6a3 ? "" : " is-disabled",
    defaultAreaClassName: _0x2df6a3 ? " is-disabled" : "",
    triggerLabel: _0x2df6a3 ? "自定义音色" : "音色：\"" + _0x64fd96 + "\""
  };
}
