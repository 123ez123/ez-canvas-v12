import { agentIconSvg, createAgentButton, createAgentElement } from "./agentPanelElements.js";
import { createAgentScrollableWheelHandler } from "./agentScrollableWheel.js";
import { createAgentSkillEditor } from "./agentSkillEditor.js";
import { AGENT_DISABLED_SKILLS_STORAGE_KEY, hydrateDisabledAgentSkillIds, readDisabledAgentSkillIds, setAgentSkillEnabledPreference } from "./agentSkillPreferences.js";
export { AGENT_DISABLED_SKILLS_STORAGE_KEY } from "./agentSkillPreferences.js";
function getInstalledSkills(_0x191592) {
  return (_0x191592?.listSkills?.() || []).filter(_0x3220a7 => _0x3220a7.source === "installed").map(_0x47743d => ({
    ..._0x47743d,
    editable: _0x47743d.managedBy === "shuo-canvas"
  }));
}
export function createAgentSkillPanel({
  registry: _0x2468ba,
  refreshSkills: _0x49b6e1,
  installSkill: _0x4ee24a,
  deleteSkill: _0x382fb0,
  saveSkill: _0x1171bc,
  text: _0xd9913c,
  formatText: _0x4b8408,
  onInsert: _0x40a88e,
  onUse: _0x1c9414,
  onCatalogChange: _0x440d75,
  onNotice: _0x1083fe,
  windowObject = globalThis.window
} = {}) {
  hydrateDisabledAgentSkillIds({
    registry: _0x2468ba,
    windowObject: windowObject
  });
  const agentElement = createAgentElement("section", "agent-custom-panel agent-skill-panel");
  agentElement.hidden = true;
  agentElement.setAttribute("aria-hidden", "true");
  const agentElement2 = createAgentElement("div", "agent-custom-panel-header");
  const agentElement3 = createAgentElement("div", "agent-custom-panel-copy");
  const agentElement4 = createAgentElement("div", "agent-custom-panel-title");
  const agentElement5 = createAgentElement("div", "agent-custom-panel-desc");
  agentElement3.append(agentElement4, agentElement5);
  const agentElement6 = createAgentElement("div", "agent-skill-header-actions");
  const agentButton = createAgentButton("agent-icon-btn agent-skill-refresh-btn agent-skill-operation-btn", "", {
    icon: agentIconSvg("refresh")
  });
  const agentButton2 = createAgentButton("agent-custom-close-btn agent-skill-close-btn", "×");
  agentElement2.append(agentElement3, agentElement6);
  const agentElement7 = createAgentElement("div", "agent-skill-root-actions");
  const agentButton3 = createAgentButton("agent-secondary-btn agent-skill-create-btn", _0xd9913c("skillCreate"), {
    icon: agentIconSvg("plus")
  });
  const agentButton4 = createAgentButton("agent-secondary-btn agent-skill-operation-btn agent-skill-import-btn", _0xd9913c("skillImport"), {
    icon: agentIconSvg("upload")
  });
  const _0x719b7d = [[agentButton, "refresh"], [agentButton4, "import"]];
  for (const [element_24e0ed] of _0x719b7d) {
    element_24e0ed.appendChild(createAgentElement("span", "agent-skill-operation-spinner"));
  }
  agentElement7.append(agentButton3, agentButton4);
  agentElement6.append(agentElement7, agentButton, agentButton2);
  const agentElement8 = createAgentElement("div", "agent-skill-list");
  agentElement8.setAttribute("role", "list");
  const agentSkillEditor = createAgentSkillEditor({
    text: _0xd9913c
  });
  _0x719b7d.push([agentSkillEditor.saveButton, "save"]);
  agentElement.append(agentElement2, agentElement8, agentSkillEditor.element);
  let _0x3860a8 = "";
  let _0x56f7cf = 0;
  let _0x1884ff = "";
  let _0x530a65 = "";
  let _0x5bc75c = false;
  const agentScrollableWheelHandler = createAgentScrollableWheelHandler(agentElement8);
  const agentScrollableWheelHandler2 = createAgentScrollableWheelHandler(agentSkillEditor.element);
  function _0x4aba7b(element_455fa3, _0x42764a) {
    element_455fa3.title = _0x42764a;
    element_455fa3.setAttribute("aria-label", _0x42764a);
  }
  function _0xa069af() {
    if (_0x5bc75c) {
      return;
    }
    const _0x368db7 = _0x2468ba?.getState?.() || {};
    const installedSkills = getInstalledSkills(_0x2468ba);
    if (_0x1884ff && !installedSkills.some(_0x1ec7c2 => _0x1ec7c2.id === _0x1884ff)) {
      _0x1884ff = "";
      _0x530a65 = "";
    }
    agentElement8.replaceChildren();
    if (installedSkills.length === 0) {
      agentElement8.appendChild(createAgentElement("div", "agent-custom-empty agent-skill-empty", _0xd9913c("skillEmpty")));
    }
    for (const _0x3e96ef of installedSkills) {
      const agentElement9 = createAgentElement("div", "agent-skill-item");
      agentElement9.dataset.agentSkillId = _0x3e96ef.id;
      agentElement9.setAttribute("role", "listitem");
      agentElement9.classList.toggle("is-disabled", _0x3e96ef.enabled === false);
      const agentElement10 = createAgentElement("div", "agent-skill-item-copy");
      agentElement10.append(createAgentElement("div", "agent-skill-item-title", _0x3e96ef.title || _0x3e96ef.id), createAgentElement("div", "agent-skill-item-id", "$" + _0x3e96ef.id), createAgentElement("div", "agent-skill-item-desc", _0x3e96ef.description || ""));
      const agentElement11 = createAgentElement("div", "agent-skill-item-actions");
      if (_0x1884ff === _0x3e96ef.id) {
        const agentElement12 = createAgentElement("div", "agent-skill-delete-confirm");
        agentElement12.setAttribute("role", "alertdialog");
        agentElement12.setAttribute("aria-label", _0x4b8408("skillDeleteConfirmLabel", {
          name: _0x3e96ef.title || _0x3e96ef.id
        }));
        const agentButton5 = createAgentButton("agent-secondary-btn agent-skill-delete-confirm-btn", _0xd9913c("skillDeleteConfirm"), {
          disabled: Boolean(_0x3860a8)
        });
        agentButton5.dataset.agentSkillDeleteConfirm = _0x3e96ef.id;
        agentButton5.setAttribute("aria-busy", String(_0x3860a8 === "delete" && _0x530a65 === _0x3e96ef.id));
        const agentButton6 = createAgentButton("agent-secondary-btn agent-skill-delete-cancel-btn", _0xd9913c("skillDeleteCancel"), {
          disabled: Boolean(_0x3860a8)
        });
        agentButton6.dataset.agentSkillDeleteCancel = _0x3e96ef.id;
        agentElement12.append(agentButton5, agentButton6);
        agentElement11.appendChild(agentElement12);
      } else {
        const agentButton5 = createAgentButton("agent-icon-btn agent-skill-action-btn agent-skill-insert-btn", "", {
          title: _0xd9913c("skillInsert"),
          icon: agentIconSvg("wand"),
          disabled: _0x3e96ef.enabled === false
        });
        agentButton5.dataset.agentSkillInsert = _0x3e96ef.id;
        const agentButton6 = createAgentButton("agent-skill-toggle-btn", "", {
          title: _0xd9913c(_0x3e96ef.enabled === false ? "skillEnable" : "skillDisable")
        });
        agentButton6.dataset.agentSkillToggle = _0x3e96ef.id;
        agentButton6.setAttribute("role", "switch");
        agentButton6.setAttribute("aria-checked", String(_0x3e96ef.enabled !== false));
        agentButton6.appendChild(createAgentElement("span", "agent-skill-toggle-thumb"));
        agentElement11.append(agentButton6, agentButton5);
        if (_0x3e96ef.editable) {
          const agentButton7 = createAgentButton("agent-icon-btn agent-skill-action-btn agent-skill-edit-btn", "", {
            title: _0xd9913c("skillEdit"),
            icon: agentIconSvg("edit")
          });
          agentButton7.dataset.agentSkillEdit = _0x3e96ef.id;
          agentElement11.appendChild(agentButton7);
        }
        const agentButton7 = createAgentButton("agent-icon-btn agent-skill-action-btn agent-skill-delete-btn", "", {
          title: _0xd9913c("skillDelete"),
          icon: agentIconSvg("close")
        });
        agentButton7.dataset.agentSkillDelete = _0x3e96ef.id;
        agentElement11.appendChild(agentButton7);
      }
      agentElement9.append(agentElement10, agentElement11);
      agentElement8.appendChild(agentElement9);
    }
    if (Number(_0x368db7.diagnostics?.length || 0) > 0) {
      agentElement8.appendChild(createAgentElement("div", "agent-skill-diagnostics", _0x4b8408("skillDiagnostics", {
        count: _0x368db7.diagnostics.length
      })));
    }
    _0x440d75?.();
  }
  function _0x58821d() {
    agentElement4.textContent = _0xd9913c("skillPanelTitle");
    agentElement5.textContent = _0xd9913c("skillPanelDesc");
    _0x4aba7b(agentButton, _0xd9913c("skillRefresh"));
    _0x4aba7b(agentButton2, _0xd9913c("skillClose"));
    agentButton4.querySelector(".agent-btn-label").textContent = _0xd9913c("skillImport");
    agentButton3.querySelector(".agent-btn-label").textContent = _0xd9913c("skillCreate");
    agentSkillEditor.refreshText();
    _0xa069af();
  }
  function _0x5e6aa3(_0x13a760 = "") {
    _0x3860a8 = _0x13a760;
    for (const [element_38e005, _0x50a52a] of _0x719b7d) {
      const _0x1bc67a = _0x13a760 === _0x50a52a;
      element_38e005.disabled = Boolean(_0x13a760);
      element_38e005.setAttribute("aria-disabled", String(Boolean(_0x13a760)));
      element_38e005.setAttribute("aria-busy", String(_0x1bc67a));
      element_38e005.classList.toggle("is-loading", _0x1bc67a);
    }
    agentButton3.disabled = Boolean(_0x13a760);
    agentButton3.setAttribute("aria-disabled", String(Boolean(_0x13a760)));
    agentSkillEditor.setBusy(Boolean(_0x13a760));
  }
  async function _0xd93941(_0xf0801f, _0x13802d, _0x39ff3f, _0x4ba670) {
    if (_0x3860a8 || typeof _0x13802d !== "function") {
      return null;
    }
    const _0x559813 = ++_0x56f7cf;
    _0x5e6aa3(_0xf0801f);
    try {
      const _0x5a17cd = await _0x13802d();
      if (_0x5bc75c || _0x559813 !== _0x56f7cf) {
        return _0x5a17cd;
      }
      await _0x39ff3f?.(_0x5a17cd);
      return _0x5a17cd;
    } catch (error_7a8572) {
      if (!_0x5bc75c && _0x559813 === _0x56f7cf) {
        _0x4ba670?.(error_7a8572);
      }
      return {
        success: false,
        error: error_7a8572
      };
    } finally {
      if (!_0x5bc75c && _0x559813 === _0x56f7cf) {
        _0x5e6aa3("");
        if (_0xf0801f === "delete") {
          _0xa069af();
        }
      }
    }
  }
  function _0x5e47fa() {
    return _0xd93941("refresh", _0x49b6e1, _0x2662a3 => {
      _0xa069af();
      if (_0x2662a3?.available === false) {
        _0x1083fe?.(_0xd9913c("skillRefreshFailed"));
      } else {
        _0x1083fe?.(_0x4b8408("skillRefreshDone", {
          count: _0x2662a3?.loaded || 0
        }));
      }
    }, () => _0x1083fe?.(_0xd9913c("skillRefreshFailed")));
  }
  function _0x3a8ccb() {
    return _0xd93941("import", _0x4ee24a, _0xc901f2 => {
      if (_0xc901f2?.canceled) {
        return;
      }
      if (_0xc901f2?.success === true) {
        _0xa069af();
        const _0x51ed81 = _0xc901f2.scriptsSkipped || Number(_0xc901f2.skippedResources || 0) > 0 ? "skillImportRestricted" : "skillImportDone";
        _0x1083fe?.(_0x4b8408(_0x51ed81, {
          name: _0xc901f2.skillId || "Skill"
        }));
        if (!agentElement.hidden && _0xc901f2.skillId) {
          agentElement8.querySelector("[data-agent-skill-insert=\"" + _0xc901f2.skillId + "\"]")?.focus?.();
        }
        return;
      }
      if (_0xc901f2?.errorCode === "SKILL_REFRESH_AFTER_INSTALL_FAILED") {
        _0x1083fe?.(_0xd9913c("skillImportRefreshFailed"));
      } else if (_0xc901f2?.errorCode === "SKILL_ALREADY_INSTALLED") {
        _0x1083fe?.(_0xd9913c("skillImportDuplicate"));
      } else if (/^(?:SKILL_MD_|SKILL_SOURCE_|INVALID_SKILL|MISSING_SKILL)/.test(_0xc901f2?.errorCode || "")) {
        _0x1083fe?.(_0xd9913c("skillImportInvalid"));
      } else {
        _0x1083fe?.(_0xd9913c("skillImportFailed"));
      }
    }, () => _0x1083fe?.(_0xd9913c("skillImportFailed")));
  }
  function _0x5bb81a(_0x4d9b76) {
    if (_0x3860a8) {
      return;
    }
    _0x1884ff = String(_0x4d9b76 || "");
    _0x530a65 = "";
    _0xa069af();
    if (!agentElement.hidden && _0x1884ff) {
      agentElement8.querySelector("[data-agent-skill-delete-confirm=\"" + _0x1884ff + "\"]")?.focus?.();
    }
  }
  function _0xf67f7c(_0x1370ee) {
    if (_0x3860a8 || _0x1884ff !== _0x1370ee) {
      return;
    }
    _0x1884ff = "";
    _0x530a65 = "";
    _0xa069af();
    if (!agentElement.hidden && _0x1370ee) {
      agentElement8.querySelector("[data-agent-skill-delete=\"" + _0x1370ee + "\"]")?.focus?.();
    }
  }
  function _0x530638(_0x38c40e) {
    if (_0x3860a8 || _0x1884ff !== _0x38c40e) {
      return Promise.resolve(null);
    }
    _0x530a65 = _0x38c40e;
    const _0x5f460b = _0xd93941("delete", () => _0x382fb0?.({
      id: _0x38c40e,
      confirmed: true
    }), _0x414bad => {
      if (_0x414bad?.success === true) {
        _0x1884ff = "";
        _0x530a65 = "";
        _0xa069af();
        _0x1083fe?.(_0x4b8408("skillDeleteDone", {
          name: _0x414bad.skillId || _0x38c40e
        }));
        return;
      }
      _0x530a65 = "";
      if (_0x414bad?.errorCode === "SKILL_REFRESH_AFTER_DELETE_FAILED") {
        _0x1884ff = "";
        _0xa069af();
        _0x1083fe?.(_0xd9913c("skillDeleteRefreshFailed"));
      } else {
        _0x1083fe?.(_0xd9913c("skillDeleteFailed"));
      }
    }, () => {
      _0x530a65 = "";
      _0x1083fe?.(_0xd9913c("skillDeleteFailed"));
    });
    _0xa069af();
    return _0x5f460b;
  }
  function _0x5455f4({
    focusId = ""
  } = {}) {
    agentSkillEditor.close();
    agentElement7.hidden = false;
    agentElement8.hidden = false;
    if (focusId && !agentElement.hidden) {
      agentElement8.querySelector("[data-agent-skill-edit=\"" + focusId + "\"]")?.focus?.();
    }
  }
  function _0x104084(_0x4e5b21 = null) {
    if (_0x3860a8) {
      return;
    }
    agentElement7.hidden = true;
    agentElement8.hidden = true;
    agentSkillEditor.open(_0x4e5b21);
  }
  function _0x17bbd1() {
    if (_0x3860a8) {
      return;
    }
    _0x40a88e?.(_0xd9913c("skillCreatePrompt"));
    _0x3f3b21();
  }
  function _0x49bd2c() {
    const definition = agentSkillEditor.readDefinition();
    if (!definition.ok) {
      agentSkillEditor.setError(definition.message);
      definition.focus?.focus?.();
      return Promise.resolve({
        success: false,
        errorCode: "SKILL_FORM_INVALID"
      });
    }
    agentSkillEditor.setError();
    return _0xd93941("save", () => _0x1171bc?.(definition.definition), _0x326ae2 => {
      if (_0x326ae2?.success === true) {
        _0xa069af();
        _0x5455f4({
          focusId: _0x326ae2.skillId
        });
        _0x1083fe?.(_0x4b8408("skillSaveDone", {
          name: _0x326ae2.skillId || "Skill"
        }));
        return;
      }
      if (_0x326ae2?.errorCode === "SKILL_ALREADY_INSTALLED") {
        agentSkillEditor.setError(_0xd9913c("skillSaveDuplicate"));
      } else if (_0x326ae2?.errorCode === "SKILL_NOT_EDITABLE") {
        agentSkillEditor.setError(_0xd9913c("skillSaveReadOnly"));
      } else if (_0x326ae2?.errorCode === "SKILL_REFRESH_AFTER_SAVE_FAILED") {
        agentSkillEditor.setError(_0xd9913c("skillSaveRefreshFailed"));
      } else {
        agentSkillEditor.setError(_0xd9913c("skillSaveFailed"));
      }
    }, () => agentSkillEditor.setError(_0xd9913c("skillSaveFailed")));
  }
  function _0x157171() {
    _0x58821d();
    _0x5455f4();
    agentElement.hidden = false;
    agentElement.setAttribute("aria-hidden", "false");
    agentElement.classList.add("is-open");
  }
  function _0x3f3b21() {
    _0x5455f4();
    if (!_0x3860a8) {
      _0x1884ff = "";
      _0x530a65 = "";
      _0xa069af();
    }
    agentElement.classList.remove("is-open");
    agentElement.setAttribute("aria-hidden", "true");
    agentElement.hidden = true;
  }
  agentElement8.addEventListener("click", _0x286309 => {
    const _0x9f0e5a = _0x286309.target?.closest?.("[data-agent-skill-delete-confirm]");
    if (_0x9f0e5a) {
      _0x530638(_0x9f0e5a.dataset.agentSkillDeleteConfirm);
      return;
    }
    const _0x4ac364 = _0x286309.target?.closest?.("[data-agent-skill-delete-cancel]");
    if (_0x4ac364) {
      _0xf67f7c(_0x4ac364.dataset.agentSkillDeleteCancel);
      return;
    }
    const _0x341045 = _0x286309.target?.closest?.("[data-agent-skill-delete]");
    if (_0x341045) {
      _0x5bb81a(_0x341045.dataset.agentSkillDelete);
      return;
    }
    if (_0x3860a8) {
      return;
    }
    const _0x1ae0c4 = _0x286309.target?.closest?.("[data-agent-skill-edit]");
    if (_0x1ae0c4) {
      const _0x5ee862 = getInstalledSkills(_0x2468ba).find(_0xd910c5 => _0xd910c5.id === _0x1ae0c4.dataset.agentSkillEdit && _0xd910c5.editable);
      if (_0x5ee862) {
        _0x104084(_0x5ee862);
      }
      return;
    }
    const _0x4d58b7 = _0x286309.target?.closest?.("[data-agent-skill-toggle]");
    if (_0x4d58b7) {
      const agentSkillToggle = _0x4d58b7.dataset.agentSkillToggle;
      const _0x1ef9b0 = getInstalledSkills(_0x2468ba).find(_0xda7968 => _0xda7968.id === agentSkillToggle);
      if (setAgentSkillEnabledPreference({
        registry: _0x2468ba,
        skillId: agentSkillToggle,
        enabled: _0x1ef9b0?.enabled === false,
        windowObject: windowObject
      })) {
        _0xa069af();
      }
      return;
    }
    const _0x2b2851 = _0x286309.target?.closest?.("[data-agent-skill-insert]");
    if (!_0x2b2851 || _0x2b2851.disabled) {
      return;
    }
    if (typeof _0x1c9414 === "function") {
      _0x1c9414(_0x2b2851.dataset.agentSkillInsert);
    } else {
      _0x40a88e?.("$" + _0x2b2851.dataset.agentSkillInsert + " ");
    }
    _0x3f3b21();
  });
  agentElement8.addEventListener("wheel", agentScrollableWheelHandler, {
    passive: false
  });
  agentSkillEditor.element.addEventListener("wheel", agentScrollableWheelHandler2, {
    passive: false,
    capture: true
  });
  agentButton.addEventListener("click", _0x5e47fa);
  agentButton4.addEventListener("click", _0x3a8ccb);
  agentButton3.addEventListener("click", _0x17bbd1);
  agentSkillEditor.cancelButton.addEventListener("click", () => _0x5455f4());
  agentSkillEditor.saveButton.addEventListener("click", _0x49bd2c);
  agentButton2.addEventListener("click", _0x3f3b21);
  _0x58821d();
  return {
    element: agentElement,
    open: _0x157171,
    close: _0x3f3b21,
    render: _0xa069af,
    refresh: _0x5e47fa,
    install: _0x3a8ccb,
    requestDelete: _0x5bb81a,
    confirmDelete: _0x530638,
    save: _0x49bd2c,
    refreshText: _0x58821d,
    destroy() {
      _0x5bc75c = true;
      _0x56f7cf += 1;
      agentElement8.removeEventListener("wheel", agentScrollableWheelHandler);
      agentSkillEditor.element.removeEventListener("wheel", agentScrollableWheelHandler2, true);
      _0x5e6aa3("");
    }
  };
}
export const agentSkillPanelInternals = Object.freeze({
  getInstalledSkills: getInstalledSkills,
  readDisabledSkillIds: readDisabledAgentSkillIds
});
