import { t } from "../i18n/index.js";
export const GENERATE_ICON_HTML = "<svg width=\"14\" height=\"14\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\"><line x1=\"12\" y1=\"19\" x2=\"12\" y2=\"5\"></line><polyline points=\"5 12 12 5 19 12\"></polyline></svg>";
export const GENERATE_LOADING_ICON_HTML = "<svg width=\"14\" height=\"14\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" style=\"animation:spin 1s linear infinite\"><path d=\"M21 12a9 9 0 1 1-6.219-8.56\"></path></svg>";
export const GENERATE_CANCEL_ICON_HTML = "<span class=\"v2-task-cancel-icon\" aria-hidden=\"true\"><svg width=\"14\" height=\"14\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\"><line x1=\"9\" y1=\"9\" x2=\"15\" y2=\"15\"></line><line x1=\"15\" y1=\"9\" x2=\"9\" y2=\"15\"></line></svg><span class=\"v2-task-cancel-spin\"><svg width=\"14\" height=\"14\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\"><path d=\"M21 12a9 9 0 1 1-6.219-8.56\"></path></svg></span></span>";
function setGenerateButtonIcon(_0x45ef56, _0x2439f6) {
  if (_0x45ef56.innerHTML !== _0x2439f6) {
    _0x45ef56.innerHTML = _0x2439f6;
  }
}
function generateButtonText(_0x1b42f0, _0x4014ee = {}) {
  return t("previewGenerateButton." + _0x1b42f0, _0x4014ee);
}
function normalizeTitle(_0x56de71) {
  const buttonText = generateButtonText("generate");
  return String(_0x56de71 || buttonText).trim() || buttonText;
}
function applyTooltip(_0x587bb8, _0x398391) {
  if (!_0x587bb8?.dataset) {
    return;
  }
  const _0x567c8d = String(_0x398391 || "").trim();
  if (_0x567c8d) {
    _0x587bb8.dataset.tooltip = _0x567c8d;
  } else {
    delete _0x587bb8.dataset.tooltip;
  }
}
export function setGenerateButtonLoadingUi(element_37dbb4, {
  title = generateButtonText("generate"),
  tooltip = "",
  disabled = true,
  ariaLabel = ""
} = {}) {
  if (!element_37dbb4) {
    return;
  }
  element_37dbb4.disabled = disabled === true;
  if (element_37dbb4.style) {
    element_37dbb4.style.color = "";
  }
  element_37dbb4.classList?.remove?.("is-rh-busy", "is-task-cancel");
  applyTooltip(element_37dbb4, tooltip);
  const title2 = normalizeTitle(ariaLabel || title);
  element_37dbb4.setAttribute?.("aria-label", title2);
  element_37dbb4.title = normalizeTitle(title);
  setGenerateButtonIcon(element_37dbb4, GENERATE_LOADING_ICON_HTML);
}
export function setGenerateButtonCancellableUi(element_5268eb, {
  title = generateButtonText("clickCancelTask"),
  tooltip = generateButtonText("clickCancelTask"),
  ariaLabel = generateButtonText("cancelGenerate"),
  color = "var(--white)",
  busy = false
} = {}) {
  if (!element_5268eb) {
    return;
  }
  element_5268eb.disabled = false;
  if (element_5268eb.style) {
    element_5268eb.style.color = color;
  }
  element_5268eb.classList?.toggle?.("is-rh-busy", busy === true);
  element_5268eb.classList?.add?.("is-task-cancel");
  applyTooltip(element_5268eb, tooltip);
  element_5268eb.setAttribute?.("aria-label", String(ariaLabel || generateButtonText("cancelGenerate")));
  element_5268eb.title = String(title || generateButtonText("clickCancelTask"));
  setGenerateButtonIcon(element_5268eb, GENERATE_CANCEL_ICON_HTML);
}
export function resetGenerateButtonIdleUi(element_5e4867, _0x4be700 = generateButtonText("generate")) {
  if (!element_5e4867) {
    return;
  }
  element_5e4867.disabled = false;
  if (element_5e4867.style) {
    element_5e4867.style.color = "";
  }
  element_5e4867.classList?.remove?.("is-rh-busy", "is-task-cancel");
  applyTooltip(element_5e4867, "");
  element_5e4867.setAttribute?.("aria-label", normalizeTitle(_0x4be700));
  element_5e4867.title = normalizeTitle(_0x4be700);
  setGenerateButtonIcon(element_5e4867, GENERATE_ICON_HTML);
}
export function setPreviewGenerateButtonLoading(_0x345cc2) {
  setGenerateButtonLoadingUi(_0x345cc2);
}
export function resetPreviewGenerateButton(_0x260de1, _0x1a2927 = generateButtonText("generate")) {
  resetGenerateButtonIdleUi(_0x260de1, _0x1a2927);
}
export function createPreviewGenerateButtonCallbacks(_0x456b02, _0x3e2866 = generateButtonText("generate")) {
  return {
    onStart() {
      setPreviewGenerateButtonLoading(_0x456b02?.btnEl);
    },
    onStop() {
      resetPreviewGenerateButton(_0x456b02?.btnEl, _0x3e2866);
      _0x456b02?._updateSubmitButtonState?.();
    }
  };
}
