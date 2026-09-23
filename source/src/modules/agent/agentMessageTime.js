import { createAgentElement } from "./agentPanelElements.js";
export function updateAgentMessageTime(element_4b8bbc, _0x3443e6) {
  const date = new Date(Number(_0x3443e6));
  if (!element_4b8bbc || !(Number(_0x3443e6) > 0) || !Number.isFinite(date.getTime())) {
    return false;
  }
  element_4b8bbc.setAttribute("datetime", date.toISOString());
  element_4b8bbc.textContent = date.getHours() + ":" + String(date.getMinutes()).padStart(2, "0");
  element_4b8bbc.title = date.toLocaleString();
  return true;
}
export function createAgentMessageTime(_0x180eac) {
  const agentElement = createAgentElement("time", "agent-message-time");
  if (updateAgentMessageTime(agentElement, _0x180eac)) {
    return agentElement;
  } else {
    return null;
  }
}
