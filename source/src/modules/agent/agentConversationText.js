export const AGENT_MESSAGE_CONTENT_LIMIT = 32000;
export function compactAgentConversationText(_0x46bf7a, _0xea8773) {
  const _0x5e52b2 = String(_0x46bf7a || "");
  if (_0x5e52b2.length <= _0xea8773) {
    return _0x5e52b2;
  }
  const _0x1151c2 = "\n[… middle omitted …]\n";
  const _0x1e2433 = Math.max(0, _0xea8773 - _0x1151c2.length);
  const _0x348db3 = Math.floor(_0x1e2433 * 0.4);
  const _0x4b0e4a = _0x1e2433 - _0x348db3;
  return ("" + _0x5e52b2.slice(0, _0x348db3) + _0x1151c2 + (_0x4b0e4a ? _0x5e52b2.slice(-_0x4b0e4a) : "")).slice(0, _0xea8773);
}