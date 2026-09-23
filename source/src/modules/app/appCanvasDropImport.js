import { hasNodeManagerDragType } from "../nodeManager/nodeManagerDragContract.js";
export async function runAppCanvasFileImport({
  event: _0x5372fc,
  projectId: _0x3eabef,
  handleFileDrop: _0x350435,
  commit: _0x43fa95
} = {}) {
  const _0x2936e4 = await _0x350435?.(_0x5372fc, _0x3eabef || "default_v2_project");
  if (_0x2936e4) {
    _0x43fa95?.();
  }
  return _0x2936e4 === true;
}
export function openAppCanvasFilePicker({
  documentObject = typeof document === "undefined" ? null : document,
  projectId: _0x2574bd,
  handleFileDrop: _0x3d9674,
  commit: _0x3a37ab,
  clientX = 0,
  clientY = 0,
  onUnsupported: _0x224c40,
  onError: _0x568b51
} = {}) {
  if (typeof documentObject?.createElement !== "function" || typeof documentObject?.body?.appendChild !== "function") {
    return false;
  }
  const element = documentObject.createElement("input");
  element.type = "file";
  element.accept = "image/*,video/*,audio/*";
  element.multiple = true;
  element.style.position = "fixed";
  element.style.left = "-9999px";
  element.style.top = "-9999px";
  element.style.opacity = "0";
  let _0x66be97 = false;
  const _0x4dc919 = () => {
    if (_0x66be97) {
      return;
    }
    _0x66be97 = true;
    element.remove?.();
  };
  element.addEventListener?.("cancel", _0x4dc919, {
    once: true
  });
  element.addEventListener?.("change", _0xd763ab => {
    const _0x22cce1 = Array.from(_0xd763ab?.target?.files || []);
    _0x4dc919();
    if (_0x22cce1.length === 0) {
      return;
    }
    const _0x31fd18 = {
      dataTransfer: {
        files: _0x22cce1
      },
      clientX: Number.isFinite(Number(clientX)) ? Number(clientX) : 0,
      clientY: Number.isFinite(Number(clientY)) ? Number(clientY) : 0,
      preventDefault() {},
      stopPropagation() {}
    };
    runAppCanvasFileImport({
      event: _0x31fd18,
      projectId: _0x2574bd,
      handleFileDrop: _0x3d9674,
      commit: _0x3a37ab
    }).then(_0x470a93 => {
      if (!_0x470a93) {
        _0x224c40?.();
      }
    }).catch(_0x363c94 => {
      _0x568b51?.(_0x363c94);
    });
  }, {
    once: true
  });
  try {
    documentObject.body.appendChild(element);
    element.click();
    return true;
  } catch (error_5d185f) {
    _0x4dc919();
    _0x568b51?.(error_5d185f);
    return false;
  }
}
function isCanvasDropBlocked(_0x2ac9b7) {
  return Boolean(_0x2ac9b7?.target?.closest?.("[data-ui-stop=\"1\"]"));
}
export function installAppCanvasDropImport({
  targetEl: element_5a288d,
  handleFileDrop: _0x589f64,
  handleWebImageUrlDrop: _0x2c6e3,
  commit: _0xa67c5a,
  getCurrentProjectId: _0x5e7a6e
} = {}) {
  if (!element_5a288d) {
    return () => {};
  }
  const _0x5eff37 = event_1a4a45 => {
    if (hasNodeManagerDragType(event_1a4a45?.dataTransfer)) {
      return;
    }
    if (isCanvasDropBlocked(event_1a4a45)) {
      return;
    }
    event_1a4a45.preventDefault();
  };
  const _0x34eca4 = async _0x30e5e6 => {
    if (hasNodeManagerDragType(_0x30e5e6?.dataTransfer)) {
      return;
    }
    if (isCanvasDropBlocked(_0x30e5e6)) {
      return;
    }
    const _0x24cd27 = _0x5e7a6e?.() || "default_v2_project";
    const _0x441d26 = await runAppCanvasFileImport({
      event: _0x30e5e6,
      projectId: _0x24cd27,
      handleFileDrop: _0x589f64,
      commit: _0xa67c5a
    });
    if (_0x441d26) {
      return;
    }
    const _0x525dbc = await _0x2c6e3?.(_0x30e5e6, {
      projectId: _0x24cd27
    });
    if (_0x525dbc) {
      _0xa67c5a?.();
    }
  };
  element_5a288d.addEventListener("dragover", _0x5eff37);
  element_5a288d.addEventListener("drop", _0x34eca4);
  return () => {
    element_5a288d.removeEventListener("dragover", _0x5eff37);
    element_5a288d.removeEventListener("drop", _0x34eca4);
  };
}
