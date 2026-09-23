const GENERATION_ERROR_ICON_MARKUP = "<svg width=\"24\" height=\"24\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\"><circle cx=\"12\" cy=\"12\" r=\"10\"></circle><line x1=\"12\" y1=\"8\" x2=\"12\" y2=\"12\"></line><line x1=\"12\" y1=\"16\" x2=\"12.01\" y2=\"16\"></line></svg>";
function normalizeText(_0x264a51) {
  return String(_0x264a51 ?? "").trim();
}
function escapeHtml(_0x405589) {
  return String(_0x405589 ?? "").replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;").replace(/"/g, "&quot;").replace(/'/g, "&#39;");
}
export function createGenerationErrorCard({
  errorMessage = "",
  title = "生成失败",
  className = "",
  documentObject = globalThis.document
} = {}) {
  const text = normalizeText(title) || "生成失败";
  const element = documentObject.createElement("div");
  element.className = ["gen-error-card", normalizeText(className)].filter(Boolean).join(" ");
  const element2 = documentObject.createElement("div");
  element2.className = "gen-error-card-icon";
  element2.innerHTML = GENERATION_ERROR_ICON_MARKUP;
  const element3 = documentObject.createElement("span");
  element3.className = "gen-error-card-title";
  element3.textContent = text;
  const element4 = documentObject.createElement("span");
  element4.className = "gen-error-card-detail";
  element4.textContent = String(errorMessage || text);
  element.appendChild(element2);
  element.appendChild(element3);
  element.appendChild(element4);
  return element;
}
export function renderGenerationErrorCardMarkup({
  errorMessage = "",
  title = "生成失败",
  className = "",
  role = ""
} = {}) {
  const text = normalizeText(title) || "生成失败";
  const _0x58d1f2 = String(errorMessage || text);
  const _0x31f48f = ["gen-error-card", normalizeText(className)].filter(Boolean).join(" ");
  const _0x240464 = normalizeText(role) ? " role=\"" + escapeHtml(role) + "\"" : "";
  return "<section class=\"" + escapeHtml(_0x31f48f) + "\"" + _0x240464 + ">\n    <span class=\"gen-error-card-icon\" aria-hidden=\"true\">" + GENERATION_ERROR_ICON_MARKUP + "</span>\n    <span class=\"gen-error-card-title\">" + escapeHtml(text) + "</span>\n    <span class=\"gen-error-card-detail\">" + escapeHtml(_0x58d1f2) + "</span>\n  </section>";
}
