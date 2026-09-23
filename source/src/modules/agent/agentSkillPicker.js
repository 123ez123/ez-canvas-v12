import { agentIconSvg, createAgentButton, createAgentElement } from "./agentPanelElements.js";
import { createAgentScrollableWheelHandler } from "./agentScrollableWheel.js";
function listSelectableSkills(_0x34f162) {
  return (_0x34f162?.listSkills?.() || []).filter(_0x31142e => _0x31142e.source === "installed" && _0x31142e.enabled !== false);
}
function matchesSkillQuery(_0x477afa, _0x2252ce = "") {
  const _0x159ac1 = String(_0x2252ce || "").trim().toLowerCase();
  if (!_0x159ac1) {
    return true;
  }
  return [_0x477afa.id, _0x477afa.title, _0x477afa.description].some(_0x573ed2 => String(_0x573ed2 || "").toLowerCase().includes(_0x159ac1));
}
export function createAgentSkillPicker({
  registry: _0x56f43c,
  text: _0x170950,
  onSelect: _0x29ad64,
  slashTrigger = null
} = {}) {
  const agentElement = createAgentElement("div", "agent-skill-picker");
  const agentElement2 = createAgentElement("div", "agent-floating-menu agent-skill-picker-menu");
  agentElement2.id = "agent-skill-picker-menu";
  agentElement2.setAttribute("id", agentElement2.id);
  agentElement2.setAttribute("role", "listbox");
  agentElement2.agentPopoverTrigger = slashTrigger;
  slashTrigger?.setAttribute?.("aria-haspopup", "listbox");
  slashTrigger?.setAttribute?.("aria-controls", agentElement2.id);
  agentElement.appendChild(agentElement2);
  let _0x5c6b2c = "";
  let _0x4ac4e4 = "";
  function _0x377fcc({
    id = "",
    title = "",
    description = "",
    selected = false
  } = {}) {
    const agentButton = createAgentButton("agent-menu-item agent-skill-picker-item", "", {
      icon: agentIconSvg(id ? "skills" : "check")
    });
    agentButton.dataset.agentSkillPick = id;
    agentButton.setAttribute("role", "option");
    agentButton.setAttribute("aria-selected", String(selected));
    agentButton.classList.toggle("active", selected);
    const agentElement3 = createAgentElement("span", "agent-skill-picker-item-copy");
    agentElement3.appendChild(createAgentElement("span", "agent-skill-picker-item-title", title));
    if (description) {
      agentElement3.appendChild(createAgentElement("span", "agent-skill-picker-item-desc", description));
    }
    agentButton.appendChild(agentElement3);
    return agentButton;
  }
  function _0xd341c1() {
    const _0x4733f4 = listSelectableSkills(_0x56f43c);
    return _0x4733f4.filter(_0x22fc3f => matchesSkillQuery(_0x22fc3f, _0x5c6b2c));
  }
  function _0x42b2f8() {
    const _0x3d1fdd = _0xd341c1();
    agentElement2.replaceChildren();
    for (const _0x367505 of _0x3d1fdd) {
      agentElement2.appendChild(_0x377fcc({
        id: _0x367505.id,
        title: _0x367505.title || _0x367505.id,
        description: _0x367505.description || "$" + _0x367505.id,
        selected: _0x367505.id === _0x4ac4e4
      }));
    }
    if (_0x3d1fdd.length === 0) {
      agentElement2.appendChild(createAgentElement("div", "agent-custom-empty agent-skill-picker-empty", _0x170950("skillPickerEmpty")));
    }
  }
  function _0x48de6d(_0x51af90 = "") {
    _0x5c6b2c = String(_0x51af90 || "").trim();
    _0x4ac4e4 = "";
    _0x42b2f8();
  }
  function _0x158d0b(_0x21baaa = 1) {
    const _0x40044f = Array.from(agentElement2.querySelectorAll("[data-agent-skill-pick]")).filter(_0x1f9573 => _0x1f9573.dataset.agentSkillPick);
    if (_0x40044f.length === 0) {
      return false;
    }
    const index = _0x40044f.findIndex(_0x4b0e49 => _0x4b0e49.dataset.agentSkillPick === _0x4ac4e4);
    const _0x4f9c0e = Number(_0x21baaa) < 0 ? -1 : 1;
    let _0x40bdee;
    if (index < 0) {
      _0x40bdee = _0x4f9c0e > 0 ? 0 : _0x40044f.length - 1;
    } else {
      _0x40bdee = (index + _0x4f9c0e + _0x40044f.length) % _0x40044f.length;
    }
    _0x4ac4e4 = _0x40044f[_0x40bdee].dataset.agentSkillPick;
    _0x40044f.forEach((element_4bf23a, _0x55ec90) => {
      const _0x16f85a = _0x55ec90 === _0x40bdee;
      element_4bf23a.classList.toggle("active", _0x16f85a);
      element_4bf23a.setAttribute("aria-selected", String(_0x16f85a));
    });
    _0x40044f[_0x40bdee].scrollIntoView?.({
      block: "nearest"
    });
    return true;
  }
  function _0xda274b() {
    const _0x4bae66 = Array.from(agentElement2.querySelectorAll("[data-agent-skill-pick]")).filter(_0x48f3b6 => _0x48f3b6.dataset.agentSkillPick);
    const _0x25bb1b = _0x4bae66.find(_0x356f06 => _0x356f06.dataset.agentSkillPick === _0x4ac4e4) || _0x4bae66[0];
    if (!_0x25bb1b) {
      return false;
    }
    const _0x2b68a7 = listSelectableSkills(_0x56f43c).find(_0x439b19 => _0x439b19.id === _0x25bb1b.dataset.agentSkillPick);
    if (!_0x2b68a7) {
      return false;
    }
    _0x29ad64?.(_0x2b68a7);
    return true;
  }
  function _0x227f68(event) {
    const _0x23271f = event.target?.closest?.("[data-agent-skill-pick]");
    if (!_0x23271f || _0x23271f.disabled) {
      return;
    }
    event.preventDefault?.();
    event.stopPropagation?.();
    const _0x117245 = listSelectableSkills(_0x56f43c).find(_0x2967bc => _0x2967bc.id === _0x23271f.dataset.agentSkillPick);
    if (_0x117245) {
      _0x29ad64?.(_0x117245);
    }
  }
  const agentScrollableWheelHandler = createAgentScrollableWheelHandler(agentElement2);
  agentElement2.addEventListener("click", _0x227f68);
  agentElement2.addEventListener("wheel", agentScrollableWheelHandler, {
    passive: false
  });
  _0x42b2f8();
  return {
    element: agentElement,
    menu: agentElement2,
    render: _0x42b2f8,
    refreshText: _0x42b2f8,
    openSlash: _0x48de6d,
    moveActive: _0x158d0b,
    chooseActive: _0xda274b,
    destroy() {
      agentElement2.removeEventListener("click", _0x227f68);
      agentElement2.removeEventListener("wheel", agentScrollableWheelHandler);
    }
  };
}
