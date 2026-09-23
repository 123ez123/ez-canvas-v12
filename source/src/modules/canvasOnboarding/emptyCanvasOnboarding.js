import { API_CONFIG_CHANGED_EVENT, ensureConfig, getApiConfigSnapshot, isApiConfigLoaded } from "../../../api/configApi.js";
import { onLocaleChange, t } from "../../i18n/index.js";
import { openSettingsPanelToField } from "../settings/panelSettings.js";
export function hasConfiguredApi(_0x4ec3bb = {}) {
  return Object.values(_0x4ec3bb?.providers || {}).some(_0x9a599b => [_0x9a599b?.apiKey, _0x9a599b?.modelApiKey].some(_0xb57586 => typeof _0xb57586 === "string" && _0xb57586.trim().length > 0));
}
export function createCanvasOnboardingState() {
  let _0x203dae = null;
  let _0xc4adfa = false;
  let _0x245e55 = false;
  return {
    update(_0x3b1539, _0x59c710 = 0) {
      _0xc4adfa = hasConfiguredApi(_0x3b1539);
      if (_0x203dae === null) {
        _0x203dae = !_0xc4adfa;
      }
      if (!_0xc4adfa) {
        _0x203dae = true;
        _0x245e55 = false;
      }
      if (_0x203dae && _0xc4adfa && _0x59c710 > 0) {
        _0x245e55 = true;
      }
      return {
        visible: _0x203dae && !_0x245e55,
        configured: _0xc4adfa
      };
    },
    onNodesChanged(_0xa020fc) {
      if (_0x203dae && _0xc4adfa && _0xa020fc > 0) {
        _0x245e55 = true;
      }
      return {
        visible: _0x203dae === true && !_0x245e55,
        configured: _0xc4adfa
      };
    }
  };
}
export function initEmptyCanvasOnboarding({
  store: _0x1320ec
}) {
  const element_40ec62 = document.querySelector("#emptyHint .empty-hint-main");
  if (!element_40ec62 || element_40ec62.querySelector(".canvas-onboarding")) {
    return;
  }
  const element = document.createElement("div");
  element.className = "canvas-onboarding";
  element.hidden = true;
  element.setAttribute("role", "group");
  const element2 = document.createElement("button");
  element2.type = "button";
  element2.className = "canvas-onboarding-step canvas-onboarding-connect";
  const element3 = document.createElement("span");
  element3.className = "canvas-onboarding-divider";
  element3.setAttribute("aria-hidden", "true");
  const element4 = document.createElement("span");
  element4.className = "canvas-onboarding-step canvas-onboarding-create";
  element.append(element2, element3, element4);
  element_40ec62.prepend(element);
  const canvasOnboardingState = createCanvasOnboardingState();
  let _0x4a5a19 = {
    visible: false,
    configured: false
  };
  let _0x4b265 = false;
  function _0x2573cc(_0x37b129 = _0x4a5a19) {
    _0x4a5a19 = _0x37b129;
    element.hidden = !_0x37b129.visible;
    element.classList.toggle("is-configured", _0x37b129.configured);
    element.setAttribute("aria-label", t("emptyHint.onboarding.label"));
    element2.textContent = t(_0x37b129.configured ? "emptyHint.onboarding.connected" : "emptyHint.onboarding.connect");
    element2.disabled = _0x37b129.configured;
    element2.setAttribute("aria-current", _0x37b129.configured ? "false" : "step");
    element4.textContent = t("emptyHint.onboarding.create");
    element4.setAttribute("aria-current", _0x37b129.configured ? "step" : "false");
  }
  const _0x4d9864 = () => _0x1320ec.getStateRaw()._nodeCount || 0;
  const _0x42cf8f = () => {
    if (!_0x4b265 && isApiConfigLoaded()) {
      _0x2573cc(canvasOnboardingState.update(getApiConfigSnapshot(), _0x4d9864()));
    }
  };
  const _0x4b892c = _0x201dd6 => {
    if (_0x201dd6.detail?.reason === "save-pending") {
      return;
    }
    _0x42cf8f();
  };
  element2.addEventListener("click", event_15136d => {
    event_15136d.stopPropagation();
    openSettingsPanelToField({
      paneName: "api-input"
    });
  });
  element.addEventListener("dblclick", event_26c53d => event_26c53d.stopPropagation());
  window.addEventListener(API_CONFIG_CHANGED_EVENT, _0x4b892c);
  const _0x5808b2 = _0x1320ec.subscribeSelector(_0xc6ac60 => _0xc6ac60._nodeCount || 0, _0x27c279 => _0x2573cc(canvasOnboardingState.onNodesChanged(_0x27c279)));
  const _0x15a3bb = onLocaleChange(() => _0x2573cc());
  ensureConfig().then(_0x42cf8f).catch(() => {});
  return () => {
    _0x4b265 = true;
    window.removeEventListener(API_CONFIG_CHANGED_EVENT, _0x4b892c);
    _0x5808b2?.();
    _0x15a3bb();
    element.remove();
  };
}
