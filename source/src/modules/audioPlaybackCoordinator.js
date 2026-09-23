const clients = new Map();
function normalizeClientId(_0x447675) {
  return String(_0x447675 || "").trim();
}
export function registerAudioPlaybackClient(_0x222071, _0x2b95da = {}) {
  const clientId = normalizeClientId(_0x222071);
  if (!clientId) {
    return () => {};
  }
  clients.set(clientId, _0x2b95da);
  return () => {
    if (clients.get(clientId) === _0x2b95da) {
      clients.delete(clientId);
    }
  };
}
export function beginAudioPlayback(_0x5eaae6) {
  const clientId = normalizeClientId(_0x5eaae6);
  if (!clientId) {
    return;
  }
  for (const [_0x1c9641, _0x97d9] of clients.entries()) {
    if (_0x1c9641 === clientId) {
      continue;
    }
    try {
      _0x97d9?.stopForExternalPlayback?.();
    } catch {}
  }
}
export function __resetAudioPlaybackCoordinatorForTest() {
  clients.clear();
}
