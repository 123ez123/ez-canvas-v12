function normalizeText(_0x2bc991) {
  return String(_0x2bc991 || "").trim();
}
function buildOperationKey({
  kind = "",
  sourceNodeId = "",
  segmentId = ""
} = {}) {
  return [normalizeText(kind), normalizeText(sourceNodeId), normalizeText(segmentId)].join("");
}
function normalizeSegmentIds(_0x4c64f2 = {}) {
  const _0x5cba56 = [...(Array.isArray(_0x4c64f2.segmentIds) ? _0x4c64f2.segmentIds : []), _0x4c64f2.segmentId].map(normalizeText).filter(Boolean);
  return [...new Set(_0x5cba56)];
}
function operationsOverlap(_0x53731c = {}, _0x25e952 = {}) {
  if (_0x53731c.sourceNodeId !== _0x25e952.sourceNodeId) {
    return false;
  }
  const segmentIds = _0x53731c.segmentIds || [];
  const segmentIds2 = _0x25e952.segmentIds || [];
  if (segmentIds.includes("all") || segmentIds2.includes("all")) {
    return true;
  }
  const set = new Set(segmentIds);
  return segmentIds2.some(_0xc5b35b => set.has(_0xc5b35b));
}
export function createAudioVoiceSegmentEditSession() {
  const map = new Map();
  let _0x319e0a = 0;
  function _0x1453ac(_0x4bbcc0 = {}) {
    const operationKey = buildOperationKey(_0x4bbcc0);
    if (map.has(operationKey)) {
      return null;
    }
    const _0x5a40dd = {
      id: ++_0x319e0a,
      key: operationKey,
      kind: normalizeText(_0x4bbcc0.kind),
      sourceNodeId: normalizeText(_0x4bbcc0.sourceNodeId),
      segmentId: normalizeText(_0x4bbcc0.segmentId),
      segmentIds: normalizeSegmentIds(_0x4bbcc0),
      payload: _0x4bbcc0.payload ?? null,
      invalidated: false
    };
    if ([...map.values()].some(_0x5c797d => operationsOverlap(_0x5c797d, _0x5a40dd))) {
      return null;
    }
    const _0x4bf498 = _0x5a40dd;
    map.set(operationKey, _0x4bf498);
    return _0x4bf498;
  }
  function _0x495fcb(_0x5d2453, _0x7bec14 = _0x5d2453?.sourceNodeId) {
    return !!_0x5d2453 && _0x5d2453.invalidated !== true && map.get(_0x5d2453.key) === _0x5d2453 && _0x5d2453.sourceNodeId === normalizeText(_0x7bec14);
  }
  function _0x37f118(_0xcfcfa6) {
    if (!_0x495fcb(_0xcfcfa6)) {
      return false;
    }
    map.delete(_0xcfcfa6.key);
    _0xcfcfa6.invalidated = true;
    return true;
  }
  function _0x5d00fe() {
    map.forEach(_0x536431 => {
      _0x536431.invalidated = true;
    });
    map.clear();
  }
  function _0x2c3096(_0x53eb58 = {}) {
    const text = normalizeText(_0x53eb58.kind);
    const text2 = normalizeText(_0x53eb58.sourceNodeId);
    return [...map.values()].filter(_0x550d58 => _0x550d58.invalidated !== true && (!text || _0x550d58.kind === text) && (!text2 || _0x550d58.sourceNodeId === text2));
  }
  function _0x2bd9c4(_0x54dc41, _0x40a404) {
    const text = normalizeText(_0x54dc41);
    const text2 = normalizeText(_0x40a404);
    if (!text || !text2) {
      return false;
    }
    return _0x2c3096({
      sourceNodeId: text
    }).some(_0x39c68a => _0x39c68a.segmentIds.includes("all") || _0x39c68a.segmentIds.includes(text2));
  }
  return {
    begin: _0x1453ac,
    finish: _0x37f118,
    getActiveCount: () => map.size,
    invalidateAll: _0x5d00fe,
    isCurrent: _0x495fcb,
    isSegmentReserved: _0x2bd9c4,
    listActive: _0x2c3096
  };
}
