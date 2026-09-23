import { normalizeAgentRunEvent } from "./agentRunEventLog.js";
import { normalizeAgentReplyVersions, normalizeAgentReplyVersionChange, createAgentReplyVersionChange, applyAgentReplyVersionChange } from "./agentReplyVersions.js";
import { normalizeAgentAssistantContext } from "./agentAssistantConversation.js";
import { AGENT_MESSAGE_CONTENT_LIMIT, compactAgentConversationText } from "./agentConversationText.js";
import { normalizeAgentOperation, normalizeAgentTaskBinding } from "./agentDurableRunState.js";
const SESSION_EVENT_TYPES = new Set(["turn.started", "turn.updated", "turn.completed", "item.started", "item.updated", "item.completed", "audit.recorded"]);
const SESSION_ITEM_TYPES = new Set(["message", "tool", "approval", "task", "audit"]);
const TERMINAL_TURN_STATUSES = new Set(["cancelled", "chat", "completed", "failed", "need_clarification", "stopped", "success"]);
const TERMINAL_ITEM_STATUSES = new Set(["cancelled", "completed", "complete", "done", "error", "fail", "failed", "stopped", "success", "succeeded", "undone"]);
const MAX_MESSAGE_CONTENT_CHARS = AGENT_MESSAGE_CONTENT_LIMIT;
const MAX_PROJECTED_RUN_EVENTS = 120;
const MAX_PROJECTED_OPERATIONS = 120;
const MAX_PROJECTED_TASK_BINDINGS = 24;
function normalizeTimestamp(_0x101b33, _0x5f410f = Date.now()) {
  const _0x38f61b = Number(_0x101b33);
  if (Number.isFinite(_0x38f61b) && _0x38f61b > 0) {
    return _0x38f61b;
  } else {
    return _0x5f410f;
  }
}
function normalizeSequence(_0x5e6eec, _0x2d3653 = 1) {
  const _0x4e9f25 = Math.trunc(Number(_0x5e6eec));
  if (Number.isFinite(_0x4e9f25) && _0x4e9f25 > 0) {
    return _0x4e9f25;
  } else {
    return _0x2d3653;
  }
}
function cloneJson(_0x43f5d7, _0x597ed1 = null) {
  try {
    return JSON.parse(JSON.stringify(_0x43f5d7));
  } catch {
    return _0x597ed1;
  }
}
function normalizeMessageSnapshot(response_1838df = {}, _0x189530 = Date.now()) {
  if (!response_1838df || typeof response_1838df !== "object" || Array.isArray(response_1838df)) {
    return null;
  }
  const _0x4ba5d0 = compactAgentConversationText(response_1838df.content || response_1838df.reply || response_1838df.message || response_1838df.question || "", MAX_MESSAGE_CONTENT_CHARS);
  const _0x36d854 = String(response_1838df.status || "").trim().slice(0, 120);
  if (!_0x4ba5d0 && !_0x36d854) {
    return null;
  }
  const _0x11bed2 = {
    role: String(response_1838df.role || "assistant").trim().slice(0, 32) || "assistant",
    content: _0x4ba5d0,
    status: _0x36d854,
    ts: normalizeTimestamp(response_1838df.ts, _0x189530)
  };
  const _0x2ce876 = String(response_1838df.messageType || response_1838df.type || "text").trim();
  if (_0x2ce876 && _0x2ce876 !== "text") {
    _0x11bed2.messageType = _0x2ce876.slice(0, 40);
  }
  if (_0x11bed2.role === "user" && Array.isArray(response_1838df.inputRefs)) {
    _0x11bed2.inputRefs = cloneJson(response_1838df.inputRefs.slice(0, 12), []);
  }
  if (_0x11bed2.role === "assistant" && response_1838df.diagnostic) {
    _0x11bed2.diagnostic = cloneJson(response_1838df.diagnostic, null);
  }
  if (_0x11bed2.role === "assistant") {
    const agentAssistantContext = normalizeAgentAssistantContext(response_1838df.assistantContext);
    if (agentAssistantContext) {
      _0x11bed2.assistantContext = agentAssistantContext;
    }
    const agentReplyVersions = normalizeAgentReplyVersions(response_1838df.replyVersions);
    if (agentReplyVersions) {
      _0x11bed2.replyVersions = agentReplyVersions;
    }
  }
  if (_0x11bed2.messageType && response_1838df.task) {
    _0x11bed2.task = cloneJson(response_1838df.task, null);
  }
  return _0x11bed2;
}
function normalizePayload(_0xe4638c = {}, _0x4d5f30 = Date.now()) {
  const _0x6880f = _0xe4638c.payload && typeof _0xe4638c.payload === "object" ? _0xe4638c.payload : {};
  if (_0xe4638c.itemType === "message") {
    const messageSnapshot = normalizeMessageSnapshot(_0x6880f.message, _0x4d5f30);
    const agentReplyVersionChange = normalizeAgentReplyVersionChange(_0x6880f.replyVersionChange);
    if (messageSnapshot) {
      return {
        message: messageSnapshot,
        ...(agentReplyVersionChange ? {
          replyVersionChange: agentReplyVersionChange
        } : {})
      };
    } else {
      return null;
    }
  }
  if (_0xe4638c.itemType === "tool") {
    const agentOperation = normalizeAgentOperation(_0x6880f.operation, _0x4d5f30);
    if (agentOperation) {
      return {
        operation: agentOperation
      };
    } else {
      return null;
    }
  }
  if (_0xe4638c.itemType === "task") {
    const agentTaskBinding = normalizeAgentTaskBinding(_0x6880f.taskBinding);
    if (agentTaskBinding) {
      return {
        taskBinding: agentTaskBinding
      };
    } else {
      return null;
    }
  }
  const agentRunEvent = normalizeAgentRunEvent(_0x6880f.runEvent, _0x4d5f30);
  if (agentRunEvent) {
    return {
      runEvent: agentRunEvent
    };
  } else {
    return null;
  }
}
export function normalizeAgentSessionEvent(response_1715d8 = {}, {
  fallbackTs = Date.now(),
  fallbackSeq = 1
} = {}) {
  if (!response_1715d8 || typeof response_1715d8 !== "object" || Array.isArray(response_1715d8)) {
    return null;
  }
  const _0x527093 = String(response_1715d8.id || "").trim();
  const _0xcb05df = String(response_1715d8.conversationId || "").trim();
  const _0x18a904 = String(response_1715d8.type || "").trim();
  const _0x24f3f8 = String(response_1715d8.itemType || "audit").trim();
  if (!_0x527093 || !_0xcb05df || !SESSION_EVENT_TYPES.has(_0x18a904) || !SESSION_ITEM_TYPES.has(_0x24f3f8)) {
    return null;
  }
  const timestamp = normalizeTimestamp(response_1715d8.ts, fallbackTs);
  const payload = normalizePayload({
    ...response_1715d8,
    itemType: _0x24f3f8
  }, timestamp);
  if (!payload) {
    return null;
  }
  return {
    id: _0x527093,
    seq: normalizeSequence(response_1715d8.seq, fallbackSeq),
    conversationId: _0xcb05df,
    projectId: String(response_1715d8.projectId || "").trim(),
    turnId: String(response_1715d8.turnId || "").trim(),
    itemId: String(response_1715d8.itemId || "").trim(),
    type: _0x18a904,
    itemType: _0x24f3f8,
    status: String(response_1715d8.status || "").trim().slice(0, 80),
    ts: timestamp,
    payload: payload
  };
}
export function createAgentMessageSessionEvent({
  id = "",
  seq = 0,
  conversationId = "",
  projectId = "",
  turnId = "",
  itemId = "",
  message = {},
  previousMessage = null
} = {}) {
  const agentReplyVersionChange = createAgentReplyVersionChange(message, previousMessage);
  const _0x32943f = {
    ...message
  };
  if (agentReplyVersionChange) {
    delete _0x32943f.replyVersions;
  }
  return normalizeAgentSessionEvent({
    id: id,
    seq: seq,
    conversationId: conversationId,
    projectId: projectId,
    turnId: turnId,
    itemId: itemId,
    type: "item.completed",
    itemType: "message",
    status: String(message.status || "completed").trim() || "completed",
    ts: message.ts,
    payload: {
      message: _0x32943f,
      ...(agentReplyVersionChange ? {
        replyVersionChange: agentReplyVersionChange
      } : {})
    }
  });
}
function getRunSessionEventShape(response_564f3f = {}) {
  const _0x3c3f50 = String(response_564f3f.type || "").trim();
  const _0x59ed71 = String(response_564f3f.status || "").trim();
  if (_0x3c3f50 === "run.status") {
    return {
      type: _0x59ed71 === "planning" ? "turn.started" : TERMINAL_TURN_STATUSES.has(_0x59ed71) ? "turn.completed" : "turn.updated",
      itemType: "audit",
      itemId: ""
    };
  }
  if (_0x3c3f50 === "approval.requested") {
    return {
      type: "item.started",
      itemType: "approval"
    };
  }
  if (_0x3c3f50 === "approval.confirmed" || _0x3c3f50 === "approval.cancelled") {
    return {
      type: "item.completed",
      itemType: "approval"
    };
  }
  return {
    type: "audit.recorded",
    itemType: "audit",
    itemId: ""
  };
}
export function createAgentRunSessionEvent({
  id = "",
  seq = 0,
  conversationId = "",
  projectId = "",
  itemId = "",
  runEvent = {}
} = {}) {
  const runSessionEventShape = getRunSessionEventShape(runEvent);
  const _0x4210cd = String(runEvent.commandId || "").trim();
  const _0x51959c = Math.max(0, Math.trunc(Number(runEvent.step || 0)));
  const _0x2ba855 = runSessionEventShape.itemType === "approval" ? String(runEvent.runId || "").trim() + ":approval:" + _0x51959c + ":" + (_0x4210cd || "plan") : "";
  return normalizeAgentSessionEvent({
    id: id,
    seq: seq,
    conversationId: conversationId,
    projectId: projectId,
    turnId: runEvent.runId,
    itemId: itemId || _0x2ba855 || runSessionEventShape.itemId,
    type: runSessionEventShape.type,
    itemType: runSessionEventShape.itemType,
    status: runEvent.status,
    ts: runEvent.ts,
    payload: {
      runEvent: runEvent
    }
  });
}
function getItemLifecycleType(_0x2950d7 = "") {
  const _0x512563 = String(_0x2950d7 || "").trim();
  if (TERMINAL_ITEM_STATUSES.has(_0x512563)) {
    return "item.completed";
  }
  if (["pending", "queued", "running", "submitted"].includes(_0x512563)) {
    return "item.started";
  }
  return "item.updated";
}
export function createAgentOperationSessionEvent({
  id = "",
  seq = 0,
  conversationId = "",
  projectId = "",
  operation = {}
} = {}) {
  return normalizeAgentSessionEvent({
    id: id,
    seq: seq,
    conversationId: conversationId,
    projectId: projectId,
    turnId: operation.runId,
    itemId: operation.id || operation.operationId,
    type: getItemLifecycleType(operation.status),
    itemType: "tool",
    status: operation.status,
    ts: operation.completedAt || operation.startedAt,
    payload: {
      operation: operation
    }
  });
}
export function createAgentTaskSessionEvent({
  id = "",
  seq = 0,
  conversationId = "",
  projectId = "",
  taskBinding = {}
} = {}) {
  return normalizeAgentSessionEvent({
    id: id,
    seq: seq,
    conversationId: conversationId,
    projectId: projectId,
    turnId: taskBinding.turnId,
    itemId: taskBinding.id,
    type: getItemLifecycleType(taskBinding.status),
    itemType: "task",
    status: taskBinding.status,
    ts: taskBinding.updatedAt || taskBinding.createdAt,
    payload: {
      taskBinding: taskBinding
    }
  });
}
function sortSessionEvents(_0x34a5bf = []) {
  return [..._0x34a5bf].sort((_0x450179, _0x32fa0b) => {
    const _0x44f345 = Number(_0x450179.seq || 0) - Number(_0x32fa0b.seq || 0);
    if (_0x44f345 !== 0) {
      return _0x44f345;
    }
    const _0x2f5889 = Number(_0x450179.ts || 0) - Number(_0x32fa0b.ts || 0);
    if (_0x2f5889 !== 0) {
      return _0x2f5889;
    }
    return String(_0x450179.id || "").localeCompare(String(_0x32fa0b.id || ""));
  });
}
export function projectAgentSessionEvents(_0x30bd12 = []) {
  const _0x5a0fbd = sortSessionEvents((Array.isArray(_0x30bd12) ? _0x30bd12 : []).map((_0x42a7d8, _0x556ab9) => normalizeAgentSessionEvent(_0x42a7d8, {
    fallbackSeq: _0x556ab9 + 1
  })).filter(Boolean));
  const map = new Map();
  const _0x1f2779 = [];
  const map2 = new Map();
  const map3 = new Map();
  const map4 = new Map();
  const map5 = new Map();
  for (const response_350550 of _0x5a0fbd) {
    const turnId = response_350550.turnId;
    if (turnId) {
      const response_12ba59 = map4.get(turnId) || {
        id: turnId,
        status: "",
        startedAt: response_350550.ts,
        updatedAt: response_350550.ts,
        completedAt: 0,
        itemIds: []
      };
      response_12ba59.updatedAt = response_350550.ts;
      if (response_350550.status) {
        response_12ba59.status = response_350550.status;
      }
      if (response_350550.type === "turn.started") {
        response_12ba59.startedAt = response_350550.ts;
      }
      if (response_350550.type === "turn.completed") {
        response_12ba59.completedAt = response_350550.ts;
      }
      if (response_350550.itemId && !response_12ba59.itemIds.includes(response_350550.itemId)) {
        response_12ba59.itemIds.push(response_350550.itemId);
      }
      map4.set(turnId, response_12ba59);
    }
    if (response_350550.itemId) {
      const response_10ce46 = map5.get(response_350550.itemId) || {
        id: response_350550.itemId,
        turnId: turnId,
        type: response_350550.itemType,
        status: "",
        startedAt: response_350550.ts,
        updatedAt: response_350550.ts,
        completedAt: 0
      };
      response_10ce46.turnId = turnId || response_10ce46.turnId;
      response_10ce46.type = response_350550.itemType;
      response_10ce46.status = response_350550.status || response_10ce46.status;
      response_10ce46.updatedAt = response_350550.ts;
      if (response_350550.type === "item.completed") {
        response_10ce46.completedAt = response_350550.ts;
      }
      map5.set(response_350550.itemId, response_10ce46);
    }
    if (response_350550.payload.message) {
      const itemId = response_350550.itemId || response_350550.id;
      const _0xd34e4a = cloneJson(response_350550.payload.message, {});
      if (response_350550.payload.replyVersionChange) {
        _0xd34e4a.replyVersions = applyAgentReplyVersionChange(map.get(itemId), response_350550.payload.replyVersionChange);
      }
      map.set(itemId, _0xd34e4a);
    }
    if (response_350550.payload.runEvent) {
      _0x1f2779.push(cloneJson(response_350550.payload.runEvent, {}));
    }
    if (response_350550.payload.operation) {
      map2.set(response_350550.payload.operation.id, cloneJson(response_350550.payload.operation, {}));
    }
    if (response_350550.payload.taskBinding) {
      map3.set(response_350550.payload.taskBinding.id, cloneJson(response_350550.payload.taskBinding, {}));
    }
  }
  return {
    events: _0x5a0fbd.map(_0xc0b745 => cloneJson(_0xc0b745, {})),
    messages: [...map.values()],
    runEvents: _0x1f2779.slice(-MAX_PROJECTED_RUN_EVENTS),
    operationLedger: [...map2.values()].slice(-MAX_PROJECTED_OPERATIONS),
    taskBindings: [...map3.values()].slice(-MAX_PROJECTED_TASK_BINDINGS),
    turns: [...map4.values()].map(_0x2154e1 => cloneJson(_0x2154e1, {})),
    items: [...map5.values()].map(_0x16a68d => cloneJson(_0x16a68d, {}))
  };
}
function valuesMatch(_0x3eb213, _0x1bdda1) {
  return JSON.stringify(_0x3eb213) === JSON.stringify(_0x1bdda1);
}
export function compareAgentSessionProjection({
  projection = {},
  messages = [],
  runEvents = [],
  operationLedger = [],
  taskBindings = []
} = {}) {
  const _0x250902 = (Array.isArray(messages) ? messages : []).map(_0x5c1482 => normalizeMessageSnapshot(_0x5c1482, _0x5c1482?.ts)).filter(Boolean);
  const _0x22855c = (Array.isArray(runEvents) ? runEvents : []).map(_0x2262aa => normalizeAgentRunEvent(_0x2262aa, _0x2262aa?.ts)).filter(Boolean);
  const _0x2a7e15 = (Array.isArray(operationLedger) ? operationLedger : []).map(_0x27af88 => normalizeAgentOperation(_0x27af88, _0x27af88?.startedAt)).filter(Boolean);
  const _0x5718b0 = (Array.isArray(taskBindings) ? taskBindings : []).map(_0x18f909 => normalizeAgentTaskBinding(_0x18f909)).filter(Boolean);
  const _0x528df9 = {
    messages: valuesMatch(projection.messages || [], _0x250902),
    runEvents: valuesMatch(projection.runEvents || [], _0x22855c),
    operationLedger: valuesMatch(projection.operationLedger || [], _0x2a7e15),
    taskBindings: valuesMatch(projection.taskBindings || [], _0x5718b0)
  };
  return {
    ..._0x528df9,
    ok: Object.values(_0x528df9).every(Boolean),
    mismatches: Object.entries(_0x528df9).filter(([, _0x13155f]) => !_0x13155f).map(([_0x53abab]) => _0x53abab)
  };
}
export function createAgentSessionEventsFromLegacyState({
  conversationId = "",
  projectId = "",
  messages = [],
  runEvents = [],
  operationLedger = [],
  taskBindings = []
} = {}) {
  const _0x17ef56 = [];
  let _0x20ced6 = 0;
  const _0x396ff5 = (_0x2bfce8, _0x51d5d2, _0x288db7, _0x4f362c) => {
    const _0x42371b = ++_0x20ced6;
    const _0x31bc30 = _0x2bfce8({
      id: conversationId + ":migrated:" + _0x288db7 + ":" + (_0x4f362c + 1),
      seq: _0x42371b,
      conversationId: conversationId,
      projectId: projectId,
      ...(_0x288db7 === "message" ? {
        itemId: conversationId + ":message:" + (_0x4f362c + 1)
      } : {}),
      ...(_0x288db7 === "message" ? {
        message: _0x51d5d2
      } : {}),
      ...(_0x288db7 === "run" ? {
        runEvent: _0x51d5d2
      } : {}),
      ...(_0x288db7 === "operation" ? {
        operation: _0x51d5d2
      } : {}),
      ...(_0x288db7 === "task" ? {
        taskBinding: _0x51d5d2
      } : {})
    });
    if (_0x31bc30) {
      _0x17ef56.push(_0x31bc30);
    }
  };
  messages.forEach((_0x4b9463, _0x2c9e08) => _0x396ff5(createAgentMessageSessionEvent, _0x4b9463, "message", _0x2c9e08));
  runEvents.forEach((_0x4582f5, _0x5ea4e0) => _0x396ff5(createAgentRunSessionEvent, _0x4582f5, "run", _0x5ea4e0));
  operationLedger.forEach((_0x5e73ec, _0x103f83) => _0x396ff5(createAgentOperationSessionEvent, _0x5e73ec, "operation", _0x103f83));
  taskBindings.forEach((_0x15f15a, _0x2f9619) => _0x396ff5(createAgentTaskSessionEvent, _0x15f15a, "task", _0x2f9619));
  return _0x17ef56;
}
