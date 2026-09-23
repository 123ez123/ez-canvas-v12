export function createWorkspacePersistencePresentation({
  getRoot: _0x316a76,
  showDelayMs = 300,
  setTimeoutFn = globalThis.setTimeout?.bind(globalThis),
  clearTimeoutFn = globalThis.clearTimeout?.bind(globalThis)
} = {}) {
  let element_5c4314 = null;
  let _0x5eebca = null;
  let element_2a648b = null;
  let _0x2d2071 = false;
  let _0x248d07 = "";
  let _0x44fddb = null;
  let response_3c285b = {
    status: "idle"
  };
  const _0x1b11e9 = () => {
    if (_0x44fddb !== null) {
      clearTimeoutFn?.(_0x44fddb);
    }
    _0x44fddb = null;
  };
  return {
    update(response_4e1be0 = {}) {
      if (_0x2d2071) {
        return;
      }
      const status = response_3c285b.status;
      response_3c285b = {
        ...response_4e1be0
      };
      const element_5e4439 = _0x316a76?.();
      const ownerDocument = element_5e4439?.ownerDocument || globalThis.document;
      if (!element_5e4439?.appendChild || !ownerDocument?.createElement) {
        return;
      }
      if (!element_5c4314) {
        element_5c4314 = ownerDocument.createElement("div");
        element_5c4314.className = "workspace-persistence-status";
        element_5c4314.hidden = true;
        element_5c4314.setAttribute("role", "status");
        element_5c4314.setAttribute("aria-live", "polite");
        element_2a648b = ownerDocument.createElement("span");
        element_2a648b.className = "storyboard-script-loading-spinner workspace-persistence-spinner";
        element_2a648b.setAttribute("aria-hidden", "true");
        _0x5eebca = ownerDocument.createElement("span");
        element_5c4314.appendChild(element_2a648b);
        element_5c4314.appendChild(_0x5eebca);
      }
      if (element_5c4314.parentElement !== element_5e4439) {
        element_5e4439.appendChild(element_5c4314);
      }
      const status2 = response_4e1be0.status || "idle";
      if (status2 === "error") {
        _0x248d07 = String(response_4e1be0.error || "");
      }
      if (status2 === "saved" || status2 === "idle") {
        _0x248d07 = "";
      }
      const _0x494397 = status2 === "saving" && Number(response_4e1be0.retryAttempt) > 0;
      const _0x1b74f8 = status2 === "error" || _0x494397 || Boolean(_0x248d07);
      if (status2 !== "saving" || _0x1b74f8) {
        _0x1b11e9();
      }
      if (_0x1b74f8) {
        element_5c4314.hidden = false;
      } else if (status2 !== "saving") {
        element_5c4314.hidden = true;
      } else if (status !== "saving" || element_5c4314.hidden && _0x44fddb === null) {
        _0x1b11e9();
        if (typeof setTimeoutFn === "function") {
          _0x44fddb = setTimeoutFn(() => {
            _0x44fddb = null;
            if (!_0x2d2071 && response_3c285b.status === "saving") {
              element_5c4314.hidden = false;
            }
          }, showDelayMs);
        } else {
          element_5c4314.hidden = false;
        }
      }
      element_5c4314.setAttribute("data-state", _0x1b74f8 ? "error" : status2);
      element_2a648b.hidden = status2 !== "saving";
      _0x5eebca.textContent = _0x494397 ? "保存失败，正在重试" + (_0x248d07 ? "：" + _0x248d07 : "") : status2 === "error" || _0x248d07 && status2 === "pending" ? "尚未保存" + (Number(response_4e1be0.retryAttempt) > 0 ? "，将自动重试" : "") + (_0x248d07 ? "：" + _0x248d07 : "") : "正在保存…";
    },
    destroy() {
      _0x2d2071 = true;
      _0x1b11e9();
      element_5c4314?.remove?.();
      element_5c4314 = _0x5eebca = element_2a648b = null;
    }
  };
}
