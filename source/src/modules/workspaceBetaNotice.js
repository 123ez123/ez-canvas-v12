function hasSeenWorkspaceBetaNotice(_0x217ae7, _0x5e7031) {
  try {
    return _0x217ae7?.localStorage?.getItem?.(_0x5e7031) === "1";
  } catch {
    return false;
  }
}
function markWorkspaceBetaNoticeSeen(_0x2aec45, _0x2ba45b) {
  try {
    _0x2aec45?.localStorage?.setItem?.(_0x2ba45b, "1");
    return true;
  } catch {
    return false;
  }
}
export function hasSeenBetaNotice({
  windowObject = globalThis.window,
  storageKey = ""
} = {}) {
  return hasSeenWorkspaceBetaNotice(windowObject, storageKey);
}
export function markBetaNoticeSeen({
  windowObject = globalThis.window,
  storageKey = ""
} = {}) {
  return markWorkspaceBetaNoticeSeen(windowObject, storageKey);
}
export function showWorkspaceBetaNotice({
  documentObject = globalThis.document,
  windowObject = globalThis.window,
  storageKey = "",
  title = "",
  message = ""
} = {}) {
  if (!documentObject?.body) {
    return false;
  }
  if (hasSeenWorkspaceBetaNotice(windowObject, storageKey)) {
    return false;
  }
  markWorkspaceBetaNoticeSeen(windowObject, storageKey);
  const _0xdbeca7 = "story-beta-notice-overlay";
  const elementById = documentObject.getElementById(_0xdbeca7);
  if (typeof elementById?._workspaceNoticeClose === "function") {
    elementById._workspaceNoticeClose();
  } else {
    elementById?.remove();
  }
  const element = documentObject.createElement("div");
  element.id = _0xdbeca7;
  element.className = "custom-confirm-overlay";
  element.dataset.workspaceModeNotice = "1";
  const element2 = documentObject.createElement("div");
  element2.className = "custom-confirm-box";
  const element3 = documentObject.createElement("div");
  element3.className = "confirm-title";
  element3.textContent = title;
  const element4 = documentObject.createElement("div");
  element4.className = "confirm-msg";
  element4.textContent = message;
  const element5 = documentObject.createElement("div");
  element5.className = "confirm-btns";
  const element6 = documentObject.createElement("button");
  element6.type = "button";
  element6.className = "confirm-btn confirm-ok";
  element6.textContent = "我知道了";
  let _0x48678c = false;
  const _0xe92135 = event => {
    if (event.key !== "Escape") {
      return;
    }
    event.preventDefault();
    _0xd1806c();
  };
  const _0xd1806c = () => {
    if (_0x48678c) {
      return;
    }
    _0x48678c = true;
    documentObject.removeEventListener("keydown", _0xe92135, true);
    element.remove();
  };
  element._workspaceNoticeClose = _0xd1806c;
  element6.addEventListener("click", _0xd1806c);
  element.addEventListener("click", _0x29ee25 => {
    if (_0x29ee25.target === element) {
      _0xd1806c();
    }
  });
  element5.appendChild(element6);
  element2.append(element3, element4, element5);
  element.appendChild(element2);
  documentObject.body.appendChild(element);
  documentObject.addEventListener("keydown", _0xe92135, true);
  element6.focus?.();
  return true;
}
