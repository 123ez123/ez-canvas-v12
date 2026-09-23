const COLORS = ["--blue", "--green", "--purple", "--cyan", "--red", "--indigo", "--group-pink", "--warning-text"];
export function collaborationMemberColor(_0x137cfa) {
  let _0x2185e2 = 2166136261;
  for (const _0xb75cc5 of String(_0x137cfa?.id || "")) {
    _0x2185e2 = Math.imul(_0x2185e2 ^ _0xb75cc5.charCodeAt(0), 16777619) >>> 0;
  }
  const _0x222136 = Number.isInteger(_0x137cfa?.colorIndex) ? _0x137cfa.colorIndex : _0x2185e2 % 24;
  const _0x582e8c = "var(" + COLORS[_0x222136 % COLORS.length] + ")";
  if (_0x222136 < COLORS.length) {
    return _0x582e8c;
  } else {
    return "color-mix(in srgb, " + _0x582e8c + " " + (_0x222136 % 24 < 16 ? 70 : 45) + "%, var(--text-primary))";
  }
}