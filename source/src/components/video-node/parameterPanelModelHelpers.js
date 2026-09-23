import { getModelManifest, getModelsByKind } from "../../manifests/index.js";
import { APIMART_DREAMINA_VIDEO_DEFAULT_MODEL, resolveDreaminaStyleVideoProvider, isApimartDreaminaVideoModel } from "../../modules/dreaminaVideoModelHelper.js";
import { renderNodeMenuItem } from "../shared/nodeModelMenu.js";
import { renderComfyUiCloudWorkflowLogoHtml, renderComfyUiLocalWorkflowLogoHtml, renderComfyUiWorkflowLogoHtmlFromIconKind } from "../shared/customAiAppLogo.js";
import { translateManifestText } from "../../i18n/manifestText.js";
import { buildModelProviderProfileBadgesHtml } from "../shared/modelProviderProfileControl.js";
export const RH_VIDEO_RESOLUTION_OPTIONS = Object.freeze([832, 1024, 1280, 1440, 1600, 1760, 1920]);
const RH_STANDARD_FPS_OPTIONS = Object.freeze([16, 24]);
const RH_V54_FPS_OPTIONS = Object.freeze([16, 24, 30]);
const RH_MIN_VIDEO_RESOLUTION = 832;
export function escapeHtml(_0x227bf9) {
  return String(_0x227bf9 || "").replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;").replace(/"/g, "&quot;").replace(/'/g, "&#39;");
}
function isAllowedVideoModel(_0x193af5, _0x12b871 = []) {
  const _0x4e36ed = (Array.isArray(_0x12b871) ? _0x12b871 : []).map(_0x37a51c => String(_0x37a51c || "").trim()).filter(Boolean);
  return !_0x4e36ed.length || _0x4e36ed.includes(String(_0x193af5 || "").trim());
}
export function buildRunningHubVideoWorkflowMenuItems(_0x342cf4, {
  allowedModelIds = []
} = {}) {
  const _0x1e468b = getModelsByKind("video").filter(_0x31bb73 => _0x31bb73?.provider === "runninghubwf" && _0x31bb73?.adapterType === "workflow" && _0x31bb73?.extensions?.rhAiApp === undefined && isAllowedVideoModel(_0x31bb73?.modelId, allowedModelIds) && (!_0x31bb73?.uiPlacement?.includes("toolbar") || !!_0x31bb73?.uiPlacement?.includes("modelMenu")));
  return _0x1e468b.map(_0x17cc47 => {
    return renderNodeMenuItem({
      modelId: _0x17cc47.modelId,
      provider: _0x17cc47.provider || "runninghubwf",
      label: _0x17cc47.displayName,
      description: _0x17cc47.description || "",
      icon: _0x17cc47.icon || "images/RH.png",
      iconAlt: "runninghub",
      vip: _0x17cc47.vip === true
    }, {
      activeModel: _0x342cf4
    });
  }).join("");
}
export function buildRhAiAppVideoMenuItems(_0x11e699, {
  allowedModelIds = []
} = {}) {
  const _0x20d146 = getModelsByKind("video").filter(_0x5bddf4 => _0x5bddf4?.provider === "runninghubwf" && _0x5bddf4?.adapterType === "workflow" && _0x5bddf4?.extensions?.rhAiApp !== undefined && String(_0x5bddf4?.extensions?.rhAiApp?.appKey || "").trim() && isAllowedVideoModel(_0x5bddf4?.modelId, allowedModelIds) && (!_0x5bddf4?.uiPlacement?.includes("toolbar") || !!_0x5bddf4?.uiPlacement?.includes("modelMenu"))).sort((_0x402f00, _0x6fa6d4) => Number(getManifestVideoMenu(_0x402f00)?.order || 0) - Number(getManifestVideoMenu(_0x6fa6d4)?.order || 0));
  return _0x20d146.map(_0x4d962b => {
    const manifestVideoMenu = getManifestVideoMenu(_0x4d962b);
    return renderNodeMenuItem({
      modelId: _0x4d962b.modelId,
      provider: _0x4d962b.provider || "runninghubwf",
      label: manifestVideoMenu?.label || _0x4d962b.displayName,
      description: manifestVideoMenu?.subtitle || _0x4d962b.description || "",
      icon: _0x4d962b.icon || "images/RH.png",
      iconAlt: "runninghub",
      vip: _0x4d962b.vip === true
    }, {
      activeModel: _0x11e699
    });
  }).join("");
}
export function buildRunningHubVideoModelApiMenuItems(_0x40070f, {
  allowedModelIds = []
} = {}) {
  const _0x17f467 = getModelsByKind("video").filter(_0x324ab7 => {
    if (_0x324ab7?.provider !== "runninghub") {
      return false;
    }
    if (_0x324ab7?.adapterType !== "modelApi") {
      return false;
    }
    if (!isAllowedVideoModel(_0x324ab7?.modelId, allowedModelIds)) {
      return false;
    }
    if (_0x324ab7?.uiPlacement?.includes("toolbar") && !_0x324ab7?.uiPlacement?.includes("modelMenu")) {
      return false;
    }
    return getManifestVideoMenu(_0x324ab7)?.role === "runninghubModel";
  }).sort((_0x538d19, _0x1c579f) => Number(getManifestVideoMenu(_0x538d19)?.order || 0) - Number(getManifestVideoMenu(_0x1c579f)?.order || 0));
  return _0x17f467.map(_0x599b4d => renderNodeMenuItem({
    modelId: _0x599b4d.modelId,
    provider: _0x599b4d.provider || "runninghub",
    label: getManifestVideoMenu(_0x599b4d)?.label || _0x599b4d.displayName,
    description: getManifestVideoMenu(_0x599b4d)?.subtitle || _0x599b4d.description || "",
    icon: _0x599b4d.icon || "images/RH.png",
    iconAlt: "runninghub",
    vip: _0x599b4d.vip === true,
    badgeHtml: buildModelProviderProfileBadgesHtml(_0x599b4d, {
      vip: _0x599b4d.vip === true
    })
  }, {
    activeModel: _0x40070f
  })).join("");
}
export function getDefaultRunningHubVideoWorkflowModelId() {
  return getModelsByKind("video").find(_0x169807 => _0x169807?.provider === "runninghubwf" && _0x169807?.adapterType === "workflow" && (!_0x169807?.uiPlacement?.includes("toolbar") || !!_0x169807?.uiPlacement?.includes("modelMenu")))?.modelId || "";
}
export function buildApimartVideoLogoHTML(_0x35f213 = 20) {
  const _0x3d0eee = Number(_0x35f213) || 20;
  const _0x2d96f2 = _0x3d0eee <= 12 ? "node-menu-icon-small" : "node-menu-icon";
  return "<div class=\"" + _0x2d96f2 + " node-menu-icon-badge node-menu-icon-apimart\">AM</div>";
}
export function buildMinimaxVideoLogoHTML(_0x2b267c = 20) {
  const _0x456c34 = Number(_0x2b267c) || 20;
  const _0x467f5b = _0x456c34 <= 12 ? "node-menu-icon-small" : "node-menu-icon";
  return "<img src=\"images/minimax-logo.avif\" class=\"" + _0x467f5b + "\" alt=\"MiniMAX\">";
}
export function buildAgnesVideoLogoHTML(_0x443da7 = 20) {
  const _0x5ac289 = Number(_0x443da7) || 20;
  const _0x46cfc0 = _0x5ac289 <= 12 ? "node-menu-icon-small" : "node-menu-icon";
  return "<div class=\"" + _0x46cfc0 + " node-menu-icon-badge node-menu-icon-badge-dark\">AG</div>";
}
export function buildBinghuoVideoLogoHTML(_0x48d4b6 = 20) {
  const _0x3e8ff2 = Number(_0x48d4b6) || 20;
  const _0x20d860 = _0x3e8ff2 <= 12 ? "node-menu-icon-small" : "node-menu-icon";
  return "<div class=\"" + _0x20d860 + " node-menu-icon-badge\">BH</div>";
}
export function buildDreaminaVideoLogoHTML(_0x67b5e8 = 20) {
  const _0x20d0fd = Number(_0x67b5e8) || 20;
  if (_0x20d0fd <= 12) {
    return "<img src=\"images/jimeng.png\" class=\"image-model-trigger-icon image-model-trigger-icon-dreamina\" alt=\"dreamina\">";
  }
  return "<img src=\"images/jimeng.png\" class=\"node-menu-icon\" alt=\"dreamina\">";
}
export function buildVolcengineVideoLogoHTML(_0x52ebbd = 20) {
  const _0x16b1c7 = Number(_0x52ebbd) || 20;
  const _0x6c132d = _0x16b1c7 <= 12 ? "node-menu-icon-small" : "node-menu-icon";
  return "<img src=\"images/volcengine.svg\" class=\"" + _0x6c132d + "\" alt=\"volcengine\">";
}
function getManifestVideoMenu(_0x37fdf3) {
  return _0x37fdf3?.extensions?.videoMenu || null;
}
function getCustomProviderMeta(_0x22cbc6) {
  const customProvider = _0x22cbc6?.extensions?.customProvider;
  if (customProvider && typeof customProvider === "object") {
    return customProvider;
  } else {
    return null;
  }
}
export function buildCustomProviderVideoLogoHTML(_0xc91d0d = {}, _0x1a04c8 = 20) {
  const _0x3774ac = _0xc91d0d?.extensions ? getCustomProviderMeta(_0xc91d0d) : _0xc91d0d;
  const _0x4a51da = String(_0x3774ac?.badge || "CP").trim().slice(0, 2) || "CP";
  const _0x495e40 = Number(_0x1a04c8) || 20;
  const _0x4ed23a = _0x495e40 <= 12 ? "node-menu-icon-small" : "node-menu-icon";
  return "<div class=\"" + _0x4ed23a + " node-menu-icon-badge\">" + escapeHtml(_0x4a51da) + "</div>";
}
function getComfyUiVideoWorkflowLogoClassName(_0x502031 = 20) {
  const _0x5affbc = Number(_0x502031) || 20;
  if (_0x5affbc <= 12) {
    return "node-menu-icon-small";
  } else {
    return "node-menu-icon";
  }
}
export function buildComfyUiCloudVideoLogoHTML(_0x19736f = 20) {
  return renderComfyUiCloudWorkflowLogoHtml({
    className: getComfyUiVideoWorkflowLogoClassName(_0x19736f)
  });
}
export function buildComfyUiLocalVideoLogoHTML(_0x1366fa = 20) {
  return renderComfyUiLocalWorkflowLogoHtml({
    className: getComfyUiVideoWorkflowLogoClassName(_0x1366fa)
  });
}
export function getComfyUiVideoWorkflowIconHtml(_0x51c06b = {}, _0x5acbb9 = 20) {
  const _0x4451d6 = String(_0x51c06b?.iconKind || "").trim();
  return renderComfyUiWorkflowLogoHtmlFromIconKind(_0x4451d6, {
    className: getComfyUiVideoWorkflowLogoClassName(_0x5acbb9)
  });
}
function buildComfyUiVideoWorkflowMenuItems(_0x469d91, _0x2ac369) {
  const _0x516a27 = String(_0x2ac369 || "").trim();
  return getModelsByKind("video").filter(_0x1077ae => {
    const manifestVideoMenu = getManifestVideoMenu(_0x1077ae);
    return _0x1077ae?.provider === "comfyui" && _0x1077ae?.adapterType === "workflow" && String(_0x1077ae?.extensions?.comfyUiWorkflow?.appKey || "").trim() && manifestVideoMenu?.group === _0x516a27 && (!_0x1077ae?.uiPlacement?.includes("toolbar") || !!_0x1077ae?.uiPlacement?.includes("modelMenu"));
  }).sort((_0x23df33, _0x14780a) => Number(getManifestVideoMenu(_0x23df33)?.order || 0) - Number(getManifestVideoMenu(_0x14780a)?.order || 0)).map(_0x397919 => {
    const manifestVideoMenu = getManifestVideoMenu(_0x397919);
    return renderNodeMenuItem({
      modelId: _0x397919.modelId,
      provider: _0x397919.provider || "comfyui",
      label: manifestVideoMenu?.label || _0x397919.displayName,
      description: manifestVideoMenu?.subtitle || _0x397919.description || "",
      iconHtml: getComfyUiVideoWorkflowIconHtml(manifestVideoMenu),
      vip: _0x397919.vip === true
    }, {
      activeModel: _0x469d91
    });
  }).join("");
}
export function buildComfyUiCloudVideoWorkflowMenuItems(_0x2d6b86) {
  return buildComfyUiVideoWorkflowMenuItems(_0x2d6b86, "comfyUiCloudWorkflow");
}
export function buildComfyUiLocalVideoWorkflowMenuItems(_0x46da0d) {
  return buildComfyUiVideoWorkflowMenuItems(_0x46da0d, "comfyUiLocalWorkflow");
}
export function buildComfyUiVideoWorkflowMenuGroups(_0xf61d5) {
  const comfyUiCloudVideoWorkflowMenuItems = buildComfyUiCloudVideoWorkflowMenuItems(_0xf61d5);
  const comfyUiLocalVideoWorkflowMenuItems = buildComfyUiLocalVideoWorkflowMenuItems(_0xf61d5);
  return [...(comfyUiCloudVideoWorkflowMenuItems ? [{
    id: "comfyui-cloud-workflow",
    headerClass: "comfyui-cloud-workflow-group-header",
    submenuClass: "comfyui-cloud-workflow-submenu",
    toggleAttr: "data-comfyui-cloud-workflow-toggle",
    label: "云端工作流",
    subtitle: "保存的 ComfyUI 云端工作流",
    iconHtml: buildComfyUiCloudVideoLogoHTML(),
    itemsHtml: comfyUiCloudVideoWorkflowMenuItems
  }] : []), ...(comfyUiLocalVideoWorkflowMenuItems ? [{
    id: "comfyui-local-workflow",
    headerClass: "comfyui-local-workflow-group-header",
    submenuClass: "comfyui-local-workflow-submenu",
    toggleAttr: "data-comfyui-local-workflow-toggle",
    label: "本地工作流",
    subtitle: "保存的 ComfyUI 本地工作流",
    iconHtml: buildComfyUiLocalVideoLogoHTML(),
    itemsHtml: comfyUiLocalVideoWorkflowMenuItems
  }] : [])];
}
export function buildCustomProviderVideoMenuGroups(_0x43d4ae) {
  const map = new Map();
  getModelsByKind("video").forEach(_0xacaeb9 => {
    const manifestVideoMenu = getManifestVideoMenu(_0xacaeb9);
    const customProviderMeta = getCustomProviderMeta(_0xacaeb9);
    if (!manifestVideoMenu || !customProviderMeta) {
      return;
    }
    if (manifestVideoMenu.role && manifestVideoMenu.role !== "customProviderModel") {
      return;
    }
    const _0x3ffbed = String(_0xacaeb9?.provider || manifestVideoMenu.group || "").trim();
    if (!_0x3ffbed) {
      return;
    }
    if (!map.has(_0x3ffbed)) {
      map.set(_0x3ffbed, {
        providerId: _0x3ffbed,
        displayName: customProviderMeta.displayName || _0x3ffbed,
        subtitle: manifestVideoMenu.subtitle || "Custom provider",
        badge: customProviderMeta.badge || manifestVideoMenu.badge || "CP",
        items: []
      });
    }
    map.get(_0x3ffbed).items.push(_0xacaeb9);
  });
  return Array.from(map.values()).map(_0x1e79e6 => {
    const _0x408b5e = _0x1e79e6.providerId.replace(/[^A-Za-z0-9_-]/g, "-");
    const _0xbeb9ae = {
      badge: _0x1e79e6.badge
    };
    return {
      id: "custom-provider-video-" + _0x408b5e,
      headerClass: "custom-provider-video-group-header custom-provider-video-group-" + _0x408b5e,
      submenuClass: "custom-provider-video-submenu-" + _0x408b5e,
      toggleAttr: "data-custom-provider-video-toggle",
      label: _0x1e79e6.displayName,
      subtitle: _0x1e79e6.subtitle,
      iconHtml: buildCustomProviderVideoLogoHTML(_0xbeb9ae),
      itemsHtml: _0x1e79e6.items.sort((_0x28def9, _0x627a0f) => Number(getManifestVideoMenu(_0x28def9)?.order || 0) - Number(getManifestVideoMenu(_0x627a0f)?.order || 0)).map(_0x80478a => {
        const manifestVideoMenu = getManifestVideoMenu(_0x80478a);
        return renderNodeMenuItem({
          modelId: _0x80478a.modelId,
          provider: _0x80478a.provider,
          label: manifestVideoMenu?.label || _0x80478a.displayName,
          description: manifestVideoMenu?.subtitle || _0x80478a.description || "",
          iconHtml: buildCustomProviderVideoLogoHTML(_0x80478a),
          vip: _0x80478a.vip === true
        }, {
          activeModel: _0x43d4ae
        });
      }).join("")
    };
  });
}
function getManifestDreaminaStyleVideo(_0x24e8bd) {
  return _0x24e8bd?.extensions?.dreaminaStyleVideo || null;
}
function getVideoManifestByMenuRole(_0x4fcb48) {
  return getModelsByKind("video").filter(_0x33e207 => getManifestVideoMenu(_0x33e207)?.role === _0x4fcb48).sort((_0x1638a0, _0x383440) => Number(getManifestVideoMenu(_0x1638a0)?.order || 0) - Number(getManifestVideoMenu(_0x383440)?.order || 0))[0] || null;
}
function getApimartVideoModelMenuManifests() {
  return getModelsByKind("video").filter(_0x2f5a70 => {
    if (_0x2f5a70?.provider !== "apimart") {
      return false;
    }
    if (_0x2f5a70?.adapterType !== "modelApi") {
      return false;
    }
    return getManifestVideoMenu(_0x2f5a70)?.role === "apimartModel";
  }).sort((_0x253cb9, _0x45b4b6) => Number(getManifestVideoMenu(_0x253cb9)?.order || 0) - Number(getManifestVideoMenu(_0x45b4b6)?.order || 0));
}
function getMinimaxVideoModelMenuManifests() {
  return getModelsByKind("video").filter(_0x222b6c => {
    if (_0x222b6c?.provider !== "minimax") {
      return false;
    }
    if (_0x222b6c?.adapterType !== "modelApi") {
      return false;
    }
    return getManifestVideoMenu(_0x222b6c)?.role === "minimaxOfficialModel";
  }).sort((_0x2aa271, _0x1f51cb) => Number(getManifestVideoMenu(_0x2aa271)?.order || 0) - Number(getManifestVideoMenu(_0x1f51cb)?.order || 0));
}
function getAgnesVideoModelMenuManifests() {
  return getModelsByKind("video").filter(_0x23c2ab => {
    if (_0x23c2ab?.provider !== "agnes") {
      return false;
    }
    if (_0x23c2ab?.adapterType !== "modelApi") {
      return false;
    }
    return getManifestVideoMenu(_0x23c2ab)?.role === "agnesModel";
  }).sort((_0xe96683, _0x438f46) => Number(getManifestVideoMenu(_0xe96683)?.order || 0) - Number(getManifestVideoMenu(_0x438f46)?.order || 0));
}
function getBinghuoVideoModelMenuManifests() {
  return getModelsByKind("video").filter(_0x5adfe4 => {
    if (_0x5adfe4?.provider !== "binghuo") {
      return false;
    }
    if (_0x5adfe4?.adapterType !== "modelApi") {
      return false;
    }
    return getManifestVideoMenu(_0x5adfe4)?.role === "binghuoModel";
  }).sort((_0x25b421, _0x204165) => Number(getManifestVideoMenu(_0x25b421)?.order || 0) - Number(getManifestVideoMenu(_0x204165)?.order || 0));
}
export function getDreaminaTaskModelMenuItems(_0x353ac1, _0x53af97 = "dreamina", {
  allowedModelIds = []
} = {}) {
  const _0x37b473 = String(_0x53af97 || "dreamina").trim().toLowerCase();
  const _0x27e95a = String(_0x353ac1 || "").trim();
  const set = new Set((Array.isArray(allowedModelIds) ? allowedModelIds : []).map(_0x4714ee => String(_0x4714ee || "").trim()).filter(Boolean));
  return getModelsByKind("video").filter(_0x189099 => {
    if (_0x189099?.provider !== _0x37b473) {
      return false;
    }
    if (set.size > 0 && !set.has(String(_0x189099?.modelId || "").trim())) {
      return false;
    }
    const manifestDreaminaStyleVideo = getManifestDreaminaStyleVideo(_0x189099);
    if (!manifestDreaminaStyleVideo) {
      return false;
    }
    return Array.isArray(manifestDreaminaStyleVideo.taskTypes) && manifestDreaminaStyleVideo.taskTypes.includes(_0x27e95a);
  }).sort((_0x43be3e, _0x23045d) => Number(getManifestDreaminaStyleVideo(_0x43be3e)?.order || 0) - Number(getManifestDreaminaStyleVideo(_0x23045d)?.order || 0)).map(_0x1e0cfa => {
    const manifestDreaminaStyleVideo = getManifestDreaminaStyleVideo(_0x1e0cfa);
    return {
      model: _0x1e0cfa.modelId,
      title: translateManifestText(manifestDreaminaStyleVideo.title || _0x1e0cfa.displayName || _0x1e0cfa.modelId),
      subtitle: translateManifestText(manifestDreaminaStyleVideo.subtitleByTaskType?.[_0x27e95a] || manifestDreaminaStyleVideo.subtitle || _0x1e0cfa.description || "")
    };
  });
}
export function getDreaminaTaskModelMenuMeta(_0x4a5d9f, _0x55cc28 = "") {
  const modelManifest = getModelManifest(_0x4a5d9f);
  const dreaminaStyleVideoProvider = resolveDreaminaStyleVideoProvider(_0x4a5d9f, _0x55cc28);
  if (!modelManifest || modelManifest.provider !== dreaminaStyleVideoProvider) {
    return null;
  }
  const manifestDreaminaStyleVideo = getManifestDreaminaStyleVideo(modelManifest);
  if (!manifestDreaminaStyleVideo) {
    return null;
  }
  return {
    title: translateManifestText(manifestDreaminaStyleVideo.title || modelManifest.displayName || modelManifest.modelId),
    subtitle: translateManifestText(manifestDreaminaStyleVideo.subtitle || modelManifest.description || "")
  };
}
export function buildDreaminaOfficialVideoMenuItems() {
  const videoManifestByMenuRole = getVideoManifestByMenuRole("dreaminaOfficial");
  const manifestVideoMenu = getManifestVideoMenu(videoManifestByMenuRole);
  if (!videoManifestByMenuRole || !manifestVideoMenu) {
    return [];
  }
  return [{
    modelId: videoManifestByMenuRole.modelId,
    provider: videoManifestByMenuRole.provider,
    label: manifestVideoMenu.label || videoManifestByMenuRole.displayName,
    subtitle: manifestVideoMenu.subtitle || videoManifestByMenuRole.description || "",
    iconHtml: buildDreaminaVideoLogoHTML(20),
    vip: videoManifestByMenuRole.vip === true
  }];
}
export function buildVolcengineOfficialVideoMenuItems(_0x2b0316 = "", _0xb9b51 = "") {
  const videoManifestByMenuRole = getVideoManifestByMenuRole("volcengineOfficial");
  const manifestVideoMenu = getManifestVideoMenu(videoManifestByMenuRole);
  if (!videoManifestByMenuRole || !manifestVideoMenu) {
    return [];
  }
  const dreaminaStyleVideoProvider = resolveDreaminaStyleVideoProvider(_0x2b0316, _0xb9b51);
  const modelManifest = getModelManifest(_0x2b0316);
  return [{
    modelId: videoManifestByMenuRole.modelId,
    provider: videoManifestByMenuRole.provider,
    label: manifestVideoMenu.label || videoManifestByMenuRole.displayName,
    subtitle: manifestVideoMenu.subtitle || videoManifestByMenuRole.description || "",
    iconHtml: buildVolcengineVideoLogoHTML(20),
    active: dreaminaStyleVideoProvider === "volcengine" && !!modelManifest?.extensions?.dreaminaStyleVideo,
    vip: videoManifestByMenuRole.vip === true
  }];
}
export function buildApimartVideoMenuItemsHtml(_0x513e6f, _0x464d2a, {
  allowedModelIds = []
} = {}) {
  const videoManifestByMenuRole = getVideoManifestByMenuRole("apimartDreaminaEntry");
  const manifestVideoMenu = getManifestVideoMenu(videoManifestByMenuRole);
  const modelId = videoManifestByMenuRole?.modelId || APIMART_DREAMINA_VIDEO_DEFAULT_MODEL;
  const _0x29b57f = (Array.isArray(allowedModelIds) ? allowedModelIds : []).map(_0x28c5fc => String(_0x28c5fc || "").trim()).filter(Boolean);
  const _0x5719c8 = !_0x29b57f.length || _0x29b57f.some(_0x23faf => {
    const modelManifest = getModelManifest(_0x23faf);
    return modelManifest?.provider === "apimart" && !!modelManifest?.extensions?.dreaminaStyleVideo;
  });
  return [...(_0x5719c8 ? [renderNodeMenuItem({
    modelId: modelId,
    provider: "apimart",
    label: manifestVideoMenu?.label || "即梦视频",
    description: manifestVideoMenu?.subtitle || "",
    iconHtml: buildDreaminaVideoLogoHTML(20),
    active: isApimartDreaminaVideoModel(_0x513e6f, _0x464d2a),
    attrs: {
      "data-apimart-jimeng": "1"
    }
  })] : []), ...getApimartVideoModelMenuManifests().filter(_0x5301f8 => isAllowedVideoModel(_0x5301f8?.modelId, _0x29b57f)).map(_0xe8d6f4 => {
    const manifestVideoMenu2 = getManifestVideoMenu(_0xe8d6f4);
    return renderNodeMenuItem({
      modelId: _0xe8d6f4.modelId,
      provider: "apimart",
      label: _0xe8d6f4.displayName,
      description: manifestVideoMenu2?.disabledValue ? _0xe8d6f4.description || "" : manifestVideoMenu2?.subtitle || _0xe8d6f4.description || "",
      iconHtml: buildApimartVideoLogoHTML(20),
      vip: _0xe8d6f4.vip === true,
      attrs: {
        "data-apimart-video-model": "1"
      }
    }, {
      activeModel: _0x513e6f
    });
  })].join("");
}
export function buildMinimaxVideoMenuItemsHtml(_0x4015ca) {
  return getMinimaxVideoModelMenuManifests().map(_0x1ef8b8 => {
    const manifestVideoMenu = getManifestVideoMenu(_0x1ef8b8);
    return renderNodeMenuItem({
      modelId: _0x1ef8b8.modelId,
      provider: "minimax",
      label: manifestVideoMenu?.label || _0x1ef8b8.displayName,
      description: manifestVideoMenu?.subtitle || _0x1ef8b8.description || "",
      iconHtml: buildMinimaxVideoLogoHTML(20),
      badgeHtml: buildModelProviderProfileBadgesHtml(_0x1ef8b8)
    }, {
      activeModel: _0x4015ca
    });
  }).join("");
}
export function buildAgnesVideoMenuItemsHtml(_0x21b514) {
  return getAgnesVideoModelMenuManifests().map(_0x4becf8 => {
    const manifestVideoMenu = getManifestVideoMenu(_0x4becf8);
    return renderNodeMenuItem({
      modelId: _0x4becf8.modelId,
      provider: "agnes",
      label: manifestVideoMenu?.label || _0x4becf8.displayName,
      description: manifestVideoMenu?.subtitle || _0x4becf8.description || "",
      iconHtml: buildAgnesVideoLogoHTML(20),
      vip: _0x4becf8.vip === true,
      badgeHtml: buildModelProviderProfileBadgesHtml(_0x4becf8, {
        vip: _0x4becf8.vip === true
      })
    }, {
      activeModel: _0x21b514
    });
  }).join("");
}
export function buildBinghuoVideoMenuItemsHtml(_0xf86c8d) {
  return getBinghuoVideoModelMenuManifests().map(_0x363644 => {
    const manifestVideoMenu = getManifestVideoMenu(_0x363644);
    return renderNodeMenuItem({
      modelId: _0x363644.modelId,
      provider: "binghuo",
      label: manifestVideoMenu?.label || _0x363644.displayName,
      priceText: manifestVideoMenu?.priceText || "",
      description: manifestVideoMenu?.subtitle || _0x363644.description || "",
      iconHtml: buildBinghuoVideoLogoHTML(20),
      disabled: manifestVideoMenu?.disabled === true
    }, {
      activeModel: _0xf86c8d
    });
  }).join("");
}
export function buildDreaminaTaskModelMenuHtml(_0x4cae87, _0x1ae053, _0x3b9b82 = "dreamina", _0x53acad = {}) {
  const dreaminaStyleVideoProvider = resolveDreaminaStyleVideoProvider(_0x4cae87, _0x3b9b82);
  const dreaminaTaskModelMenuItems = getDreaminaTaskModelMenuItems(_0x1ae053, dreaminaStyleVideoProvider, _0x53acad);
  const _0x503d91 = dreaminaStyleVideoProvider === "apimart" ? buildApimartVideoLogoHTML(20) : dreaminaStyleVideoProvider === "volcengine" ? buildVolcengineVideoLogoHTML(20) : "<img src=\"images/jimeng.png\" class=\"node-menu-icon\" alt=\"dreamina\">";
  if (!dreaminaTaskModelMenuItems.length) {
    return renderNodeMenuItem({
      label: "智能多帧",
      description: "暂未开放模型切换",
      iconHtml: _0x503d91,
      disabled: true
    });
  }
  return dreaminaTaskModelMenuItems.map(_0xcf2a39 => renderNodeMenuItem({
    modelId: _0xcf2a39.model,
    provider: dreaminaStyleVideoProvider,
    label: _0xcf2a39.title,
    description: _0xcf2a39.subtitle,
    iconHtml: _0x503d91,
    active: _0x4cae87 === _0xcf2a39.model,
    attrs: {
      "data-dreamina-task-model": "1"
    }
  })).join("");
}
export function getRhV54FpsOptions() {
  return RH_V54_FPS_OPTIONS;
}
export function normalizeRhStandardFps(_0x42ad43) {
  const _0xba9f81 = Number(_0x42ad43);
  if (RH_STANDARD_FPS_OPTIONS.includes(_0xba9f81)) {
    return _0xba9f81;
  } else {
    return 24;
  }
}
export function normalizeRhV54Fps(_0x5ea08e) {
  const _0x425f9b = Number(_0x5ea08e);
  if (getRhV54FpsOptions().includes(_0x425f9b)) {
    return _0x425f9b;
  } else {
    return 24;
  }
}
export function normalizeRhVideoResolution(_0x307372) {
  const _0x4435a6 = Number(_0x307372);
  if (Number.isFinite(_0x4435a6)) {
    return Math.max(RH_MIN_VIDEO_RESOLUTION, Math.trunc(_0x4435a6));
  } else {
    return RH_MIN_VIDEO_RESOLUTION;
  }
}
export function arePlainObjectsEqual(_0x1ee908, _0x49d70b) {
  return JSON.stringify(_0x1ee908 || {}) === JSON.stringify(_0x49d70b || {});
}
