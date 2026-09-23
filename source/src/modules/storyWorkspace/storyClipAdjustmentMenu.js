import { STORY_PROMPT_LANGUAGES, normalizeStoryPromptLanguage } from "../../domain/storyGeneration/promptLanguage.js";
import { getStoryPromptModeLabel, normalizeStoryPromptMode } from "./storyPromptModes.js";
export function canGenerateStoryClipAdjustment(_0x52784a, _0x1819c6, _0x10029c) {
  if (String(_0x52784a.clipAdjustmentInstruction || "").trim() || normalizeStoryPromptLanguage(_0x52784a.clipAdjustmentLanguage)) {
    return true;
  }
  if (!_0x52784a.clipAdjustmentPromptMode) {
    return false;
  }
  const _0x3f6d54 = _0x52784a.clipSelectionMode ? (_0x1819c6?.clips || []).filter(_0x5b644d => _0x52784a.selectedClipGenerationIds?.includes(_0x5b644d.id)) : [_0x10029c];
  return _0x3f6d54.some(_0x340e78 => normalizeStoryPromptMode(_0x340e78?.promptMode || _0x1819c6?.promptMode || _0x52784a.data?.project?.planning?.promptMode, {
    allowDeveloperModes: true
  }) !== _0x52784a.clipAdjustmentPromptMode);
}
export function syncStoryClipAdjustmentMenu({
  state: _0x61d3c0,
  root: _0x16c6e6,
  episode: _0x549f8d,
  clip: _0x4c53d3,
  kind = "mode",
  focus = "",
  updateSelection = false
}) {
  const element_3e3090 = _0x16c6e6?.querySelector("[data-story-clip-adjustment-bar]");
  const element_3856ef = element_3e3090?.querySelector("[data-story-adjustment-kind=\"" + kind + "\"]");
  const element_5b0529 = element_3856ef?.querySelector("[data-story-action=\"toggle-clip-adjustment-mode\"]");
  const element_140911 = element_3856ef?.querySelector("[role=\"listbox\"]");
  if (!element_3e3090 || !element_5b0529 || !element_140911) {
    return false;
  }
  const _0x45f41f = kind === "language";
  const _0x41497a = _0x45f41f ? _0x61d3c0.clipAdjustmentLanguageOpen : _0x61d3c0.clipAdjustmentPromptModeOpen;
  element_5b0529.setAttribute("aria-expanded", String(Boolean(_0x41497a)));
  element_140911.hidden = !_0x41497a;
  if (updateSelection) {
    const _0x453410 = _0x45f41f ? normalizeStoryPromptLanguage(_0x61d3c0.clipAdjustmentLanguage) : normalizeStoryPromptMode(_0x61d3c0.clipAdjustmentPromptMode || _0x4c53d3?.promptMode || _0x549f8d?.promptMode || _0x61d3c0.data?.project?.planning?.promptMode, {
      allowDeveloperModes: true
    });
    const _0x4ac68e = element_3856ef.querySelector("[data-story-clip-adjustment-mode-label]");
    if (_0x4ac68e) {
      _0x4ac68e.textContent = _0x45f41f ? STORY_PROMPT_LANGUAGES.find(_0x1db8c7 => _0x1db8c7.value === _0x453410)?.label || "语言转换" : getStoryPromptModeLabel(_0x453410);
    }
    element_140911.querySelectorAll("[data-story-clip-adjustment-mode-option]").forEach(element_2afe15 => {
      const _0x434e34 = element_2afe15.dataset.storyClipAdjustmentModeOption === _0x453410;
      element_2afe15.classList.toggle("is-selected", _0x434e34);
      element_2afe15.setAttribute("aria-selected", String(_0x434e34));
    });
  }
  const _0x3a2ee5 = element_3e3090.querySelector("[data-story-action=\"generate-clip-adjustment\"]");
  if (_0x3a2ee5) {
    _0x3a2ee5.disabled = !canGenerateStoryClipAdjustment(_0x61d3c0, _0x549f8d, _0x4c53d3);
  }
  if (focus === "trigger") {
    element_5b0529.focus({
      preventScroll: true
    });
  }
  if (focus === "selected") {
    (element_140911.querySelector("[aria-selected=\"true\"]") || element_140911.querySelector("button"))?.focus({
      preventScroll: true
    });
  }
  if (focus === "instruction") {
    element_3e3090.querySelector("[data-story-clip-adjustment-instruction]")?.focus({
      preventScroll: true
    });
  }
  return true;
}