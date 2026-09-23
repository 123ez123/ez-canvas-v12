import { createAgentSkillAuthoringRuntime } from "./agentSkillAuthoringRuntime.js";
import { AGENT_SKILL_LIFECYCLE_TARGET_KIND } from "./agentSkillLifecycle.js";
import { createAgentSkillLifecycleRuntime } from "./agentSkillLifecycleRuntime.js";
export function createAgentSkillConversationRuntime(_0x3ac813 = {}) {
  const agentSkillAuthoringRuntime = createAgentSkillAuthoringRuntime(_0x3ac813);
  const agentSkillLifecycleRuntime = createAgentSkillLifecycleRuntime(_0x3ac813);
  return {
    getPending() {
      return agentSkillLifecycleRuntime.getPending() || agentSkillAuthoringRuntime.getPending();
    },
    async handle({
      message: _0x184326,
      pending = null,
      runId = "",
      signal = null
    } = {}) {
      if (pending) {
        const _0x3a3754 = pending.targetKind === AGENT_SKILL_LIFECYCLE_TARGET_KIND ? agentSkillLifecycleRuntime : agentSkillAuthoringRuntime;
        return _0x3a3754.answer({
          answer: _0x184326,
          pending: pending,
          runId: runId,
          signal: signal
        });
      }
      if (agentSkillLifecycleRuntime.matches(_0x184326)) {
        return agentSkillLifecycleRuntime.run({
          message: _0x184326,
          runId: runId,
          signal: signal
        });
      }
      if (agentSkillAuthoringRuntime.matches(_0x184326)) {
        return agentSkillAuthoringRuntime.run({
          message: _0x184326,
          runId: runId,
          signal: signal
        });
      }
      return null;
    }
  };
}
