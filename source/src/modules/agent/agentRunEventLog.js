import { normalizeAgentSkillUsageSnapshots } from "./agentSkillUsage.js";
const MAX_EVENT_MESSAGE_CHARS = 320;
const MAX_EVENT_IDS = 24;
function truncateText(_0x228542, _0x1a5245 = MAX_EVENT_MESSAGE_CHARS) {
  const _0x31c296 = String(_0x228542 || "").replace(/\s+/g, " ").trim();
  if (_0x31c296.length <= _0x1a5245) {
    return _0x31c296;
  } else {
    return _0x31c296.slice(0, Math.max(0, _0x1a5245 - 3)) + "...";
  }
}
function normalizeStringArray(_0x5df154) {
  if (Array.isArray(_0x5df154)) {
    return [...new Set(_0x5df154.map(_0x364cc6 => String(_0x364cc6 || "").trim()).filter(Boolean))].slice(0, MAX_EVENT_IDS);
  } else {
    return [];
  }
}
function normalizeTimestamp(_0x9a3b3a, _0x4266ea = Date.now()) {
  const _0x32bcc6 = Number(_0x9a3b3a);
  if (Number.isFinite(_0x32bcc6) && _0x32bcc6 > 0) {
    return _0x32bcc6;
  } else {
    return _0x4266ea;
  }
}
export function normalizeAgentRunEvent(response_4c0029 = {}, _0x301b38 = Date.now()) {
  const _0x4364ba = String(response_4c0029.type || "").trim();
  if (!_0x4364ba) {
    return null;
  }
  const timestamp = normalizeTimestamp(response_4c0029.ts, _0x301b38);
  const _0x250924 = {
    id: String(response_4c0029.id || "").trim(),
    runId: String(response_4c0029.runId || "").trim(),
    conversationId: String(response_4c0029.conversationId || "").trim(),
    projectId: String(response_4c0029.projectId || "").trim(),
    type: _0x4364ba,
    status: String(response_4c0029.status || "").trim(),
    step: Math.max(0, Math.trunc(Number(response_4c0029.step || 0))),
    commandId: String(response_4c0029.commandId || "").trim(),
    ok: response_4c0029.ok === true ? true : response_4c0029.ok === false ? false : null,
    errorCode: String(response_4c0029.errorCode || "").trim(),
    message: truncateText(response_4c0029.message || response_4c0029.reason || ""),
    channel: String(response_4c0029.channel || "").trim().slice(0, 80),
    ts: timestamp
  };
  const stringArray = normalizeStringArray(response_4c0029.commandIds);
  const stringArray2 = normalizeStringArray(response_4c0029.modelIds);
  if (stringArray.length > 0) {
    _0x250924.commandIds = stringArray;
  }
  if (stringArray2.length > 0) {
    _0x250924.modelIds = stringArray2;
  }
  const stringArray3 = normalizeStringArray(response_4c0029.skillIds);
  const agentSkillUsageSnapshots = normalizeAgentSkillUsageSnapshots(response_4c0029.skillSnapshots);
  if (stringArray3.length > 0) {
    _0x250924.skillIds = stringArray3;
  }
  if (agentSkillUsageSnapshots.length > 0) {
    _0x250924.skillSnapshots = agentSkillUsageSnapshots;
  }
  if (response_4c0029.confirmed === true) {
    _0x250924.confirmed = true;
  }
  return _0x250924;
}
export function replayAgentRunEvents(_0x58f58c = [], {
  runId = ""
} = {}) {
  const _0x116398 = String(runId || "").trim();
  const _0x57a22a = (Array.isArray(_0x58f58c) ? _0x58f58c : []).map(_0x16f7c6 => normalizeAgentRunEvent(_0x16f7c6)).filter(_0x4d816e => _0x4d816e && (!_0x116398 || _0x4d816e.runId === _0x116398)).sort((_0x266a07, _0x1f3a5c) => _0x266a07.ts - _0x1f3a5c.ts);
  const _0x4a6b4f = _0x57a22a[0] || null;
  const _0x175cee = _0x57a22a.at(-1) || null;
  const _0x23970a = _0x57a22a.filter(_0x407775 => _0x407775.type === "tool.completed" && _0x407775.commandId).map(response_5d159d => ({
    commandId: response_5d159d.commandId,
    ok: response_5d159d.ok,
    step: response_5d159d.step,
    confirmed: response_5d159d.confirmed === true
  }));
  const _0x4d06e0 = _0x57a22a.filter(_0x4e4971 => _0x4e4971.type.startsWith("approval."));
  const _0x32d74a = _0x57a22a.filter(response_5dc622 => response_5dc622.ok === false || response_5dc622.status === "failed" || response_5dc622.errorCode);
  const status = [..._0x57a22a].reverse().find(response_4f109e => response_4f109e.type === "run.status" && response_4f109e.status)?.status || "";
  return {
    runId: _0x116398 || _0x4a6b4f?.runId || "",
    status: status,
    startedAt: _0x4a6b4f?.ts || 0,
    endedAt: _0x175cee?.ts || 0,
    durationMs: _0x4a6b4f && _0x175cee ? Math.max(0, _0x175cee.ts - _0x4a6b4f.ts) : 0,
    eventCount: _0x57a22a.length,
    commandSequence: _0x23970a,
    toolSuccessCount: _0x23970a.filter(response_2c87b6 => response_2c87b6.ok === true).length,
    toolFailureCount: _0x23970a.filter(response_f03d06 => response_f03d06.ok === false).length,
    approvalRequestedCount: _0x4d06e0.filter(_0x2eaf11 => _0x2eaf11.type === "approval.requested").length,
    approvalConfirmedCount: _0x4d06e0.filter(_0x23361f => _0x23361f.type === "approval.confirmed").length,
    approvalCancelledCount: _0x4d06e0.filter(_0x31374a => _0x31374a.type === "approval.cancelled").length,
    discoveryCount: _0x57a22a.filter(_0x3f66f2 => _0x3f66f2.type === "capability.discovered").length,
    errors: _0x32d74a.map(_0x2c10a0 => ({
      type: _0x2c10a0.type,
      commandId: _0x2c10a0.commandId,
      errorCode: _0x2c10a0.errorCode,
      message: _0x2c10a0.message
    })),
    events: _0x57a22a
  };
}
