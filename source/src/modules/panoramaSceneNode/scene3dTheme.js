import * as ThreeRuntime from "./threeRuntime.js";
import { normalizePathToLocalUrl } from "../../services/mediaRatioService.js";
function resolveColorValue(_0x28be43, _0x1b3ea5 = new Set()) {
  const _0x174d84 = String(_0x28be43 || "").trim();
  if (!_0x174d84) {
    return "";
  }
  const _0x36f88d = /^var\(\s*(--[A-Za-z0-9_-]+)\s*(?:,\s*([^)]+?)\s*)?\)$/.exec(_0x174d84);
  if (!_0x36f88d) {
    return _0x174d84;
  }
  const _0x555c41 = _0x36f88d[1];
  const _0x30c9b8 = (_0x36f88d[2] || "").trim();
  if (_0x1b3ea5.has(_0x555c41)) {
    return _0x30c9b8;
  }
  _0x1b3ea5.add(_0x555c41);
  const cssVarValue = resolveCssVarValue(_0x555c41, _0x1b3ea5);
  return cssVarValue || _0x30c9b8;
}
function resolveCssVarValue(_0x152da8, _0x2d17f5 = new Set()) {
  if (typeof window === "undefined" || !window.getComputedStyle) {
    return "";
  }
  const _0x4f092f = window.getComputedStyle(document.documentElement).getPropertyValue(_0x152da8).trim();
  if (!_0x4f092f) {
    return "";
  }
  return resolveColorValue(_0x4f092f, _0x2d17f5);
}
function cssColorValue(_0x3aed4b, _0x2635af) {
  const cssVarValue = resolveCssVarValue(_0x3aed4b);
  if (cssVarValue) {
    return cssVarValue;
  }
  if (typeof _0x2635af === "string" && _0x2635af.trim().startsWith("--")) {
    return resolveCssVarValue(_0x2635af.trim()) || "";
  }
  return resolveColorValue(_0x2635af);
}
function resolveSelectionAccentColor() {
  return resolveThemeColor("--blue", "--blue");
}
export function resolveThemeColor(_0x480023, _0x447476) {
  try {
    const _0x1231d0 = cssColorValue(_0x480023, _0x447476);
    if (_0x1231d0) {
      return new ThreeRuntime.Color(_0x1231d0);
    } else {
      return new ThreeRuntime.Color();
    }
  } catch {
    return new ThreeRuntime.Color();
  }
}
export function resolveThemeColorValue(_0x4a91c4, _0x586e9e) {
  return cssColorValue(_0x4a91c4, _0x586e9e);
}
export function clamp01(_0x3c0403) {
  return Math.max(0, Math.min(1, Number(_0x3c0403) || 0));
}
export function normalizePanoramaTextureUrl(_0x4762cc, _0x185200) {
  const _0x3b0914 = String(_0x4762cc || "").trim();
  const _0x2b011 = String(_0x185200 || "").trim();
  const _0x25fb17 = _0x3b0914 || _0x2b011;
  if (!_0x25fb17) {
    return "";
  }
  const _0x2b6727 = _0x25fb17.replace(/\\/g, "/");
  const pathToLocalUrl = normalizePathToLocalUrl(_0x2b6727);
  if (/^(data:|blob:)/i.test(pathToLocalUrl)) {
    return pathToLocalUrl;
  }
  try {
    return encodeURI(decodeURI(pathToLocalUrl));
  } catch {
    try {
      return encodeURI(pathToLocalUrl);
    } catch {
      return pathToLocalUrl;
    }
  }
}
export function applySelectionEmphasis(_0x3b4506, _0x170b57, _0x592e8e = 0.2) {
  if (!_0x3b4506 || !("emissive" in _0x3b4506) || !_0x3b4506.emissive?.isColor) {
    return;
  }
  _0x3b4506.emissive.copy(resolveSelectionAccentColor());
  _0x3b4506.emissiveIntensity = _0x170b57 ? _0x592e8e : 0;
}
export function createSelectionRing(_0x42a6cc) {
  const _0x4f8a66 = _0x42a6cc?.isColor ? _0x42a6cc.clone() : new ThreeRuntime.Color(_0x42a6cc || resolveSelectionAccentColor());
  const group = new ThreeRuntime.Group();
  const _0x554a81 = _0x500c29 => new ThreeRuntime.MeshBasicMaterial({
    color: _0x4f8a66.clone(),
    transparent: true,
    opacity: _0x500c29,
    side: ThreeRuntime.DoubleSide,
    depthWrite: false,
    depthTest: false,
    toneMapped: false
  });
  const mesh = new ThreeRuntime.Mesh(new ThreeRuntime.CircleGeometry(0.62, 40), _0x554a81(0.12));
  mesh.rotation.x = -Math.PI / 2;
  mesh.position.y = 0.016;
  group.add(mesh);
  const mesh2 = new ThreeRuntime.Mesh(new ThreeRuntime.RingGeometry(0.5, 0.62, 40), _0x554a81(0.38));
  mesh2.rotation.x = -Math.PI / 2;
  mesh2.position.y = 0.02;
  group.add(mesh2);
  const mesh3 = new ThreeRuntime.Mesh(new ThreeRuntime.RingGeometry(0.28, 0.38, 40), _0x554a81(0.98));
  mesh3.rotation.x = -Math.PI / 2;
  mesh3.position.y = 0.024;
  group.add(mesh3);
  group.visible = false;
  return group;
}
