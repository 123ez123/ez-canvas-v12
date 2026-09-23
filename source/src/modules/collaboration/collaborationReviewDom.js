export function reviewElement(_0x49bda7, _0x5831ca = "", _0xad5e2f = "") {
  const element = document.createElement(_0x49bda7);
  element.className = _0x5831ca;
  element.textContent = _0xad5e2f;
  if (_0x49bda7 === "button") {
    element.type = "button";
  }
  return element;
}
export function reviewTime(_0x3dcf0e) {
  return new Date(_0x3dcf0e * 1000).toLocaleString([], {
    month: "numeric",
    day: "numeric",
    hour: "2-digit",
    minute: "2-digit"
  });
}
