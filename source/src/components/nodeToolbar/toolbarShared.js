import { t } from "../../i18n/index.js";
function toolbarText(_0x101b70, _0x1be8fb = {}) {
  return t("nodeToolbar.common." + _0x101b70, _0x1be8fb);
}
export function showDevToast(_0x14b7b1, _0x501380 = "") {
  document.querySelectorAll(".v2-dev-toast").forEach(_0x1e246c => _0x1e246c.remove());
  const element = document.createElement("div");
  element.className = "v2-dev-toast";
  if (_0x501380) {
    const element2 = document.createElement("div");
    element2.className = "v2-dev-toast-icon";
    element2.textContent = _0x501380;
    element.appendChild(element2);
  }
  const element2 = document.createElement("span");
  element2.className = "v2-dev-toast-text";
  element2.textContent = toolbarText("developmentSuffix", {
    text: _0x14b7b1
  });
  element.appendChild(element2);
  document.body.appendChild(element);
  element.offsetHeight;
  element.classList.add("is-visible");
  setTimeout(() => {
    element.classList.remove("is-visible");
    setTimeout(() => element.remove(), 300);
  }, 2000);
}
