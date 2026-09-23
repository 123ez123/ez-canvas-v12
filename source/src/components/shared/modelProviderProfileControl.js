import { buildModelProviderProfileSelectionPatch, getModelProviderProfileIds, getNextModelProviderProfileId, resolveReadyModelProviderProfileId, resolveModelProviderProfileId } from "../../modules/modelProviderProfileSelection.js";
import { getModelProviderProfile } from "../../modules/modelProviderProfiles.js";
import { RUNNINGHUB_DOMESTIC_PROFILE_ID, RUNNINGHUB_INTERNATIONAL_PROFILE_ID } from "../../modules/runningHubProviderProfiles.js";
import { API_CONFIG_CHANGED_EVENT } from "../../../api/configApi.js";
import { ensureModelGenerationReadiness, getModelGenerationReadiness } from "../../services/modelGenerationReadiness.js";
import { getModelManifest } from "../../manifests/index.js";
import { showProviderApiKeyMissingToast } from "../../modules/providerApiKeyMissingToast.js";
import { escapeNodeMenuHtml } from "./nodeModelMenu.js";
export function getModelProviderProfileShortLabel(_0x136c71) {
  const _0x52b88b = String(_0x136c71 || "").trim();
  const modelProviderProfile = getModelProviderProfile(_0x52b88b);
  return String(modelProviderProfile?.shortLabel || "").trim() || _0x52b88b;
}
export function getModelProviderProfileStyleId(_0x20f5bc) {
  const _0x4a11e7 = String(_0x20f5bc || "").trim();
  const region = getModelProviderProfile(_0x4a11e7)?.region;
  if (region === "domestic") {
    return RUNNINGHUB_DOMESTIC_PROFILE_ID;
  }
  if (region === "international") {
    return RUNNINGHUB_INTERNATIONAL_PROFILE_ID;
  }
  return _0x4a11e7;
}
export function buildModelProviderProfileBadgesHtml(_0x1eeae, {
  vip = false
} = {}) {
  const modelProviderProfileIds = getModelProviderProfileIds(_0x1eeae);
  if (!modelProviderProfileIds.length && !vip) {
    return "";
  }
  const _0x16682e = modelProviderProfileIds.map(_0x21fcc1 => {
    const modelProviderProfile = getModelProviderProfile(_0x21fcc1);
    const _0xc697ba = modelProviderProfile?.region ? modelProviderProfile.region === "international" : _0x21fcc1.endsWith("-international");
    const _0x5642f9 = _0xc697ba ? "model-provider-profile-badge--international" : "model-provider-profile-badge--domestic";
    return "<span class=\"floating-menu-badge floating-menu-badge-inline model-provider-profile-badge " + _0x5642f9 + "\">" + escapeNodeMenuHtml(getModelProviderProfileShortLabel(_0x21fcc1)) + "</span>";
  }).join("");
  const _0x1344f1 = vip ? "<span class=\"floating-menu-badge floating-menu-badge-inline floating-menu-badge-warning\">VIP</span>" : "";
  return "<span class=\"model-provider-profile-badges\">" + _0x16682e + _0x1344f1 + "</span>";
}
function getProviderProfileAdapterType(_0x4c1526) {
  if (getModelManifest(_0x4c1526)?.adapterType === "workflow") {
    return "workflow";
  } else {
    return "modelApi";
  }
}
export function getModelProviderProfileReadiness(_0x52d894, _0x2b5059) {
  return getModelGenerationReadiness({
    modelId: _0x52d894,
    providerProfileId: _0x2b5059,
    adapterType: getProviderProfileAdapterType(_0x52d894)
  });
}
function ensureProfileReadiness(_0x251617, _0x3bb7ec) {
  return ensureModelGenerationReadiness({
    modelId: _0x251617,
    providerProfileId: _0x3bb7ec,
    adapterType: getProviderProfileAdapterType(_0x251617)
  });
}
function readinessToAvailability(_0x353b70) {
  if (_0x353b70?.status === "loading") {
    return null;
  }
  return _0x353b70?.ready === true;
}
export function resolveConfiguredModelProviderProfileId(_0x19e189 = {}, _0x8c670c = getModelProviderProfileReadiness) {
  const modelProviderProfileId = resolveModelProviderProfileId(_0x19e189);
  return resolveReadyModelProviderProfileId(_0x19e189?.model, modelProviderProfileId, _0x440682 => readinessToAvailability(_0x8c670c(_0x19e189?.model, _0x440682)));
}
export function getProfileSwitchConfigurationMessage(_0x4dc404, _0x355c5d = "") {
  const modelProviderProfile = getModelProviderProfile(_0x4dc404);
  const _0x2047f4 = String(modelProviderProfile?.switchLabel || "").trim() || getModelProviderProfileShortLabel(_0x4dc404) + "线路";
  const _0x5bc03f = getProviderProfileAdapterType(_0x355c5d) === "workflow" ? "工作流 API Key" : String(modelProviderProfile?.credentialLabel || "模型 API Key").trim();
  const _0x6b610e = /^[A-Za-z]/.test(_0x5bc03f) ? " " : "";
  return "切换到 " + _0x2047f4 + "需配置" + _0x6b610e + _0x5bc03f;
}
function showProfileConfigurationRequired(_0x335fd0, _0x3da651, _0x1db853) {
  const providerProfileAdapterType = getProviderProfileAdapterType(_0x1db853);
  showProviderApiKeyMissingToast(getProfileSwitchConfigurationMessage(_0x3da651, _0x1db853), {
    providerId: _0x3da651,
    fieldIds: _0x335fd0?.fieldIds,
    keyType: providerProfileAdapterType === "workflow" ? "workflow" : "modelApi",
    adapterType: providerProfileAdapterType,
    model: _0x1db853
  });
}
export async function requestModelProviderProfileSelection({
  nodeData = {},
  targetProfileId: _0x3bf34a,
  getProfileReadiness = getModelProviderProfileReadiness,
  ensureProfileReady = ensureProfileReadiness,
  onChange: _0x21961c,
  onUnavailable = showProfileConfigurationRequired
} = {}) {
  const _0x451d6c = String(nodeData?.model || "").trim();
  const _0x33380c = String(_0x3bf34a || "").trim();
  if (!_0x451d6c || !_0x33380c) {
    return {
      changed: false,
      readiness: null
    };
  }
  let profileReadiness = getProfileReadiness(_0x451d6c, _0x33380c);
  if (profileReadiness?.status === "loading") {
    profileReadiness = await ensureProfileReady(_0x451d6c, _0x33380c).catch(() => profileReadiness);
  }
  if (!profileReadiness?.ready) {
    onUnavailable?.(profileReadiness, _0x33380c, _0x451d6c);
    return {
      changed: false,
      readiness: profileReadiness
    };
  }
  const modelProviderProfileSelectionPatch = buildModelProviderProfileSelectionPatch(nodeData, _0x451d6c, _0x33380c);
  _0x21961c?.(modelProviderProfileSelectionPatch);
  return {
    changed: true,
    readiness: profileReadiness,
    patch: modelProviderProfileSelectionPatch
  };
}
export function createModelProviderProfileControl({
  panel: element_4eee60,
  getNodeData: _0x3e9993,
  onChange: _0xab0754,
  getProfileReadiness = getModelProviderProfileReadiness,
  ensureProfileReady = ensureProfileReadiness,
  onUnavailable = showProfileConfigurationRequired
} = {}) {
  let _0x2b1158 = null;
  let _0x5c40b1 = null;
  const _0x17b204 = () => {
    if (!element_4eee60) {
      return null;
    }
    if (_0x2b1158?.parentNode === element_4eee60) {
      return _0x2b1158;
    }
    const _0x46dd90 = element_4eee60.querySelector?.(".model-provider-profile-toggle");
    if (_0x46dd90) {
      _0x2b1158 = _0x46dd90;
      return _0x2b1158;
    }
    const element_3242b1 = element_4eee60.ownerDocument?.createElement?.("button");
    if (!element_3242b1) {
      return null;
    }
    element_3242b1.type = "button";
    element_3242b1.className = "model-provider-profile-toggle";
    element_3242b1.addEventListener("pointerdown", event_461f79 => {
      event_461f79.preventDefault();
      event_461f79.stopPropagation();
    });
    element_3242b1.addEventListener("click", event_82572 => {
      event_82572.preventDefault();
      event_82572.stopPropagation();
      const _0x79b291 = _0x3e9993?.() || {};
      const nextModelProviderProfileId = getNextModelProviderProfileId(_0x79b291);
      if (!nextModelProviderProfileId) {
        return;
      }
      requestModelProviderProfileSelection({
        nodeData: _0x79b291,
        targetProfileId: nextModelProviderProfileId,
        getProfileReadiness: getProfileReadiness,
        ensureProfileReady: ensureProfileReady,
        onChange: _0xab0754,
        onUnavailable: onUnavailable
      });
    });
    element_4eee60.appendChild(element_3242b1);
    _0x2b1158 = element_3242b1;
    return _0x2b1158;
  };
  const _0x4915a4 = () => {
    if (!element_4eee60) {
      return;
    }
    const _0x762804 = _0x3e9993?.() || {};
    const modelProviderProfileIds = getModelProviderProfileIds(_0x762804?.model);
    const _0x11e6ec = modelProviderProfileIds.length > 1;
    element_4eee60.classList?.toggle("has-model-provider-profile-toggle", _0x11e6ec);
    if (!_0x11e6ec) {
      _0x2b1158?.classList?.add("is-hidden");
      return;
    }
    const element_77fd68 = _0x17b204();
    if (!element_77fd68) {
      return;
    }
    const modelProviderProfileId = resolveModelProviderProfileId(_0x762804);
    const configuredModelProviderProfileId = resolveConfiguredModelProviderProfileId(_0x762804, getProfileReadiness);
    let _0x59b888 = _0x762804;
    if (configuredModelProviderProfileId && configuredModelProviderProfileId !== modelProviderProfileId) {
      const modelProviderProfileSelectionPatch = buildModelProviderProfileSelectionPatch(_0x762804, _0x762804?.model, configuredModelProviderProfileId);
      _0xab0754?.(modelProviderProfileSelectionPatch);
      _0x59b888 = {
        ..._0x762804,
        ...modelProviderProfileSelectionPatch
      };
    }
    const nextModelProviderProfileId = getNextModelProviderProfileId(_0x59b888);
    const modelProviderProfileShortLabel = getModelProviderProfileShortLabel(configuredModelProviderProfileId);
    const modelProviderProfileShortLabel2 = getModelProviderProfileShortLabel(nextModelProviderProfileId);
    const profileReadiness = getProfileReadiness(_0x59b888?.model, nextModelProviderProfileId);
    const _0x529e3a = readinessToAvailability(profileReadiness) === false;
    element_77fd68.classList.remove("is-hidden");
    if (!_0x5c40b1 || _0x5c40b1.parentNode !== element_77fd68) {
      _0x5c40b1 = element_4eee60.ownerDocument.createElement("span");
      _0x5c40b1.className = "button-press-label";
      element_77fd68.textContent = "";
      element_77fd68.appendChild(_0x5c40b1);
    }
    _0x5c40b1.textContent = modelProviderProfileShortLabel;
    element_77fd68.dataset.providerProfileId = getModelProviderProfileStyleId(configuredModelProviderProfileId);
    element_77fd68.dataset.providerProfileValue = configuredModelProviderProfileId;
    element_77fd68.title = _0x529e3a ? getProfileSwitchConfigurationMessage(nextModelProviderProfileId, _0x59b888?.model) : "当前" + modelProviderProfileShortLabel + "线路，点击切换到" + modelProviderProfileShortLabel2;
    element_77fd68.setAttribute("aria-label", element_77fd68.title);
  };
  const _0x155d6d = () => {
    globalThis.window?.removeEventListener?.(API_CONFIG_CHANGED_EVENT, _0x4915a4);
    element_4eee60?.classList?.remove("has-model-provider-profile-toggle");
    _0x2b1158?.remove?.();
    _0x2b1158 = null;
    _0x5c40b1 = null;
  };
  _0x4915a4();
  globalThis.window?.addEventListener?.(API_CONFIG_CHANGED_EVENT, _0x4915a4);
  return {
    sync: _0x4915a4,
    remove: _0x155d6d
  };
}
