import { attachAgentContextDigestCursor, normalizeAgentContextDigest, selectAgentContextDigestBatch } from "./agentContextDigest.js";
export function createAgentContextDigestRuntime({
  sessionStore: _0x1fe10e,
  summarize: _0x2ff5e2,
  recentMessageLimit: _0x57e787,
  minBatchMessages: _0x3a5597
} = {}) {
  const map = new Map();
  async function _0x407abc({
    history = [],
    projectMemory = null,
    signal = null,
    onTrace = null
  } = {}) {
    const _0x40e9ed = _0x1fe10e?.getActiveConversation?.() || null;
    const _0x56919f = String(_0x40e9ed?.id || "").trim();
    const agentContextDigest = normalizeAgentContextDigest(_0x1fe10e?.getContextDigest?.() || _0x40e9ed?.contextDigest);
    if (!_0x56919f || typeof _0x2ff5e2 !== "function") {
      return agentContextDigest;
    }
    const agentContextDigestBatch = selectAgentContextDigestBatch({
      history: history,
      contextDigest: agentContextDigest,
      ...(_0x57e787 == null ? {} : {
        recentMessageLimit: _0x57e787
      }),
      ...(_0x3a5597 == null ? {} : {
        minBatchMessages: _0x3a5597
      })
    });
    if (agentContextDigestBatch.messages.length === 0) {
      return agentContextDigest;
    }
    const _0x415b89 = [_0x56919f, agentContextDigestBatch.coveredThrough?.itemId || agentContextDigestBatch.coveredThrough?.ts || agentContextDigestBatch.messages.length].join(":");
    const _0x2ce95b = map.get(_0x56919f);
    if (_0x2ce95b) {
      return _0x2ce95b.promise;
    }
    const _0x358d7f = (async () => {
      onTrace?.({
        type: "agent_context_digest_started",
        conversationId: _0x56919f,
        messageCount: agentContextDigestBatch.messages.length
      });
      try {
        const _0x507fb3 = await _0x2ff5e2({
          existingDigest: agentContextDigestBatch.contextDigest,
          messages: agentContextDigestBatch.messages,
          projectMemory: projectMemory,
          signal: signal,
          onTrace: onTrace
        });
        const _0x7dfb5a = attachAgentContextDigestCursor(_0x507fb3, {
          previousDigest: agentContextDigestBatch.contextDigest,
          coveredThrough: agentContextDigestBatch.coveredThrough,
          messageCount: agentContextDigestBatch.messages.length
        });
        if (!_0x7dfb5a) {
          return agentContextDigest;
        }
        _0x1fe10e?.setContextDigest?.(_0x7dfb5a, {
          conversationId: _0x56919f
        });
        onTrace?.({
          type: "agent_context_digest_completed",
          conversationId: _0x56919f,
          coveredMessageCount: _0x7dfb5a.coveredMessageCount
        });
        return _0x7dfb5a;
      } catch (error_371651) {
        onTrace?.({
          type: "agent_context_digest_failed",
          conversationId: _0x56919f,
          reason: String(error_371651?.message || error_371651 || "context digest failed").slice(0, 240)
        });
        return agentContextDigest;
      } finally {
        const _0x358228 = map.get(_0x56919f);
        if (_0x358228?.key === _0x415b89) {
          map.delete(_0x56919f);
        }
      }
    })();
    map.set(_0x56919f, {
      key: _0x415b89,
      promise: _0x358d7f
    });
    return _0x358d7f;
  }
  return {
    prepare: _0x407abc
  };
}
