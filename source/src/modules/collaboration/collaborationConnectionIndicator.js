export function connectionQuality(response_3ee0d1) {
  if (!response_3ee0d1) {
    return {
      level: "inactive",
      label: "未协作",
      value: ""
    };
  }
  if (response_3ee0d1.status === "offline" || response_3ee0d1.presenceStatus === "offline") {
    return {
      level: "offline",
      label: "协作连接中断",
      value: "断线"
    };
  }
  if (response_3ee0d1.status === "blocked") {
    return {
      level: "offline",
      label: "协作已暂停",
      value: "暂停"
    };
  }
  if (!Number.isFinite(response_3ee0d1.latencyMs)) {
    return {
      level: "connecting",
      label: "协作连接中，正在测量延迟",
      value: "…"
    };
  }
  const _0x59754b = Math.max(0, Math.round(response_3ee0d1.latencyMs));
  const _0x5ba823 = _0x59754b < 100 ? "good" : _0x59754b < 250 ? "fair" : "poor";
  return {
    level: _0x5ba823,
    label: "协作中，延迟 " + _0x59754b + " ms，" + (_0x5ba823 === "good" ? "良好" : _0x5ba823 === "fair" ? "一般" : "较高"),
    value: _0x59754b + " ms"
  };
}
export function createCollaborationConnectionIndicator(_0x1d771d = document) {
  const element = _0x1d771d.createElement("span");
  element.className = "collaboration-connection";
  element.setAttribute("role", "img");
  const element2 = _0x1d771d.createElement("span");
  element2.className = "collaboration-signal";
  element2.setAttribute("aria-hidden", "true");
  for (let _0x30e59c = 0; _0x30e59c < 3; _0x30e59c++) {
    element2.append(_0x1d771d.createElement("i"));
  }
  const element3 = _0x1d771d.createElement("span");
  element3.className = "collaboration-latency";
  element.append(element2, element3);
  return {
    element: element,
    update(_0x2056d6) {
      const _0x43c221 = connectionQuality(_0x2056d6);
      element.hidden = !_0x2056d6;
      element.dataset.quality = _0x43c221.level;
      element.setAttribute("aria-label", _0x43c221.label);
      element.title = _0x43c221.label;
      if (element3.textContent !== _0x43c221.value) {
        element3.textContent = _0x43c221.value;
      }
    }
  };
}
