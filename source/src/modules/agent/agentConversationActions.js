import { getAgentEditableTurn, AGENT_REPLY_VERSION_LIMIT } from "./agentReplyVersions.js";
import { agentConversationActionText } from "./agentConversationActionText.js";
import { agentIconSvg } from "./agentPanelElements.js";
export function createAgentConversationActions({
  messagesEl: element_50b3bf,
  runtime: _0x405285,
  getBusy: _0x24ad09,
  setBusy: _0x35ed28,
  getPresentation: _0x21c6de,
  onResult: _0xc35622,
  setNotice: _0x3e9af4,
  replyActions = []
}) {
  let _0x286c3a = null;
  let _0x3a8da2 = "";
  const _0x44d302 = (_0x42025c, _0x569062, _0x1fade8) => {
    const element = document.createElement("button");
    element.type = "button";
    element.className = ("agent-message-action " + (_0x1fade8 || "")).trim();
    element.textContent = _0x42025c;
    element.addEventListener("click", event_115310 => {
      event_115310.stopPropagation();
      if (!_0x24ad09()) {
        _0x569062();
      }
    });
    return element;
  };
  function _0x1dc792() {
    _0x286c3a?.remove();
    _0x286c3a = null;
  }
  async function _0x3c99ba(_0x499e00, _0x39a379) {
    if (_0x24ad09()) {
      return;
    }
    _0x1dc792();
    _0x3e9af4("");
    _0x35ed28(true, {
      stoppable: true
    });
    const _0x3cac7e = _0x21c6de().appendWaiting();
    try {
      const _0x5d3f86 = await _0x405285.reviseAssistantTurn({
        itemId: _0x499e00,
        ...(_0x39a379 === undefined ? {} : {
          message: _0x39a379
        })
      });
      _0xc35622(_0x5d3f86);
      if (_0x5d3f86?.ok === false && !_0x5d3f86.stale) {
        _0x3e9af4(_0x5d3f86.reply);
      }
    } catch (error_1bde25) {
      _0x3e9af4(error_1bde25.message);
    } finally {
      const _0x3b6e88 = Boolean(_0x3cac7e.parentNode);
      _0x21c6de().removeWaiting(_0x3cac7e);
      if (_0x3b6e88) {
        _0x35ed28(false);
      }
    }
  }
  function _0xe36320(_0xfdf66d, _0x5d118f) {
    _0x1dc792();
    _0x286c3a = document.createElement("div");
    _0x286c3a.className = "agent-message-editor";
    const element = document.createElement("textarea");
    element.className = "agent-message-edit-input";
    element.setAttribute("aria-label", agentConversationActionText("edit"));
    element.rows = 4;
    element.value = _0xfdf66d.user.content;
    const _0x40c888 = _0x44d302(agentConversationActionText("save"), () => {
      if (element.value.trim()) {
        _0x3c99ba(_0xfdf66d.itemId, element.value.trim());
      }
    }, "agent-message-edit-save");
    element.addEventListener("input", () => {
      _0x40c888.disabled = !element.value.trim();
    });
    element.addEventListener("keydown", event_2cf9d2 => {
      event_2cf9d2.stopPropagation();
      if (event_2cf9d2.key === "Escape") {
        _0x1dc792();
      }
      if ((event_2cf9d2.ctrlKey || event_2cf9d2.metaKey) && event_2cf9d2.key === "Enter" && !event_2cf9d2.isComposing) {
        _0x40c888.click();
      }
    });
    _0x286c3a.append(element, _0x44d302(agentConversationActionText("cancel"), _0x1dc792), _0x40c888);
    _0x5d118f.append(_0x286c3a);
    element.focus();
  }
  function _0x151e9f() {
    if (typeof _0x405285.reviseAssistantTurn !== "function") {
      return;
    }
    const agentEditableTurn = getAgentEditableTurn(_0x405285.sessionStore.getHistory());
    const _0x5c9217 = [...element_50b3bf.querySelectorAll(".agent-message:not(.agent-message--typing)")];
    const replyVersions = agentEditableTurn?.assistant.replyVersions;
    const _0x3de3a5 = agentEditableTurn ? agentEditableTurn.itemId + ":" + (replyVersions?.activeIndex || 0) + ":" + (replyVersions?.versions.length || 1) + ":" + agentConversationActionText("retry") : "";
    const _0x4f6b7f = element_50b3bf.querySelector(".agent-message-actions");
    if (_0x3de3a5 === _0x3a8da2 && _0x4f6b7f && (!agentEditableTurn || _0x5c9217.length === _0x405285.sessionStore.getHistory().length)) {
      _0x1e7fe0();
      return;
    }
    if (_0x24ad09() && _0x4f6b7f) {
      _0x1e7fe0();
      return;
    }
    _0x1dc792();
    element_50b3bf.querySelectorAll(".agent-message-actions").forEach(_0x4892bb => _0x4892bb.remove());
    _0x3a8da2 = _0x3de3a5;
    if (!agentEditableTurn || _0x5c9217.length !== _0x405285.sessionStore.getHistory().length) {
      return;
    }
    const element_39332c = _0x5c9217.at(-2);
    const _0x155c4d = _0x5c9217.at(-1);
    const element = document.createElement("div");
    element.className = "agent-message-actions";
    const element_878883 = _0x44d302(agentConversationActionText("edit"), () => _0xe36320(agentEditableTurn, element_39332c), "agent-message-edit");
    element_878883.title = agentConversationActionText("edit");
    element_878883.setAttribute("aria-label", agentConversationActionText("edit"));
    element_878883.innerHTML = agentIconSvg("edit");
    element.append(element_878883);
    const element2 = document.createElement("div");
    element2.className = "agent-message-actions";
    element2.append(_0x44d302(agentConversationActionText("retry"), () => void _0x3c99ba(agentEditableTurn.itemId), "agent-message-regenerate"));
    if (agentEditableTurn.assistant.status === "chat") {
      replyActions.forEach(_0xe9f45a => {
        element2.append(_0x44d302(_0xe9f45a.label, () => {
          try {
            _0xe9f45a.apply(agentEditableTurn.assistant.content);
          } catch (error_2b9f2e) {
            _0x3e9af4(error_2b9f2e.message);
          }
        }, _0xe9f45a.className));
      });
    }
    if (replyVersions?.versions.length > 1) {
      const element_1353ee = _0x44d302("‹", () => _0xc35622(_0x405285.selectAssistantVersion({
        itemId: agentEditableTurn.itemId,
        index: replyVersions.activeIndex - 1
      })), "agent-message-version-prev");
      const element_f78665 = _0x44d302("›", () => _0xc35622(_0x405285.selectAssistantVersion({
        itemId: agentEditableTurn.itemId,
        index: replyVersions.activeIndex + 1
      })), "agent-message-version-next");
      element_1353ee.setAttribute("aria-label", agentConversationActionText("previous"));
      element_f78665.setAttribute("aria-label", agentConversationActionText("next"));
      const element3 = document.createElement("span");
      element3.className = "agent-message-version-count";
      element3.setAttribute("aria-label", agentConversationActionText("version"));
      element3.textContent = replyVersions.activeIndex + 1 + " / " + replyVersions.versions.length;
      element2.append(element_1353ee, element3, element_f78665);
    }
    (element_39332c.querySelector(".agent-message-footer") || element_39332c).append(element);
    _0x155c4d.append(element2);
    _0x1e7fe0();
  }
  function _0x1e7fe0() {
    const replyVersions = getAgentEditableTurn(_0x405285.sessionStore.getHistory())?.assistant.replyVersions;
    element_50b3bf.querySelectorAll(".agent-message-action").forEach(element_43695c => {
      element_43695c.disabled = _0x24ad09() || element_43695c.classList.contains("agent-message-version-prev") && !replyVersions?.activeIndex || element_43695c.classList.contains("agent-message-version-next") && replyVersions?.activeIndex === replyVersions?.versions.length - 1 || (element_43695c.classList.contains("agent-message-regenerate") || element_43695c.classList.contains("agent-message-edit")) && replyVersions?.versions.length >= AGENT_REPLY_VERSION_LIMIT;
    });
  }
  return {
    render: _0x151e9f,
    setBusy() {
      if (_0x24ad09()) {
        _0x1dc792();
      }
      _0x151e9f();
    },
    destroy: _0x1dc792
  };
}
