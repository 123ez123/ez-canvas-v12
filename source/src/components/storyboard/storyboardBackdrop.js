export function createStoryboardBackdropImage(_0x6c78a3) {
  if (!_0x6c78a3) {
    return null;
  }
  const element = document.createElement("img");
  element.className = "storyboard-source-backdrop";
  element.setAttribute("src", _0x6c78a3);
  element.setAttribute("aria-hidden", "true");
  element.decoding = "async";
  element.loading = "eager";
  Object.assign(element.style, {
    position: "absolute",
    inset: "0",
    width: "100%",
    height: "100%",
    objectFit: "fill",
    opacity: "1",
    pointerEvents: "none",
    zIndex: "0"
  });
  return element;
}
export function syncStoryboardBackdropImage({
  container: element_52cc4e,
  grid: _0x4e47b6,
  backdropEl: _0x45e064,
  nextUrl: _0x1d326f
} = {}) {
  if (!element_52cc4e) {
    return _0x45e064 || null;
  }
  let element_5f08a3 = _0x45e064 || element_52cc4e.querySelector?.(".storyboard-source-backdrop") || null;
  if (!_0x1d326f) {
    element_5f08a3?.remove?.();
    return null;
  }
  if (!element_5f08a3) {
    element_5f08a3 = createStoryboardBackdropImage(_0x1d326f);
    const _0x4a8774 = _0x4e47b6 && _0x4e47b6.parentNode === element_52cc4e ? _0x4e47b6 : element_52cc4e.firstElementChild || null;
    if (typeof element_52cc4e.insertBefore === "function" && _0x4a8774) {
      element_52cc4e.insertBefore(element_5f08a3, _0x4a8774);
    } else {
      element_52cc4e.appendChild(element_5f08a3);
    }
  } else if (element_5f08a3.getAttribute("src") !== _0x1d326f) {
    element_5f08a3.setAttribute("src", _0x1d326f);
  }
  return element_5f08a3;
}
