import { getMediaElementCurrentSource } from "../services/desktopMediaBlobSource.js";
export function resolveNodeVideoElement(element_521b27, _0x1b010a = 0) {
  if (!element_521b27) {
    return null;
  }
  const _0x48d089 = Array.from(element_521b27.querySelectorAll("video"));
  const _0x567373 = Math.max(0, Math.trunc(Number(_0x1b010a) || 0));
  let _0x460e06 = null;
  let _0x3cb6f7 = null;
  let _0x51cdf9 = null;
  for (const element_5e9943 of _0x48d089) {
    if (!element_5e9943) {
      continue;
    }
    const _0x4122b6 = Number(element_5e9943.dataset?.idx);
    const isFinite = element_5e9943.classList?.contains?.("video-player") === true || Number.isFinite(_0x4122b6) && _0x4122b6 === _0x567373;
    const mediaElementCurrentSource = getMediaElementCurrentSource(element_5e9943);
    if (isFinite && !_0x51cdf9) {
      _0x51cdf9 = element_5e9943;
    }
    if (mediaElementCurrentSource && (!_0x3cb6f7 || isFinite)) {
      _0x3cb6f7 = element_5e9943;
    }
    const computedStyle = window.getComputedStyle(element_5e9943);
    if (computedStyle.display === "none" || computedStyle.visibility === "hidden") {
      continue;
    }
    const _0x8b980d = Number(computedStyle.opacity);
    if (Number.isFinite(_0x8b980d) && _0x8b980d <= 0) {
      continue;
    }
    const boundingClientRect = element_5e9943.getBoundingClientRect();
    if (!boundingClientRect.width || !boundingClientRect.height) {
      continue;
    }
    if (!_0x460e06) {
      _0x460e06 = element_5e9943;
    }
    if (mediaElementCurrentSource) {
      return element_5e9943;
    }
  }
  return _0x3cb6f7 || _0x51cdf9 || _0x460e06 || _0x48d089[0] || null;
}
