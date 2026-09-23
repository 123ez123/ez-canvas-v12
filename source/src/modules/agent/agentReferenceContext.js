const DEFAULT_RECENT_CREATION_GROUP_LIMIT = 8;
const DEFAULT_RECENT_CREATED_NODE_LIMIT = 12;
function normalizeId(_0x5d08f6) {
  return String(_0x5d08f6 || "").trim();
}
export function buildAgentReferenceContext({
  canvas = {},
  operationLedger = [],
  creationGroupLimit = DEFAULT_RECENT_CREATION_GROUP_LIMIT,
  createdNodeLimit = DEFAULT_RECENT_CREATED_NODE_LIMIT
} = {}) {
  const set = new Set((Array.isArray(canvas.nodes) ? canvas.nodes : []).map(_0x2414b9 => normalizeId(_0x2414b9?.id || _0x2414b9?.nodeId)).filter(Boolean));
  const _0x1becab = [];
  const _0x5cf335 = [];
  const set2 = new Set();
  const _0x3adb1c = Array.isArray(operationLedger) ? operationLedger : [];
  for (let _0x27391d = _0x3adb1c.length - 1; _0x27391d >= 0; _0x27391d -= 1) {
    if (_0x5cf335.length >= creationGroupLimit || _0x1becab.length >= createdNodeLimit) {
      break;
    }
    const response_175be7 = _0x3adb1c[_0x27391d] || {};
    if (response_175be7.status !== "success" || response_175be7.ok === false) {
      continue;
    }
    const _0x1b3af9 = (Array.isArray(response_175be7.createdNodeIds) ? response_175be7.createdNodeIds : []).map(normalizeId).filter(_0x4203ef => _0x4203ef && set.has(_0x4203ef) && !set2.has(_0x4203ef)).slice(0, Math.max(0, createdNodeLimit - _0x1becab.length));
    if (_0x1b3af9.length === 0) {
      continue;
    }
    _0x1b3af9.forEach(_0x1e62b6 => set2.add(_0x1e62b6));
    _0x1becab.push(..._0x1b3af9);
    _0x5cf335.push({
      operationId: normalizeId(response_175be7.id || response_175be7.operationId),
      runId: normalizeId(response_175be7.runId),
      commandId: normalizeId(response_175be7.commandId),
      nodeIds: _0x1b3af9,
      completedAt: Number(response_175be7.completedAt || response_175be7.startedAt || 0)
    });
  }
  return {
    recentCreatedNodeIds: _0x1becab,
    recentCreationGroups: _0x5cf335
  };
}
