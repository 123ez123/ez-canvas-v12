import { RH_AUDIO_ADVANCED_VOICE_CLONE_MODEL_ID, RH_AUDIO_ADVANCED_VOICE_CLONE_RUNNINGHUB_MODEL_ID, getModelManifest } from "../manifests/index.js";
import { RH_AUDIO_ADVANCED_VOICE_CLONE_HELP_TOOLTIP } from "../manifests/audio/runninghub/runningHubAudioAdvancedVoiceCloneManifest.js";
import { t } from "../i18n/index.js";
import { translateManifestText } from "../i18n/manifestText.js";
import { createPromptPresetTriggerController } from "./promptPresetTrigger.js";
export const ADVANCED_VOICE_CLONE_HELP_TOOLTIP = RH_AUDIO_ADVANCED_VOICE_CLONE_HELP_TOOLTIP;
const HELP_HIGHLIGHT_PATTERN = /\[\[red:([^\]]+)\]\]/g;
const GENERATION_NODE_HELP_ICON_HTML = "<span class=\"generation-node-help-tip-icon\" aria-hidden=\"true\"></span>";
const ADVANCED_VOICE_CLONE_ALIASES = [RH_AUDIO_ADVANCED_VOICE_CLONE_MODEL_ID, RH_AUDIO_ADVANCED_VOICE_CLONE_RUNNINGHUB_MODEL_ID, ...(getModelManifest(RH_AUDIO_ADVANCED_VOICE_CLONE_MODEL_ID)?.subscriptionAliases || []), "进阶声音克隆"];
const GENERATION_NODE_HELP_TOOLTIP_MAP = Object.fromEntries(ADVANCED_VOICE_CLONE_ALIASES.map(_0x20455e => ["audio:" + String(_0x20455e || "").trim(), ADVANCED_VOICE_CLONE_HELP_TOOLTIP]).filter(([_0x19f979]) => _0x19f979 !== "audio:"));
function helpTipText(_0x2fff9e, _0x3a77b9 = {}) {
  return t("generationNodeHelpTip." + _0x2fff9e, _0x3a77b9);
}
function getHelpConditionFieldValue(_0x27546b = {}, _0x2aec8d = "") {
  const _0x1ebcc3 = String(_0x2aec8d || "").trim();
  if (!_0x1ebcc3) {
    return undefined;
  }
  const _0x4f92be = _0x27546b?.generationParams && typeof _0x27546b.generationParams === "object" ? _0x27546b.generationParams : {};
  if (Object.prototype.hasOwnProperty.call(_0x4f92be, _0x1ebcc3)) {
    return _0x4f92be[_0x1ebcc3];
  }
  if (Object.prototype.hasOwnProperty.call(_0x27546b || {}, _0x1ebcc3)) {
    return _0x27546b[_0x1ebcc3];
  }
  const _0x46a3ab = _0x1ebcc3.split(".").filter(Boolean);
  if (_0x46a3ab.length <= 1) {
    return undefined;
  }
  let _0x638fdf = _0x27546b;
  for (const _0x351ad0 of _0x46a3ab) {
    if (!_0x638fdf || typeof _0x638fdf !== "object") {
      return undefined;
    }
    _0x638fdf = _0x638fdf[_0x351ad0];
  }
  return _0x638fdf;
}
function helpConditionMatches(_0xaca6eb, _0x48ecb9 = {}) {
  if (!_0xaca6eb || typeof _0xaca6eb !== "object") {
    return false;
  }
  if (Array.isArray(_0xaca6eb.any)) {
    return _0xaca6eb.any.some(_0xf20318 => helpConditionMatches(_0xf20318, _0x48ecb9));
  }
  if (Array.isArray(_0xaca6eb.all)) {
    return _0xaca6eb.all.every(_0x5aaca3 => helpConditionMatches(_0x5aaca3, _0x48ecb9));
  }
  const _0x36e571 = String(_0xaca6eb.field || "").trim();
  if (!_0x36e571) {
    return false;
  }
  const helpConditionFieldValue = getHelpConditionFieldValue(_0x48ecb9, _0x36e571);
  const _0x31aa94 = Array.isArray(_0xaca6eb.values) ? _0xaca6eb.values : Object.prototype.hasOwnProperty.call(_0xaca6eb, "value") ? [_0xaca6eb.value] : [];
  if (_0x31aa94.length === 0) {
    return Boolean(helpConditionFieldValue);
  }
  return _0x31aa94.some(_0xf22c38 => helpConditionFieldValue === _0xf22c38 || String(helpConditionFieldValue ?? "") === String(_0xf22c38 ?? ""));
}
function resolveManifestHelpText(_0x35e3c9, _0x351417 = {}) {
  const help = _0x35e3c9?.help;
  if (!help || typeof help !== "object") {
    return "";
  }
  const _0x5d42b3 = Array.isArray(help.variants) ? help.variants : [];
  for (const _0x117117 of _0x5d42b3) {
    if (_0x117117 && typeof _0x117117 === "object" && helpConditionMatches(_0x117117.when, _0x351417)) {
      const _0x3bb02b = String(_0x117117.tooltip || _0x117117.text || "").trim();
      if (_0x3bb02b) {
        return translateManifestText(_0x3bb02b);
      }
    }
  }
  const _0x31031a = String(help.tooltip || help.text || "").trim();
  if (_0x31031a) {
    return translateManifestText(_0x31031a);
  } else {
    return "";
  }
}
export function getGenerationNodeHelpTooltip({
  kind = "",
  key = "",
  model = "",
  label = "",
  nodeData = {}
} = {}) {
  const _0x2ecea8 = String(kind || "").trim();
  const _0x4028f7 = [key, model, label].map(_0x33edeb => String(_0x33edeb || "").trim()).filter(Boolean);
  for (const _0x6f73ac of _0x4028f7) {
    const modelManifest = getModelManifest(_0x6f73ac);
    const manifestHelpText = resolveManifestHelpText(modelManifest, nodeData);
    if (manifestHelpText) {
      return manifestHelpText;
    }
    const _0x3d8149 = _0x2ecea8 ? _0x2ecea8 + ":" + _0x6f73ac : "";
    const _0x8e4fc = _0x3d8149 && GENERATION_NODE_HELP_TOOLTIP_MAP[_0x3d8149] || GENERATION_NODE_HELP_TOOLTIP_MAP[_0x6f73ac] || "";
    if (_0x8e4fc) {
      return translateManifestText(_0x8e4fc);
    }
  }
  return "";
}
export function stripGenerationNodeHelpMarkup(_0x336391 = "") {
  HELP_HIGHLIGHT_PATTERN.lastIndex = 0;
  return String(_0x336391 || "").replace(HELP_HIGHLIGHT_PATTERN, "$1");
}
export function createGenerationNodeHelpTipController({
  panel: element_47c1f7,
  getHelpText: _0xa51d4a,
  ariaLabel = helpTipText("ariaLabel")
} = {}) {
  let element_24602a = null;
  let element_1d46b3 = null;
  let _0x310f88 = null;
  const _0x567f05 = () => typeof _0xa51d4a === "function" ? String(_0xa51d4a() || "") : "";
  const _0x2322d1 = (element_74a59b, _0x448527) => {
    const _0x358229 = String(_0x448527 || "");
    HELP_HIGHLIGHT_PATTERN.lastIndex = 0;
    let _0x33dc8d = 0;
    let _0xb77618 = HELP_HIGHLIGHT_PATTERN.exec(_0x358229);
    while (_0xb77618) {
      if (_0xb77618.index > _0x33dc8d) {
        element_74a59b.appendChild(document.createTextNode(_0x358229.slice(_0x33dc8d, _0xb77618.index)));
      }
      const element = document.createElement("span");
      element.className = "generation-node-help-emphasis";
      element.textContent = _0xb77618[1];
      element_74a59b.appendChild(element);
      _0x33dc8d = _0xb77618.index + _0xb77618[0].length;
      _0xb77618 = HELP_HIGHLIGHT_PATTERN.exec(_0x358229);
    }
    if (_0x33dc8d < _0x358229.length) {
      element_74a59b.appendChild(document.createTextNode(_0x358229.slice(_0x33dc8d)));
    }
  };
  const _0x39156d = (element_24855c, _0x5022b1, _0x36eb72 = "") => {
    const element = document.createElement("div");
    if (_0x36eb72) {
      element.className = _0x36eb72;
    }
    _0x2322d1(element, _0x5022b1);
    element_24855c.appendChild(element);
    return element;
  };
  const _0x65346 = (element_455337, _0x5229b1, _0x3e47ad) => {
    const element = document.createElement("div");
    element.className = "generation-node-help-example-line";
    const element2 = document.createElement("span");
    element2.className = "generation-node-help-ref-pill";
    element2.textContent = _0x5229b1;
    element.appendChild(element2);
    element.appendChild(document.createTextNode(" " + _0x3e47ad));
    element_455337.appendChild(element);
  };
  const _0x492406 = (_0x239e89, _0x16cdce) => {
    String(_0x16cdce || "").split("\n").forEach((_0x4c2ab5, _0x126011) => {
      _0x39156d(_0x239e89, _0x4c2ab5, _0x126011 === 0 && /用法$/.test(String(_0x4c2ab5 || "").trim()) ? "generation-node-help-title" : "");
    });
  };
  const _0x49bc85 = (_0x2b41a9 = "") => String(_0x2b41a9 || "").trim().replace(/^\|/, "").replace(/\|$/, "").split("|").map(_0x5cd5e1 => _0x5cd5e1.trim().replace(/^`|`$/g, ""));
  const _0x185856 = (_0x2082f4 = "") => /^\s*\|?\s*:?-{3,}:?\s*(\|\s*:?-{3,}:?\s*)+\|?\s*$/.test(String(_0x2082f4 || ""));
  const _0xe2a7bf = (element_56b9fd, _0x3cb0eb) => {
    const _0x5b670c = String(_0x3cb0eb || "").split("\n");
    const index = _0x5b670c.findIndex((_0x15bb57, _0x1ed14d) => {
      if (_0x1ed14d === 0 || !_0x185856(_0x15bb57)) {
        return false;
      }
      return String(_0x5b670c[_0x1ed14d - 1] || "").includes("|");
    });
    if (index < 1) {
      return false;
    }
    _0x5b670c.slice(0, index - 1).forEach((_0x144f85, _0xf56feb) => {
      const _0x33c403 = String(_0x144f85 || "").trim();
      if (!_0x33c403) {
        return;
      }
      _0x39156d(element_56b9fd, _0x33c403, _0xf56feb === 0 && /用法说明$/.test(_0x33c403) ? "generation-node-help-title" : "");
    });
    const element = document.createElement("table");
    element.className = "generation-node-help-table";
    const element2 = document.createElement("thead");
    const element3 = document.createElement("tr");
    _0x49bc85(_0x5b670c[index - 1]).forEach(_0x6c1b06 => {
      const element4 = document.createElement("th");
      _0x2322d1(element4, _0x6c1b06);
      element3.appendChild(element4);
    });
    element2.appendChild(element3);
    element.appendChild(element2);
    const element4 = document.createElement("tbody");
    _0x5b670c.slice(index + 1).forEach(_0x1aff98 => {
      if (!String(_0x1aff98 || "").includes("|")) {
        return;
      }
      const element5 = document.createElement("tr");
      _0x49bc85(_0x1aff98).forEach(_0x2227e1 => {
        const element6 = document.createElement("td");
        _0x2322d1(element6, _0x2227e1);
        element5.appendChild(element6);
      });
      element4.appendChild(element5);
    });
    element.appendChild(element4);
    element_56b9fd.appendChild(element);
    return true;
  };
  const _0x8f304c = (element_26b4d4, _0x35e7fc) => {
    element_26b4d4.textContent = "";
    element_26b4d4.classList.remove("has-table");
    if (_0xe2a7bf(element_26b4d4, _0x35e7fc)) {
      element_26b4d4.classList.add("has-table");
      return;
    }
    if (_0x35e7fc !== ADVANCED_VOICE_CLONE_HELP_TOOLTIP) {
      _0x492406(element_26b4d4, _0x35e7fc);
      return;
    }
    _0x39156d(element_26b4d4, helpTipText("advancedVoiceClone.title"), "generation-node-help-title");
    _0x39156d(element_26b4d4, helpTipText("advancedVoiceClone.duration"));
    _0x39156d(element_26b4d4, helpTipText("advancedVoiceClone.noAudio"));
    _0x39156d(element_26b4d4, helpTipText("advancedVoiceClone.promptExample"), "generation-node-help-muted-line");
    _0x39156d(element_26b4d4, helpTipText("advancedVoiceClone.oneAudio"));
    _0x39156d(element_26b4d4, helpTipText("advancedVoiceClone.twoAudio"));
    _0x39156d(element_26b4d4, helpTipText("advancedVoiceClone.examples"));
    _0x65346(element_26b4d4, helpTipText("advancedVoiceClone.audio1"), helpTipText("advancedVoiceClone.exampleSpeaker1"));
    _0x65346(element_26b4d4, helpTipText("advancedVoiceClone.audio2"), helpTipText("advancedVoiceClone.exampleSpeaker2"));
    return;
    _0x39156d(element_26b4d4, "进阶声音克隆用法", "generation-node-help-title");
    _0x39156d(element_26b4d4, "支持 [[red:3~15 秒音频]]");
    _0x39156d(element_26b4d4, "[[red:无音频入参]]时 TTS语音 根据提示词生成随机音色");
    _0x39156d(element_26b4d4, "例：今晚月色真好", "generation-node-help-muted-line");
    _0x39156d(element_26b4d4, "[[red:1个音频入参]]时 克隆语音");
    _0x39156d(element_26b4d4, "[[red:2个音频入参]]时 多人克隆音色对话");
    _0x39156d(element_26b4d4, "例：");
    _0x65346(element_26b4d4, "@音频1", "你今晚回家吗");
    _0x65346(element_26b4d4, "@音频2", "不回了加班要忙到很晚");
  };
  const _0x207d13 = () => {
    if (!element_47c1f7) {
      return null;
    }
    if (element_24602a && element_24602a.parentNode === element_47c1f7) {
      return element_24602a;
    }
    const _0x49f5a8 = element_47c1f7.querySelector(".generation-node-help-tip");
    if (_0x49f5a8) {
      element_24602a = _0x49f5a8;
      return _0x49f5a8;
    }
    const element = document.createElement("button");
    element.type = "button";
    element.className = "rh-tip generation-node-help-tip";
    element.innerHTML = GENERATION_NODE_HELP_ICON_HTML;
    element.setAttribute("aria-label", ariaLabel);
    element.addEventListener("mouseenter", _0x3a622a);
    element.addEventListener("mouseleave", _0x5ce3dc);
    element.addEventListener("focus", _0x3a622a);
    element.addEventListener("blur", _0x5ce3dc);
    element.addEventListener("click", event_179229 => {
      event_179229.preventDefault();
      event_179229.stopPropagation();
    });
    element.addEventListener("pointerdown", event_4b9038 => {
      event_4b9038.preventDefault();
      event_4b9038.stopPropagation();
    });
    element_47c1f7.appendChild(element);
    element_24602a = element;
    return element;
  };
  const _0x3cc47f = () => {
    if (element_1d46b3?.isConnected) {
      return element_1d46b3;
    }
    const element = document.createElement("div");
    element.className = "generation-node-help-tooltip-portal";
    element.setAttribute("role", "tooltip");
    document.body.appendChild(element);
    element_1d46b3 = element;
    return element;
  };
  const _0x451386 = () => {
    if (!element_24602a || !element_1d46b3) {
      return;
    }
    const _0x27a507 = 12;
    const boundingClientRect = element_24602a.getBoundingClientRect();
    const offsetWidth = element_1d46b3.offsetWidth || 340;
    const offsetHeight = element_1d46b3.offsetHeight || 0;
    const _0x1333d = Math.max(_0x27a507, window.innerWidth - offsetWidth - _0x27a507);
    const _0x18ae9c = boundingClientRect.right - offsetWidth + 6;
    const _0x4e95f8 = Math.min(Math.max(_0x27a507, _0x18ae9c), _0x1333d);
    const _0x51489d = boundingClientRect.top - offsetHeight - _0x27a507;
    const _0x517f38 = boundingClientRect.bottom + _0x27a507;
    const _0xdd0f47 = _0x51489d < _0x27a507;
    const _0x57898d = _0xdd0f47 ? _0x517f38 : _0x51489d;
    const _0x517c22 = Math.min(Math.max(boundingClientRect.left + boundingClientRect.width / 2 - _0x4e95f8, 16), offsetWidth - 16);
    element_1d46b3.style.left = _0x4e95f8 + "px";
    element_1d46b3.style.top = _0x57898d + "px";
    element_1d46b3.classList.toggle("is-below", _0xdd0f47);
    element_1d46b3.style.setProperty("--generation-node-help-tooltip-arrow-left", _0x517c22 + "px");
  };
  const _0x3a622a = () => {
    const _0x128733 = _0x567f05();
    if (!_0x128733 || element_24602a?.classList.contains("is-hidden")) {
      return;
    }
    const element_18467a = _0x3cc47f();
    _0x8f304c(element_18467a, _0x128733);
    element_18467a.classList.add("is-open");
    _0x451386();
    if (!_0x310f88) {
      _0x310f88 = () => _0x451386();
      window.addEventListener("scroll", _0x310f88, true);
      window.addEventListener("resize", _0x310f88);
    }
  };
  const _0x5ce3dc = () => {
    element_1d46b3?.classList.remove("is-open");
    if (!_0x310f88) {
      return;
    }
    window.removeEventListener("scroll", _0x310f88, true);
    window.removeEventListener("resize", _0x310f88);
    _0x310f88 = null;
  };
  const _0x344dd3 = () => {
    const element_5b26ad = element_24602a || _0x207d13();
    if (!element_5b26ad) {
      return;
    }
    const _0x1dd4f4 = _0x567f05();
    const _0x2f3bcd = Boolean(_0x1dd4f4);
    element_5b26ad.classList.toggle("is-hidden", !_0x2f3bcd);
    if (_0x2f3bcd) {
      element_5b26ad.setAttribute("data-tooltip", stripGenerationNodeHelpMarkup(_0x1dd4f4));
    } else {
      element_5b26ad.removeAttribute("data-tooltip");
    }
    element_47c1f7?.classList.toggle("has-generation-node-help-tip", _0x2f3bcd);
    if (!_0x2f3bcd) {
      _0x5ce3dc();
    }
  };
  const _0x4a5056 = () => {
    _0x5ce3dc();
    element_1d46b3?.remove();
    element_1d46b3 = null;
  };
  return {
    sync: _0x344dd3,
    remove: _0x4a5056
  };
}
export function attachGenerationNodeHelpTip(_0x48fa52, {
  panel: _0x2db1ec,
  kind: _0x2f0a83,
  getKey: _0x194dfc,
  getModel = _0x194dfc,
  getLabel: _0x41e367,
  getNodeData: _0x327fc5,
  ariaLabel: _0x9d2924
} = {}) {
  if (!_0x48fa52 || !_0x2db1ec) {
    return null;
  }
  _0x48fa52._generationNodeHelpTip = createGenerationNodeHelpTipController({
    panel: _0x2db1ec,
    getHelpText: () => getGenerationNodeHelpTooltip({
      kind: _0x2f0a83,
      key: typeof _0x194dfc === "function" ? _0x194dfc() : "",
      model: typeof getModel === "function" ? getModel() : "",
      label: typeof _0x41e367 === "function" ? _0x41e367() : "",
      nodeData: typeof _0x327fc5 === "function" ? _0x327fc5() : {}
    }),
    ariaLabel: _0x9d2924
  });
  _0x48fa52._generationNodeHelpTip.sync();
  return _0x48fa52._generationNodeHelpTip;
}
export function attachGenerationNodePromptTools(_0x28b3cf, _0x1b25c1 = {}) {
  if (!_0x28b3cf || !_0x1b25c1?.panel) {
    return null;
  }
  _0x28b3cf._promptPresetTrigger?.remove?.();
  _0x28b3cf._promptPresetTrigger = createPromptPresetTriggerController({
    panel: _0x1b25c1.panel,
    getPromptEl: () => _0x28b3cf.promptEl,
    getNodeType: () => _0x28b3cf._data?.type,
    getNodeId: () => _0x28b3cf.nodeId,
    onGenerate: (_0x418f9c, _0x123812) => _0x28b3cf._onGenerate?.(_0x418f9c, _0x123812)
  });
  return attachGenerationNodeHelpTip(_0x28b3cf, _0x1b25c1);
}
