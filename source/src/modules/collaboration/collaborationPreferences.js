const KEY = "v2-collaboration-offscreen-members";
const ATTENTION_KEY = "v2-collaboration-host-attention";
const listeners = new Set();
let memoryValue = true;
let attentionValue = true;
export function readHostAttention() {
  try {
    if (globalThis.localStorage) {
      attentionValue = globalThis.localStorage.getItem(ATTENTION_KEY) !== "off";
    }
  } catch {}
  return attentionValue;
}
export function bindHostAttentionSettings(element_32c7f6) {
  if (!element_32c7f6 || element_32c7f6.dataset.collaborationBound) {
    return;
  }
  element_32c7f6.dataset.collaborationBound = "true";
  const _0x411211 = [...element_32c7f6.querySelectorAll("[data-host-attention]")];
  const _0x34a2d5 = () => _0x411211.forEach(element_54cd2d => {
    const _0x4e1ac0 = element_54cd2d.dataset.hostAttention === "on" === readHostAttention();
    element_54cd2d.classList.toggle("active", _0x4e1ac0);
    element_54cd2d.setAttribute("aria-pressed", String(_0x4e1ac0));
  });
  _0x411211.forEach(element_12cf99 => element_12cf99.addEventListener("click", () => {
    attentionValue = element_12cf99.dataset.hostAttention === "on";
    try {
      globalThis.localStorage?.setItem(ATTENTION_KEY, attentionValue ? "on" : "off");
    } catch {}
    _0x34a2d5();
  }));
  _0x34a2d5();
}
export function readOffscreenMembers() {
  try {
    if (globalThis.localStorage) {
      memoryValue = globalThis.localStorage.getItem(KEY) !== "off";
    }
  } catch {}
  return memoryValue;
}
export function setOffscreenMembers(_0x22360a) {
  memoryValue = !!_0x22360a;
  try {
    globalThis.localStorage?.setItem(KEY, _0x22360a ? "on" : "off");
  } catch {}
  for (const _0x10f038 of listeners) {
    _0x10f038(!!_0x22360a);
  }
}
export function subscribeCollaborationPreferences(_0x47b20d) {
  listeners.add(_0x47b20d);
  return () => listeners.delete(_0x47b20d);
}
export function bindCollaborationSettings(element_5e159a) {
  if (!element_5e159a || element_5e159a.dataset.collaborationBound) {
    return;
  }
  element_5e159a.dataset.collaborationBound = "true";
  const _0x520840 = [...element_5e159a.querySelectorAll("[data-offscreen-members]")];
  const _0x13a668 = () => _0x520840.forEach(element_43956a => {
    const _0x23f260 = element_43956a.dataset.offscreenMembers === "on" === readOffscreenMembers();
    element_43956a.classList.toggle("active", _0x23f260);
    element_43956a.setAttribute("aria-pressed", String(_0x23f260));
  });
  _0x520840.forEach(element_19d1a6 => element_19d1a6.addEventListener("click", () => {
    setOffscreenMembers(element_19d1a6.dataset.offscreenMembers === "on");
    _0x13a668();
  }));
  _0x13a668();
}