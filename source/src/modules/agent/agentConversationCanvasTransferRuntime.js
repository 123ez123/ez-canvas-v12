import { resolveAgentConversationCanvasTransfer } from "./agentConversationCanvasTransfer.js";
function getSelectedNodeIds(_0x3ff76c = {}) {
  return Array.from(new Set((Array.isArray(_0x3ff76c.selectedNodeIds) ? _0x3ff76c.selectedNodeIds : []).map(_0x329e41 => String(_0x329e41 || "").trim()).filter(Boolean)));
}
export function createAgentConversationCanvasTransferRuntime({
  sessionStore: _0x77362b,
  readCanvasState: _0x50b661,
  executeActions: _0x594bb2,
  handlePlan: _0x1918f6,
  buildExecutionGuard: _0x5783b9,
  isActiveRun: _0x5c3a85,
  createStoppedReply: _0x4427d5,
  commandContext: _0x12ac21,
  text: _0x58ec8e
} = {}) {
  function _0x47ff16(_0x1f192e, _0x399769, {
    ok = true,
    status = "chat",
    extra = {}
  } = {}) {
    _0x77362b.pushHistory?.({
      role: "assistant",
      status: status,
      content: _0x399769,
      ...extra
    });
    _0x77362b.setCurrentRun?.({
      id: _0x1f192e,
      status: status,
      stopped: false
    });
    return {
      ok: ok,
      status: status,
      reply: _0x399769,
      message: _0x399769,
      responseChannel: "canvas.tool",
      ...extra
    };
  }
  async function _0x3edbd4(_0x4d26f7, _0x262bf8, _0x335636) {
    const selectedNodeIds = getSelectedNodeIds(_0x50b661?.() || {});
    if (selectedNodeIds.length !== 1) {
      return _0x47ff16(_0x335636, _0x58ec8e("promptTransferTargetRequired"));
    }
    const _0x2793fd = {
      type: _0x4d26f7.mode === "append" ? "node.appendPrompt" : "node.setPrompt",
      args: {
        nodeId: selectedNodeIds[0],
        text: _0x4d26f7.content
      }
    };
    const response_42b20c = await _0x1918f6({
      status: "ready",
      reply: _0x58ec8e("promptTransferCompleted"),
      actions: [_0x2793fd]
    }, {
      agentContext: {},
      userMessage: _0x262bf8,
      turnId: _0x335636,
      confirmationReply: _0x58ec8e("promptTransferConfirmation"),
      completionReply: _0x58ec8e("promptTransferCompleted")
    });
    if (_0x5c3a85(_0x335636)) {
      _0x77362b.setCurrentRun?.({
        id: _0x335636,
        status: response_42b20c.status,
        stopped: false
      });
    }
    return {
      ...response_42b20c,
      responseChannel: "canvas.tool"
    };
  }
  async function _0xbc61f9(_0x146419, _0x420a69) {
    const agentConversationCanvasTransfer = resolveAgentConversationCanvasTransfer({
      message: _0x146419,
      history: _0x77362b.getHistory?.() || []
    });
    if (!agentConversationCanvasTransfer) {
      return null;
    }
    _0x77362b.recordTrace?.({
      type: "agent_turn_routed",
      channel: "canvas.tool",
      reason: agentConversationCanvasTransfer.target === "selected_prompt" ? "conversation-prompt-transfer" : "conversation-text-transfer"
    });
    if (!agentConversationCanvasTransfer.content) {
      return _0x47ff16(_0x420a69, _0x58ec8e("textSourceMissing"));
    }
    if (agentConversationCanvasTransfer.target === "selected_prompt") {
      return _0x3edbd4(agentConversationCanvasTransfer, _0x146419, _0x420a69);
    }
    const _0x43be89 = {
      type: "node.create",
      args: {
        type: agentConversationCanvasTransfer.nodeType,
        prompt: agentConversationCanvasTransfer.content
      }
    };
    const response_2c3e9a = await _0x594bb2([_0x43be89], {
      commandContext: _0x12ac21,
      ..._0x5783b9(_0x420a69)
    });
    if (!_0x5c3a85(_0x420a69)) {
      return _0x4427d5();
    }
    const _0x168e72 = response_2c3e9a.ok ? _0x58ec8e("textPlacedOnCanvas") : response_2c3e9a.message || _0x58ec8e("actionExecutionFailed");
    return _0x47ff16(_0x420a69, _0x168e72, {
      ok: response_2c3e9a.ok,
      status: response_2c3e9a.ok ? "success" : "failed",
      extra: {
        plan: {
          status: "ready",
          reply: _0x168e72,
          actions: [_0x43be89]
        },
        execution: response_2c3e9a
      }
    });
  }
  return Object.freeze({
    handle: _0xbc61f9
  });
}
