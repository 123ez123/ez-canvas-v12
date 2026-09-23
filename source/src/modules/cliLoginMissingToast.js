import { openSettingsPanelToField } from "./settings/panelSettings.js";
const CLI_LOGIN_ACTION_LABEL = "去设置";
const CLI_LOGIN_SETTINGS_TARGETS = Object.freeze({
  dreamina: Object.freeze({
    paneName: "cli-login",
    fieldIds: Object.freeze(["btnDreaminaAuth", "dreaminaSettingsCard"])
  }),
  codex: Object.freeze({
    paneName: "cli-login",
    fieldIds: Object.freeze(["btnCodexCliLogin", "codexCliSettingsCard"])
  })
});
function normalizeProviderId(_0x816138) {
  return String(_0x816138 || "").trim().toLowerCase();
}
export function openCliLoginSettings(_0x4ca50e = {}) {
  const providerId = normalizeProviderId(_0x4ca50e.providerId || _0x4ca50e.provider);
  const _0x4f0dac = CLI_LOGIN_SETTINGS_TARGETS[providerId];
  const fieldIds = Array.isArray(_0x4ca50e.fieldIds) ? _0x4ca50e.fieldIds : _0x4f0dac?.fieldIds || [];
  return openSettingsPanelToField({
    paneName: _0x4ca50e.paneName || _0x4f0dac?.paneName || "cli-login",
    fieldIds: fieldIds,
    select: false,
    highlight: true
  });
}
export function showCliLoginMissingToast(_0x4640f2, _0x54358c = {}) {
  const _0x139dba = String(_0x4640f2 || "").trim() || "请先完成 CLI 登录";
  const _0x391a01 = () => openCliLoginSettings(_0x54358c);
  const showToast = globalThis.window?.showToast;
  if (typeof showToast !== "function") {
    _0x391a01();
    return true;
  }
  showToast(_0x139dba, _0x54358c.type || "warn", _0x54358c.duration, {
    actionLabel: _0x54358c.actionLabel || CLI_LOGIN_ACTION_LABEL,
    onAction: _0x391a01
  });
  return true;
}
