import { normalizeAgentAssistantContext } from "./agentAssistantConversation.js";
import { AGENT_MESSAGE_CONTENT_LIMIT, compactAgentConversationText } from "./agentConversationText.js";
export const AGENT_REPLY_VERSION_LIMIT = 20;
export const agentMessageKey = _0x4cae4d => String(_0x4cae4d?.itemId || _0x4cae4d?.ts + ":" + _0x4cae4d?.role);
export function normalizeAgentReplyVersions(_0x33a580) {
  if (!Array.isArray(_0x33a580?.versions)) {
    return null;
  }
  const _0x51a5b7 = _0x33a580.versions.slice(0, AGENT_REPLY_VERSION_LIMIT).map(payload => ({
    prompt: compactAgentConversationText(payload?.prompt, AGENT_MESSAGE_CONTENT_LIMIT),
    reply: compactAgentConversationText(payload?.reply, AGENT_MESSAGE_CONTENT_LIMIT),
    status: ["chat", "stopped", "failed"].includes(payload?.status) ? payload.status : "chat",
    assistantContext: normalizeAgentAssistantContext(payload?.assistantContext) || {
      skillIds: []
    }
  })).filter(payload => payload.prompt && payload.reply);
  if (!_0x51a5b7.length) {
    return null;
  }
  const _0x47f364 = Math.min(_0x51a5b7.length - 1, Math.max(0, Math.trunc(Number(_0x33a580.activeIndex)) || 0));
  return {
    activeIndex: _0x47f364,
    versions: _0x51a5b7
  };
}
export function normalizeAgentReplyVersionChange(_0x990337) {
  if (!_0x990337 || !Array.isArray(_0x990337.append)) {
    return null;
  }
  return {
    activeIndex: Math.min(AGENT_REPLY_VERSION_LIMIT - 1, Math.max(0, Math.trunc(Number(_0x990337.activeIndex)) || 0)),
    append: normalizeAgentReplyVersions({
      versions: _0x990337.append
    })?.versions || []
  };
}
export function createAgentReplyVersionChange(_0x18718e, _0xa7ea5f) {
  const agentReplyVersions = normalizeAgentReplyVersions(_0x18718e.replyVersions);
  if (!agentReplyVersions) {
    return null;
  }
  const agentReplyVersions2 = normalizeAgentReplyVersions(_0xa7ea5f?.replyVersions);
  return {
    activeIndex: agentReplyVersions.activeIndex,
    append: agentReplyVersions.versions.slice(agentReplyVersions2?.versions.length || 0)
  };
}
export function applyAgentReplyVersionChange(_0x3218d6, _0x3ceda7) {
  const agentReplyVersions = normalizeAgentReplyVersions(_0x3218d6?.replyVersions);
  return normalizeAgentReplyVersions({
    activeIndex: _0x3ceda7.activeIndex,
    versions: [...(agentReplyVersions?.versions || []), ..._0x3ceda7.append]
  });
}
export function getAgentEditableTurn(_0x4fbc69 = []) {
  const response_18cbc0 = _0x4fbc69.at(-1);
  const _0x1ebdb0 = _0x4fbc69.at(-2);
  if (_0x1ebdb0?.role !== "user" || response_18cbc0?.role !== "assistant" || !response_18cbc0.assistantContext || !["chat", "stopped", "failed"].includes(response_18cbc0.status) || _0x1ebdb0.inputRefs?.length || _0x1ebdb0.messageType && _0x1ebdb0.messageType !== "text" || response_18cbc0.messageType && response_18cbc0.messageType !== "text") {
    return null;
  }
  return {
    user: _0x1ebdb0,
    assistant: response_18cbc0,
    itemId: agentMessageKey(response_18cbc0)
  };
}
export function appendAgentReplyVersion(_0x2f965b, _0x839a7a, response_281a23) {
  const agentReplyVersions = normalizeAgentReplyVersions(_0x2f965b.assistant.replyVersions) || {
    activeIndex: 0,
    versions: [{
      prompt: _0x2f965b.user.content,
      reply: _0x2f965b.assistant.content,
      status: _0x2f965b.assistant.status,
      assistantContext: _0x2f965b.assistant.assistantContext
    }]
  };
  if (agentReplyVersions.versions.length >= AGENT_REPLY_VERSION_LIMIT) {
    throw new Error("回答版本已达上限，请发送新消息继续");
  }
  const _0x242cf8 = [...agentReplyVersions.versions, {
    prompt: _0x839a7a,
    reply: response_281a23.content,
    status: response_281a23.status,
    assistantContext: response_281a23.assistantContext
  }];
  return normalizeAgentReplyVersions({
    activeIndex: _0x242cf8.length - 1,
    versions: _0x242cf8
  });
}
export function selectAgentReplyVersion(_0x1c125b, _0x242e94, _0x14aabe) {
  const agentEditableTurn = getAgentEditableTurn(_0x1c125b);
  const agentReplyVersions = normalizeAgentReplyVersions(agentEditableTurn?.assistant.replyVersions);
  if (!agentEditableTurn || agentEditableTurn.itemId !== _0x242e94 || !Number.isInteger(_0x14aabe) || !agentReplyVersions?.versions[_0x14aabe]) {
    return null;
  }
  const response_4a4ee3 = agentReplyVersions.versions[_0x14aabe];
  return [..._0x1c125b.slice(0, -2), {
    ...agentEditableTurn.user,
    content: response_4a4ee3.prompt
  }, {
    ...agentEditableTurn.assistant,
    content: response_4a4ee3.reply,
    status: response_4a4ee3.status,
    assistantContext: response_4a4ee3.assistantContext,
    replyVersions: {
      ...agentReplyVersions,
      activeIndex: _0x14aabe
    }
  }];
}
