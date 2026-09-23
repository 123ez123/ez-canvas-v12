export function scrollAgentMessageListToEnd(_0x1c81a1) {
  scrollAgentMessageListTo(_0x1c81a1, _0x1c81a1?.scrollHeight || 0);
}
export function scrollAgentMessageListTo(_0x546be1, _0x3f8d11) {
  if (!_0x546be1) {
    return;
  }
  const scrollBehavior = _0x546be1.style?.scrollBehavior || "";
  if (_0x546be1.style) {
    _0x546be1.style.scrollBehavior = "auto";
  }
  _0x546be1.scrollTop = _0x3f8d11;
  if (!_0x546be1.style) {
    return;
  }
  if (scrollBehavior) {
    _0x546be1.style.scrollBehavior = scrollBehavior;
  } else if (typeof _0x546be1.style.removeProperty === "function") {
    _0x546be1.style.removeProperty("scroll-behavior");
  } else {
    _0x546be1.style.scrollBehavior = "";
  }
}
