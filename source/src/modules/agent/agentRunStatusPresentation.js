import { buildAgentRunSteps } from "./agentRunSteps.js";
import { agentPanelText } from "./agentPanelText.js";
function createEl(_0x2b4cad, _0xfdaaa3 = "", _0x58697e = "") {
  const element = document.createElement(_0x2b4cad);
  if (_0xfdaaa3) {
    element.className = _0xfdaaa3;
  }
  if (_0x58697e) {
    element.textContent = _0x58697e;
  }
  return element;
}
export function createAgentRunStatusPresentation({
  root: element_b9377f
} = {}) {
  function _0x2ea610(_0x210f3c = {}) {
    const agentRunSteps = buildAgentRunSteps({
      runEvents: _0x210f3c.runEvents || [],
      currentRun: _0x210f3c.currentRun || null
    });
    element_b9377f.replaceChildren();
    element_b9377f.hidden = agentRunSteps.length === 0;
    if (agentRunSteps.length === 0) {
      return;
    }
    const el = createEl("div", "agent-run-steps-title", agentPanelText("runStepsTitle"));
    const el2 = createEl("div", "agent-run-steps-list");
    el2.setAttribute("role", "list");
    for (const response_3283ef of agentRunSteps) {
      const el3 = createEl("div", "agent-run-step");
      el3.dataset.status = response_3283ef.status;
      el3.setAttribute("role", "listitem");
      const el4 = createEl("span", "agent-run-step-dot");
      el4.setAttribute("aria-hidden", "true");
      el3.append(el4, createEl("span", "agent-run-step-label", response_3283ef.label));
      el2.appendChild(el3);
    }
    element_b9377f.append(el, el2);
  }
  return Object.freeze({
    render: _0x2ea610,
    destroy() {}
  });
}
