import { createAgentButton, createAgentElement } from "./agentPanelElements.js";
const SKILL_ID_PATTERN = /^[a-z0-9][a-z0-9-]{0,63}$/;
function createField({
  className = "",
  multiline = false
} = {}) {
  const agentElement = createAgentElement("label", ("agent-custom-field agent-skill-editor-field " + className).trim());
  const agentElement2 = createAgentElement("span", "agent-custom-label");
  const agentElement3 = createAgentElement(multiline ? "textarea" : "input", multiline ? "agent-custom-textarea" : "agent-custom-input");
  if (!multiline) {
    agentElement3.type = "text";
  }
  agentElement.append(agentElement2, agentElement3);
  return {
    field: agentElement,
    label: agentElement2,
    control: agentElement3
  };
}
export function createAgentSkillEditor({
  text: _0x3ae329
} = {}) {
  const agentElement = createAgentElement("div", "agent-skill-editor");
  agentElement.hidden = true;
  const agentElement2 = createAgentElement("div", "agent-skill-editor-heading");
  const field = createField({
    className: "agent-skill-editor-name"
  });
  const field2 = createField({
    className: "agent-skill-editor-title"
  });
  const field3 = createField({
    multiline: true,
    className: "agent-skill-editor-description"
  });
  const field4 = createField({
    className: "agent-skill-editor-triggers"
  });
  const field5 = createField({
    multiline: true,
    className: "agent-skill-editor-instructions"
  });
  field.control.maxLength = 64;
  field2.control.maxLength = 120;
  field3.control.maxLength = 600;
  field4.control.maxLength = 2000;
  field5.control.maxLength = 24576;
  const agentElement3 = createAgentElement("div", "agent-skill-editor-error");
  agentElement3.setAttribute("role", "alert");
  agentElement3.hidden = true;
  const agentElement4 = createAgentElement("div", "agent-skill-editor-actions");
  const agentButton = createAgentButton("agent-secondary-btn agent-skill-editor-cancel-btn", "");
  const agentButton2 = createAgentButton("agent-primary-btn agent-skill-operation-btn agent-skill-editor-save-btn", "");
  const agentElement5 = createAgentElement("span", "agent-skill-save-label");
  agentButton2.append(agentElement5, createAgentElement("span", "agent-skill-operation-spinner"));
  agentElement4.append(agentButton, agentButton2);
  agentElement.append(agentElement2, field.field, field2.field, field3.field, field4.field, field5.field, agentElement3, agentElement4);
  let _0x3903af = "create";
  function _0x49182e() {
    agentElement2.textContent = _0x3ae329(_0x3903af === "update" ? "skillEditorEditTitle" : "skillEditorCreateTitle");
    field.label.textContent = _0x3ae329("skillNameLabel");
    field.control.placeholder = _0x3ae329("skillNamePlaceholder");
    field2.label.textContent = _0x3ae329("skillTitleLabel");
    field3.label.textContent = _0x3ae329("skillDescriptionLabel");
    field4.label.textContent = _0x3ae329("skillTriggersLabel");
    field4.control.placeholder = _0x3ae329("skillTriggersPlaceholder");
    field5.label.textContent = _0x3ae329("skillInstructionsLabel");
    agentButton.textContent = _0x3ae329("skillEditorCancel");
    agentElement5.textContent = _0x3ae329("skillSave");
  }
  function _0x450363(_0x1d9844 = "") {
    agentElement3.textContent = _0x1d9844;
    agentElement3.hidden = !_0x1d9844;
  }
  function _0x3ab66f(_0x19bf5e = null) {
    _0x3903af = _0x19bf5e ? "update" : "create";
    field.control.value = _0x19bf5e?.id || "";
    field.control.disabled = _0x3903af === "update";
    field.control.setAttribute("aria-disabled", String(_0x3903af === "update"));
    field2.control.value = _0x19bf5e?.title || "";
    field3.control.value = _0x19bf5e?.description || "";
    field4.control.value = Array.isArray(_0x19bf5e?.triggers) ? _0x19bf5e.triggers.join(", ") : "";
    field5.control.value = _0x19bf5e?.instructions || "";
    _0x450363();
    _0x49182e();
    agentElement.hidden = false;
    (_0x3903af === "update" ? field2.control : field.control).focus?.();
  }
  function _0x4598a3() {
    agentElement.hidden = true;
    _0x450363();
  }
  function _0xe74d09() {
    const _0x341610 = String(field.control.value || "").trim().toLowerCase();
    const _0x2c918c = {
      mode: _0x3903af,
      id: _0x341610,
      title: String(field2.control.value || "").trim(),
      description: String(field3.control.value || "").trim(),
      triggers: String(field4.control.value || "").split(/[,，\n]/).map(_0x29c977 => _0x29c977.trim()).filter(Boolean),
      instructions: String(field5.control.value || "").trim()
    };
    if (!SKILL_ID_PATTERN.test(_0x341610)) {
      return {
        ok: false,
        message: _0x3ae329("skillValidationName"),
        focus: field.control
      };
    }
    if (!_0x2c918c.description || !_0x2c918c.instructions) {
      return {
        ok: false,
        message: _0x3ae329("skillValidationRequired"),
        focus: _0x2c918c.description ? field5.control : field3.control
      };
    }
    return {
      ok: true,
      definition: _0x2c918c
    };
  }
  _0x49182e();
  return {
    element: agentElement,
    saveButton: agentButton2,
    cancelButton: agentButton,
    open: _0x3ab66f,
    close: _0x4598a3,
    refreshText: _0x49182e,
    readDefinition: _0xe74d09,
    setError: _0x450363,
    setBusy(_0x5ca5d3) {
      agentButton.disabled = _0x5ca5d3;
      agentButton.setAttribute("aria-disabled", String(_0x5ca5d3));
    }
  };
}
