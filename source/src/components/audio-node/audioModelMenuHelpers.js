import { getModelsByKind } from "../../manifests/index.js";
import { escapeNodeMenuHtml, renderNodeModelMenu, renderNodeModelTrigger } from "../shared/nodeModelMenu.js";
import { renderComfyUiCloudWorkflowLogoHtml, renderComfyUiLocalWorkflowLogoHtml, renderComfyUiWorkflowLogoHtmlFromIconKind } from "../shared/customAiAppLogo.js";
import { t } from "../../i18n/index.js";
import { buildModelProviderProfileBadgesHtml } from "../shared/modelProviderProfileControl.js";
function audioModelMenuText(_0x218ba9, _0x521926 = {}) {
  return t("audioModelMenu." + _0x218ba9, _0x521926);
}
function isSavedRhAiAppManifest(_0x32c752) {
  return Boolean(String(_0x32c752?.extensions?.rhAiApp?.appKey || "").trim());
}
function isSavedComfyUiWorkflowManifest(_0x41ef0e) {
  return Boolean(String(_0x41ef0e?.extensions?.comfyUiWorkflow?.appKey || "").trim());
}
function buildComfyUiAudioWorkflowIconHtml(_0x189d87) {
  return renderComfyUiWorkflowLogoHtmlFromIconKind(_0x189d87, {
    className: "node-menu-icon"
  });
}
function getCustomProviderMeta(_0x323544) {
  const customProvider = _0x323544?.extensions?.customProvider;
  if (customProvider && typeof customProvider === "object") {
    return customProvider;
  } else {
    return null;
  }
}
function buildCustomProviderAudioLogoHtml(_0x32331f = {}, _0x77b7c = "node-menu-icon") {
  const _0x57da7b = String(_0x32331f?.badge || "CP").trim().slice(0, 2) || "CP";
  return "<div class=\"" + escapeNodeMenuHtml(_0x77b7c) + " node-menu-icon-badge\">" + escapeNodeMenuHtml(_0x57da7b) + "</div>";
}
function getAudioMenuIconHtml(_0x381a66 = {}) {
  const _0x2ede92 = String(_0x381a66?.iconKind || "").trim();
  if (_0x2ede92 === "comfyUiCloudWorkflowBadge" || _0x2ede92 === "comfyUiLocalWorkflowBadge") {
    return buildComfyUiAudioWorkflowIconHtml(_0x2ede92);
  }
  if (_0x2ede92 === "customProviderBadge") {
    return buildCustomProviderAudioLogoHtml(_0x381a66);
  }
  return "";
}
function getAudioMenuMeta(_0x9d7d7) {
  if (_0x9d7d7?.extensions?.rhAiApp && !isSavedRhAiAppManifest(_0x9d7d7)) {
    return null;
  }
  if (_0x9d7d7?.extensions?.comfyUiWorkflow && !isSavedComfyUiWorkflowManifest(_0x9d7d7)) {
    return null;
  }
  const audioMenu = _0x9d7d7?.extensions?.audioMenu;
  if (audioMenu && typeof audioMenu === "object") {
    if (_0x9d7d7?.extensions?.rhAiApp) {
      return {
        ...audioMenu,
        group: "rhAiApp"
      };
    } else {
      return audioMenu;
    }
  }
  if (_0x9d7d7?.extensions?.rhAiApp) {
    return {
      group: "rhAiApp",
      order: 999
    };
  }
  return null;
}
const AUDIO_MENU_GROUP_CONFIG = Object.freeze({
  rhAiApp: Object.freeze({
    id: "rhAiApp",
    label: "RH AI应用",
    subtitle: "自定义 RunningHub AI App",
    icon: "images/RH.png",
    iconAlt: "runninghub",
    order: 5
  }),
  comfyUiCloudWorkflow: Object.freeze({
    id: "comfyUiCloudWorkflow",
    label: "云端工作流",
    subtitle: "保存的 ComfyUI 云端工作流",
    iconHtml: renderComfyUiCloudWorkflowLogoHtml({
      className: "node-menu-icon"
    }),
    order: 6
  }),
  comfyUiLocalWorkflow: Object.freeze({
    id: "comfyUiLocalWorkflow",
    label: "本地工作流",
    subtitle: "保存的 ComfyUI 本地工作流",
    iconHtml: renderComfyUiLocalWorkflowLogoHtml({
      className: "node-menu-icon"
    }),
    order: 7
  }),
  runninghubWorkflow: Object.freeze({
    id: "runninghub",
    labelKey: "runninghub.label",
    subtitleKey: "runninghub.subtitle",
    icon: "images/RH.png",
    iconAlt: "runninghub",
    order: 10
  }),
  runninghubModel: Object.freeze({
    id: "runninghubModel",
    label: "RunningHub模型",
    subtitle: "语音合成 · 音乐创作 · 声音克隆",
    icon: "images/RH.png",
    iconAlt: "runninghub",
    order: 15
  }),
  volcengineSpeech: Object.freeze({
    id: "volcengineSpeech",
    label: "火山语音",
    subtitle: "豆包语音大模型",
    icon: "images/volcengine.svg",
    iconAlt: "volcengine-speech",
    order: 20
  })
});
function getGroupConfig(_0xcd19ed) {
  const _0x4f32b4 = String(_0xcd19ed || "").trim();
  if (AUDIO_MENU_GROUP_CONFIG[_0x4f32b4]) {
    return AUDIO_MENU_GROUP_CONFIG[_0x4f32b4];
  }
  return Object.freeze({
    id: _0x4f32b4 || "other",
    label: _0x4f32b4 || "其他",
    subtitle: "",
    icon: "images/RH.png",
    iconAlt: _0x4f32b4 || "",
    order: 100
  });
}
function isAudioModelMenuManifest(_0x1e1447) {
  const audioMenuMeta = getAudioMenuMeta(_0x1e1447);
  if (!audioMenuMeta?.group) {
    return false;
  }
  if (!_0x1e1447?.provider) {
    return false;
  }
  if (_0x1e1447?.kind !== "audio") {
    return false;
  }
  const _0x498a7d = Array.isArray(_0x1e1447?.uiPlacement) ? _0x1e1447.uiPlacement : ["modelMenu"];
  return !_0x498a7d.includes("toolbar") || !!_0x498a7d.includes("modelMenu");
}
export function getAudioWorkflowMenuManifests() {
  return getModelsByKind("audio").filter(isAudioModelMenuManifest).sort((_0x244b9c, _0x414731) => {
    const _0x228fa = Number(getGroupConfig(getAudioMenuMeta(_0x244b9c)?.group)?.order);
    const _0x17248f = Number(getGroupConfig(getAudioMenuMeta(_0x414731)?.group)?.order);
    const _0x11d435 = Number.isFinite(_0x228fa) ? _0x228fa : 0;
    const _0x1d62a8 = Number.isFinite(_0x17248f) ? _0x17248f : 0;
    if (_0x11d435 !== _0x1d62a8) {
      return _0x11d435 - _0x1d62a8;
    }
    const _0x311492 = Number(getAudioMenuMeta(_0x244b9c)?.order);
    const _0x3d645b = Number(getAudioMenuMeta(_0x414731)?.order);
    const _0x4ec388 = Number.isFinite(_0x311492) ? _0x311492 : 0;
    const _0x37d939 = Number.isFinite(_0x3d645b) ? _0x3d645b : 0;
    if (_0x4ec388 !== _0x37d939) {
      return _0x4ec388 - _0x37d939;
    }
    return String(_0x244b9c.modelId || "").localeCompare(String(_0x414731.modelId || ""));
  });
}
function getGroupLabel(_0x1647d1) {
  if (_0x1647d1.labelKey) {
    return audioModelMenuText(_0x1647d1.labelKey);
  }
  return _0x1647d1.label || _0x1647d1.id;
}
function getGroupSubtitle(_0x36aae2) {
  if (_0x36aae2.subtitleKey) {
    return audioModelMenuText(_0x36aae2.subtitleKey);
  }
  return _0x36aae2.subtitle || "";
}
export function buildAudioWorkflowItems(_0x57ad46 = {}) {
  return getAudioWorkflowMenuManifests().map(_0x1eb557 => {
    const audioMenuMeta = getAudioMenuMeta(_0x1eb557) || {};
    const customProviderMeta = getCustomProviderMeta(_0x1eb557);
    const audioMenuIconHtml = getAudioMenuIconHtml({
      ...audioMenuMeta,
      ...(customProviderMeta?.badge ? {
        badge: customProviderMeta.badge
      } : {})
    });
    return Object.freeze({
      key: _0x1eb557.modelId,
      label: audioMenuMeta.label || _0x1eb557.displayName,
      subtitle: audioMenuMeta.subtitle || _0x1eb557.description || "",
      icon: audioMenuMeta.icon || _0x1eb557.icon || "images/RH.png",
      iconAlt: audioMenuMeta.iconAlt || (_0x1eb557.provider === "runninghubwf" ? "runninghub" : _0x1eb557.provider || ""),
      iconHtml: audioMenuIconHtml,
      provider: _0x1eb557.provider || "",
      providerDisplayName: customProviderMeta?.displayName || "",
      providerBadge: customProviderMeta?.badge || "",
      adapterType: _0x1eb557.adapterType || "",
      executionId: _0x1eb557.executionId || "",
      async: _0x1eb557.async === true,
      cancellable: _0x1eb557.cancellable === true,
      vip: _0x1eb557.vip === true,
      group: audioMenuMeta.group || "",
      validate: _0x57ad46[_0x1eb557.modelId] || (() => "")
    });
  });
}
function groupWorkflowItems(_0x500ed8 = []) {
  const map = new Map();
  _0x500ed8.forEach(_0x2f6f17 => {
    const _0x203719 = String(_0x2f6f17?.group || "runninghubWorkflow");
    const groupConfig = getGroupConfig(_0x203719);
    const _0x461502 = !AUDIO_MENU_GROUP_CONFIG[_0x203719] && String(_0x2f6f17?.providerDisplayName || "").trim();
    if (!map.has(groupConfig.id)) {
      map.set(groupConfig.id, {
        ...groupConfig,
        label: _0x461502 ? _0x2f6f17.providerDisplayName : getGroupLabel(groupConfig),
        subtitle: _0x461502 ? "Custom provider" : getGroupSubtitle(groupConfig),
        iconHtml: _0x461502 ? buildCustomProviderAudioLogoHtml({
          badge: _0x2f6f17.providerBadge || "CP"
        }) : groupConfig.iconHtml,
        icon: _0x461502 ? undefined : groupConfig.icon,
        iconAlt: _0x461502 ? "" : groupConfig.iconAlt,
        order: _0x461502 ? 30 : groupConfig.order,
        items: []
      });
    }
    map.get(groupConfig.id).items.push({
      modelId: _0x2f6f17.key,
      provider: _0x2f6f17.provider || "",
      label: _0x2f6f17.label,
      subtitle: _0x2f6f17.subtitle,
      iconHtml: _0x2f6f17.iconHtml || undefined,
      icon: _0x2f6f17.icon || groupConfig.icon,
      iconAlt: _0x2f6f17.iconAlt || groupConfig.iconAlt,
      vip: _0x2f6f17.vip === true,
      badgeHtml: buildModelProviderProfileBadgesHtml(_0x2f6f17.key, {
        vip: _0x2f6f17.vip === true
      })
    });
  });
  return Array.from(map.values()).sort((_0x2be58b, _0xfcc2a4) => {
    const _0x51a98b = Number(_0x2be58b.order);
    const _0x4e6488 = Number(_0xfcc2a4.order);
    return (Number.isFinite(_0x51a98b) ? _0x51a98b : 0) - (Number.isFinite(_0x4e6488) ? _0x4e6488 : 0);
  });
}
export function buildAudioWorkflowMenuGroups(_0xbb6abd = []) {
  return groupWorkflowItems(_0xbb6abd);
}
export function buildAudioModelMenuHtml({
  activeModel = "",
  workflowItems = []
} = {}) {
  return renderNodeModelMenu({
    kind: "audio",
    activeModel: activeModel,
    groups: groupWorkflowItems(workflowItems)
  });
}
export function buildAudioModelTriggerHtml({
  label = "",
  activeProvider = "",
  icon = "",
  iconAlt = "",
  iconHtml = ""
} = {}) {
  const _0x11432e = String(activeProvider || "").trim();
  const _0x5eb19e = String(icon || "").trim() || (_0x11432e === "volcengine-speech" ? "images/volcengine.svg" : "images/RH.png");
  const _0x1b9cf7 = String(iconAlt || "").trim() || (_0x11432e === "volcengine-speech" ? "volcengine-speech" : "runninghub");
  const _0x2b57e7 = String(iconHtml || "").trim() || "<img src=\"" + escapeNodeMenuHtml(_0x5eb19e) + "\" style=\"width:14px;height:14px;object-fit:contain;border-radius:3px;flex-shrink:0;\" alt=\"" + escapeNodeMenuHtml(_0x1b9cf7) + "\">";
  return renderNodeModelTrigger({
    iconHtml: _0x2b57e7,
    label: label
  });
}
