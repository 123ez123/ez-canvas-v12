import { isAgentConversationContinuation, isAgentCustomChoiceAnswer } from "./agentConversationIntent.js";
function normalizeChoice(_0x185fdd) {
  if (!_0x185fdd || typeof _0x185fdd !== "object") {
    return null;
  }
  const _0x2caced = String(_0x185fdd.question || "").trim().slice(0, 600);
  const set = new Set();
  const _0x1b10da = (Array.isArray(_0x185fdd.options) ? _0x185fdd.options : []).flatMap(_0x5906ce => {
    const _0x5bd036 = String(_0x5906ce?.id || "").trim().slice(0, 80);
    const _0x30efcf = String(_0x5906ce?.label || "").trim().slice(0, 240);
    if (!_0x5bd036 || !_0x30efcf || set.has(_0x5bd036)) {
      return [];
    }
    set.add(_0x5bd036);
    return [{
      id: _0x5bd036,
      label: _0x30efcf
    }];
  }).slice(0, 3);
  if (_0x2caced && _0x1b10da.length >= 2) {
    return {
      question: _0x2caced,
      options: _0x1b10da
    };
  } else {
    return null;
  }
}
export function normalizeAgentAssistantContext(_0x1bd0fc) {
  if (!_0x1bd0fc || typeof _0x1bd0fc !== "object") {
    return null;
  }
  const _0x3a4156 = [...new Set((Array.isArray(_0x1bd0fc.skillIds) ? _0x1bd0fc.skillIds : []).filter(_0x400cb9 => typeof _0x400cb9 === "string" && /^[a-z0-9][a-z0-9-]{0,63}$/.test(_0x400cb9)))].slice(0, 2);
  const choice = normalizeChoice(_0x1bd0fc.choice);
  return {
    skillIds: _0x3a4156,
    ...(choice ? {
      choice: choice
    } : {})
  };
}
export function normalizeAgentAssistantReply(_0xbbaf91) {
  let _0x308aad = String(typeof _0xbbaf91 === "string" ? _0xbbaf91 : _0xbbaf91?.reply || _0xbbaf91?.message || "").trim();
  let choice = normalizeChoice(_0xbbaf91?.choice || _0xbbaf91);
  const _0x2bda6e = /(?:^|\n)```agent-choice\s*\n([\s\S]*?)\n```\s*$/u.exec(_0x308aad);
  if (_0x2bda6e) {
    try {
      choice = normalizeChoice(JSON.parse(_0x2bda6e[1]));
    } catch {
      choice = null;
    }
    _0x308aad = _0x308aad.slice(0, _0x2bda6e.index).trim();
  }
  if (choice && !_0x308aad.includes(choice.question)) {
    _0x308aad = [_0x308aad, choice.question].filter(Boolean).join("\n\n");
  }
  return {
    status: "chat",
    reply: _0x308aad,
    ...(choice || {})
  };
}
function latestConversationMessage(_0x4ce711 = []) {
  return _0x4ce711.findLast(_0x5e9577 => !_0x5e9577.messageType || _0x5e9577.messageType === "text") || null;
}
export function getAgentPendingAssistantChoice(_0x384ec7 = []) {
  const response_21efd5 = latestConversationMessage(_0x384ec7);
  if (response_21efd5?.role !== "assistant" || response_21efd5.status !== "chat") {
    return null;
  }
  const choice = normalizeAgentAssistantContext(response_21efd5.assistantContext)?.choice;
  if (!choice) {
    return null;
  }
  return {
    ...choice,
    questionId: (response_21efd5.itemId || response_21efd5.turnId || response_21efd5.ts + ":" + _0x384ec7.length) + ":" + (response_21efd5.replyVersions?.activeIndex || 0),
    responseChannel: "assistant.message"
  };
}
export function getAgentContinuationSkillIds(_0x413378, _0x53383a = []) {
  const agentPendingAssistantChoice = getAgentPendingAssistantChoice(_0x53383a);
  if (!isAgentConversationContinuation(_0x413378) && (!agentPendingAssistantChoice || !isAgentCustomChoiceAnswer(_0x413378))) {
    return [];
  }
  const response_5c4026 = latestConversationMessage(_0x53383a);
  if (response_5c4026?.role === "assistant" && ["chat", "stopped", "failed"].includes(response_5c4026.status)) {
    return normalizeAgentAssistantContext(response_5c4026.assistantContext)?.skillIds || [];
  } else {
    return [];
  }
}
