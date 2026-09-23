import { createAgentElement } from "./agentPanelElements.js";
export function renderAgentConversationChoices(element_79a560, _0x2baf7b, _0x14f066, _0x3b4e66, _0x19f37f = null, {
  onAnswer = null,
  onWaitingStart = null,
  onWaitingEnd = null
} = {}) {
  element_79a560.replaceChildren();
  const _0x20d8a1 = Array.isArray(_0x2baf7b?.options) ? _0x2baf7b.options : [];
  element_79a560.hidden = _0x20d8a1.length === 0;
  let _0x479285 = false;
  for (const _0x21ef30 of _0x20d8a1) {
    const agentElement = createAgentElement("button", "agent-option-btn", _0x21ef30.label);
    agentElement.type = "button";
    agentElement.addEventListener("click", async () => {
      if (_0x479285 || agentElement.disabled) {
        return;
      }
      _0x479285 = true;
      const _0x49d908 = String(_0x21ef30.label || _0x21ef30.id || "").trim();
      onAnswer?.(_0x49d908);
      element_79a560.hidden = true;
      _0x19f37f?.(true);
      const _0x237eb6 = onWaitingStart?.();
      try {
        const _0x4be29a = _0x2baf7b?.responseChannel === "assistant.message" ? await _0x14f066.answerAssistantChoice(_0x21ef30.id, {
          questionId: _0x2baf7b.questionId
        }) : await _0x14f066.answerClarification(_0x21ef30.id, {
          displayAnswer: _0x49d908
        });
        _0x3b4e66(_0x4be29a);
      } catch (error_2c3a4e) {
        _0x3b4e66({
          ok: false,
          status: "failed",
          reply: error_2c3a4e?.message || "Agent clarification failed."
        });
      } finally {
        const _0x543db3 = !_0x237eb6 || Boolean(_0x237eb6.parentNode);
        onWaitingEnd?.(_0x237eb6);
        if (_0x543db3) {
          _0x19f37f?.(false);
        }
      }
    });
    element_79a560.appendChild(agentElement);
  }
}
