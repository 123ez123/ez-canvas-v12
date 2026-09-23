import { showContextMenu } from "./interaction/contextMenuPresenter.js";
import { TEXT_CONTEXT_MENU_TARGET_SELECTOR } from "./textInputContextMenu.js";
import { bindAudioVoiceModelSubmenuPosition, createEl } from "./audioVoicePanelPresentation.js";
const AUDIO_VOICE_ACTION_ICONS = Object.freeze({
  "use-converted": "generated",
  "use-source": "source",
  "download-source": "source",
  "download-converted": "generated",
  "add-source-to-canvas": "source",
  "add-converted-to-canvas": "generated",
  remove: "delete"
});
const AUDIO_VOICE_SHORTCUT_ACTIONS = Object.freeze({
  "use-converted": "context-audio-voice-use-generated",
  "use-source": "context-audio-voice-use-source",
  "download-source": "context-audio-voice-download-source",
  "download-converted": "context-audio-voice-download-generated",
  "add-source-to-canvas": "context-audio-voice-add-source-to-canvas",
  "add-converted-to-canvas": "context-audio-voice-add-generated-to-canvas",
  remove: "context-audio-voice-delete"
});
export function buildAudioVoiceSegmentMenuEntries({
  hasConverted = false,
  hasSource = false,
  usingConverted = false,
  text: _0x2b46de
} = {}) {
  return [{
    action: "use-converted",
    label: _0x2b46de("menu.useGenerated"),
    disabled: !hasConverted,
    checked: usingConverted
  }, {
    action: "use-source",
    label: _0x2b46de("menu.useSource"),
    disabled: !hasSource,
    checked: !usingConverted
  }, {
    label: _0x2b46de("menu.download"),
    icon: "download",
    disabled: !hasSource && !hasConverted,
    subItems: [{
      action: "download-source",
      label: _0x2b46de("menu.sourceAudio"),
      disabled: !hasSource
    }, {
      action: "download-converted",
      label: _0x2b46de("menu.convertedAudio"),
      disabled: !hasConverted
    }]
  }, {
    label: _0x2b46de("menu.addToCanvas"),
    icon: "add-to-canvas",
    disabled: !hasSource && !hasConverted,
    subItems: [{
      action: "add-source-to-canvas",
      label: _0x2b46de("menu.sourceAudio"),
      disabled: !hasSource
    }, {
      action: "add-converted-to-canvas",
      label: _0x2b46de("menu.convertedAudio"),
      disabled: !hasConverted
    }]
  }, {
    action: "remove",
    label: _0x2b46de("menu.remove"),
    disabled: false,
    danger: true
  }];
}
function buildAudioVoiceContextMenuEntry(_0x25c372, _0x5211d2) {
  const _0x548334 = Array.isArray(_0x25c372?.subItems) ? _0x25c372.subItems.map(_0x2b5613 => buildAudioVoiceContextMenuEntry(_0x2b5613, _0x5211d2)) : null;
  return {
    label: _0x25c372.label,
    icon: _0x25c372.icon || AUDIO_VOICE_ACTION_ICONS[_0x25c372.action] || "action",
    checked: _0x25c372.checked,
    disabled: _0x25c372.disabled === true,
    danger: _0x25c372.danger,
    ...(_0x548334 ? {
      subItems: _0x548334
    } : {
      shortcutActionId: AUDIO_VOICE_SHORTCUT_ACTIONS[_0x25c372.action],
      action: _0x5211d2(_0x25c372.action, _0x25c372.dataset)
    })
  };
}
export function buildAudioVoiceSegmentContextMenuItems({
  entries = [],
  modelOptions = [],
  selectedModelId = "",
  imitateToneAvailable = false,
  imitateToneEnabled = false,
  text: _0x3be728,
  onAction = null
} = {}) {
  const _0x4e940a = (_0x51d13d, _0x357e58 = {}) => () => onAction?.(_0x51d13d, _0x357e58);
  const _0x35fb90 = [];
  if (imitateToneAvailable) {
    _0x35fb90.push({
      label: _0x3be728("actions.imitateTone"),
      icon: "tone",
      checked: imitateToneEnabled,
      shortcutActionId: "context-audio-voice-toggle-imitate-tone",
      action: _0x4e940a("toggle-imitate-tone")
    });
  }
  _0x35fb90.push({
    label: _0x3be728("actions.segmentModel"),
    icon: "model",
    shortcutActionId: "context-audio-voice-open-model-menu",
    subItems: [{
      label: _0x3be728("actions.useGlobalModel"),
      icon: "model",
      checked: !selectedModelId,
      shortcutActionId: "context-audio-voice-use-global-model",
      action: _0x4e940a("select-segment-model", {
        modelId: ""
      })
    }, ...modelOptions.map(_0x393d1b => ({
      label: _0x393d1b.label || _0x393d1b.id,
      icon: "model",
      checked: _0x393d1b.id === selectedModelId,
      action: _0x4e940a("select-segment-model", {
        modelId: _0x393d1b.id
      })
    }))]
  });
  entries.forEach(_0x4ee85e => {
    if (_0x4ee85e.action === "remove") {
      _0x35fb90.push("sep");
    }
    _0x35fb90.push(buildAudioVoiceContextMenuEntry(_0x4ee85e, _0x4e940a));
  });
  return _0x35fb90;
}
function createAudioVoiceInlineMenuItem(_0x189bed, _0x25ce85, _0x88bf40 = "") {
  const el = createEl("button", ["audio-voice-menu-item", _0x88bf40].filter(Boolean).join(" "), _0x189bed.label);
  el.type = "button";
  if (_0x189bed.action) {
    el.dataset.audioVoiceAction = _0x189bed.action;
  }
  el.dataset.segmentId = _0x25ce85;
  Object.entries(_0x189bed.dataset || {}).forEach(([_0x383295, _0x120e89]) => {
    el.dataset[_0x383295] = String(_0x120e89 ?? "");
  });
  el.disabled = _0x189bed.disabled === true;
  if (el.disabled) {
    el.setAttribute("aria-disabled", "true");
  }
  if (_0x189bed.checked) {
    el.classList.add("is-active");
    el.setAttribute("aria-pressed", "true");
  }
  return el;
}
function appendAudioVoiceInlineSubmenu(element_261d5e, _0x1b19c0, _0x5b4df9, _0x4ff2db) {
  const el = createEl("div", "audio-voice-menu-submenu-wrap");
  const audioVoiceInlineMenuItem = createAudioVoiceInlineMenuItem(_0x1b19c0, _0x5b4df9);
  audioVoiceInlineMenuItem.classList.add("audio-voice-submenu-trigger");
  audioVoiceInlineMenuItem.setAttribute("aria-haspopup", "menu");
  const el2 = createEl("div", "audio-voice-model-submenu");
  el2.setAttribute("role", "menu");
  _0x1b19c0.subItems.forEach(_0x43ec87 => {
    el2.appendChild(createAudioVoiceInlineMenuItem(_0x43ec87, _0x5b4df9, _0x1b19c0.modelMenu ? "audio-voice-model-menu-item" : ""));
  });
  el.append(audioVoiceInlineMenuItem, el2);
  bindAudioVoiceModelSubmenuPosition(el, el2, _0x4ff2db);
  element_261d5e.appendChild(el);
}
export function renderAudioVoiceSegmentInlineMenu({
  segmentId = "",
  entries = [],
  modelOptions = [],
  selectedModelId = "",
  text: _0x3d560c,
  windowObject = globalThis.window
} = {}) {
  const el = createEl("div", "audio-voice-more-menu");
  el.setAttribute("role", "menu");
  const _0x3ddc9e = {
    label: _0x3d560c("actions.segmentModel"),
    modelMenu: true,
    subItems: [{
      action: "select-segment-model",
      label: _0x3d560c("actions.useGlobalModel"),
      checked: !selectedModelId,
      dataset: {
        modelId: ""
      }
    }, ...modelOptions.map(_0x507029 => ({
      action: "select-segment-model",
      label: _0x507029.label || _0x507029.id,
      checked: _0x507029.id === selectedModelId,
      dataset: {
        modelId: _0x507029.id
      }
    }))]
  };
  [_0x3ddc9e, ...entries].forEach(_0x5abccd => {
    if (Array.isArray(_0x5abccd.subItems)) {
      appendAudioVoiceInlineSubmenu(el, _0x5abccd, segmentId, windowObject);
    } else {
      el.appendChild(createAudioVoiceInlineMenuItem(_0x5abccd, segmentId));
    }
  });
  return el;
}
export function createAudioVoiceSegmentContextMenuController({
  panel: _0x766dcf,
  getSegment: _0x1a1b3b,
  buildItems: _0x1767b7,
  onAction: _0x3eaf71,
  closeInlineMenus: _0x38fb2e
} = {}) {
  let _0xb62858 = null;
  const _0x28d0da = () => {
    _0xb62858?.close?.();
    _0xb62858 = null;
  };
  const _0x1efac6 = event => {
    if (event.defaultPrevented || event.target?.closest?.(TEXT_CONTEXT_MENU_TARGET_SELECTOR + ", .audio-voice-more-menu, .audio-voice-model-submenu")) {
      return;
    }
    const _0x4bdba6 = event.target?.closest?.(".audio-voice-segment-card");
    const _0x42cf2f = _0x4bdba6 ? _0x1a1b3b?.(_0x4bdba6.dataset.segmentId || "") : null;
    const _0x492957 = String(_0x42cf2f?.id || "").trim();
    if (!_0x492957) {
      return;
    }
    const _0x529b52 = _0x1767b7(_0x42cf2f, (_0x54f9a4, _0x5b5693 = {}) => {
      _0x3eaf71?.(_0x54f9a4, _0x492957, {
        dataset: _0x5b5693,
        closest: () => null,
        setAttribute: () => {}
      }, event);
    });
    event.preventDefault?.();
    event.stopPropagation?.();
    _0x38fb2e?.();
    _0x28d0da();
    _0xb62858 = showContextMenu(Number(event.clientX) || 0, Number(event.clientY) || 0, _0x529b52, {
      className: "v2-canvas-ctx-menu audio-voice-segment-context-menu",
      ensureItemIcons: true,
      ownerElement: _0x4bdba6,
      ownerRoot: _0x766dcf
    });
  };
  _0x766dcf?.addEventListener?.("contextmenu", _0x1efac6);
  return {
    close: _0x28d0da,
    destroy() {
      _0x28d0da();
      _0x766dcf?.removeEventListener?.("contextmenu", _0x1efac6);
    }
  };
}
