import { openDebugRequestWindow } from "../debugRequestWindow.js";
import { getViewportScreenCenter, screenToWorld } from "../../core/math.js";
import { createPanorama360NodeData, createPanoramaSceneNodeData } from "../panoramaSceneNode/sceneNode.js";
import { createStoryboardScriptNodeData } from "../../core/storyboardScriptFactory.js";
import { createEmptyCollageNodeData } from "../collage/collageFactory.js";
import { createWhiteboardNodeData } from "../whiteboard/whiteboardNodeData.js";
import { t } from "../../i18n/index.js";
import { isNodeCreationTypeEnabled } from "../nodeCreationMenuCatalog.js";
import { normalizeCanvasToolbarPlacement } from "../canvasToolbarPlacement.js";
const DEV_ONLY_NODE_TYPES = new Set();
export function createSpecialNodeDataByType({
  type: _0xe6ed80,
  id: _0x2b4dab,
  x: _0x4b8079,
  y: _0x52a463,
  width: _0x101741,
  height: _0x52a589,
  name: _0x147bde
}) {
  if (_0xe6ed80 === "panorama-scene") {
    return createPanoramaSceneNodeData({
      id: _0x2b4dab,
      x: _0x4b8079,
      y: _0x52a463,
      width: _0x101741,
      height: _0x52a589,
      name: _0x147bde
    });
  }
  if (_0xe6ed80 === "panorama-360") {
    return createPanorama360NodeData({
      id: _0x2b4dab,
      x: _0x4b8079,
      y: _0x52a463,
      width: _0x101741,
      height: _0x52a589,
      name: _0x147bde
    });
  }
  if (_0xe6ed80 === "storyboard-script") {
    return createStoryboardScriptNodeData({
      id: _0x2b4dab,
      x: _0x4b8079,
      y: _0x52a463,
      width: _0x101741,
      height: _0x52a589,
      name: _0x147bde
    });
  }
  if (_0xe6ed80 === "collage") {
    return createEmptyCollageNodeData({
      id: _0x2b4dab,
      x: _0x4b8079,
      y: _0x52a463,
      width: _0x101741,
      height: _0x52a589,
      name: _0x147bde || t("nodeCreation.items.collage.defaultName")
    });
  }
  if (_0xe6ed80 === "whiteboard") {
    return createWhiteboardNodeData({
      id: _0x2b4dab,
      x: _0x4b8079,
      y: _0x52a463,
      width: _0x101741,
      height: _0x52a589,
      name: _0x147bde || "白板"
    });
  }
  if (_0xe6ed80 === "web-preview") {
    return {
      id: _0x2b4dab,
      type: _0xe6ed80,
      x: _0x4b8079,
      y: _0x52a463,
      width: _0x101741,
      height: _0x52a589,
      name: _0x147bde || t("nodeCreation.items.webPreview.defaultName")
    };
  }
  return null;
}
function isDevModeOn() {
  return window.DEV_MODE === true || document.body.classList.contains("dev-mode");
}
function isDevOnlyNodeType(_0x5692ee) {
  return DEV_ONLY_NODE_TYPES.has(String(_0x5692ee || ""));
}
function resolveNodeSize(_0x3b0d3f, _0x16a342, {
  forDrop = false
} = {}) {
  let {
    width: width,
    height: height
  } = _0x16a342(_0x3b0d3f);
  if (forDrop && _0x3b0d3f === "test-video") {
    width = 300;
    height = 300;
  }
  if (forDrop && _0x3b0d3f === "scene-detection") {
    width = 400;
    height = 500;
  }
  return {
    width: width,
    height: height
  };
}
export function initAppNodeEntry({
  graphStore: _0x46e815,
  wrap: element_51d739,
  btnAddEl: element_1d3198,
  nodeMenuEl: _0x50184e,
  initCanvasContextMenu: _0x2dacde,
  getNodeDefaultSize: _0x491185,
  executeCommand: _0x59d9a9,
  getCanvasToolbarPlacement: _0x316f0d
} = {}) {
  const _0x344d06 = () => {
    const isDevModeOn2 = isDevModeOn();
    document.querySelectorAll(".nam-item[data-type]").forEach(element_1b40cf => {
      const isDevOnlyNodeType2 = isDevOnlyNodeType(element_1b40cf.dataset.type);
      const _0x52fe24 = !isNodeCreationTypeEnabled(element_1b40cf.dataset.type) || isDevOnlyNodeType2 && !isDevModeOn2;
      element_1b40cf.hidden = _0x52fe24;
      element_1b40cf.setAttribute("aria-hidden", _0x52fe24 ? "true" : "false");
    });
  };
  const _0x110926 = (_0x1a3dcf, _0x118b1f, _0x5acc80, _0x43fd37 = {}) => {
    if (_0x1a3dcf === "debug") {
      return openDebugRequestWindow({
        outputText: "点击生成按钮旁的调试按钮，查看当前请求参数。"
      });
    }
    if (typeof _0x59d9a9 !== "function") {
      throw new Error("appNodeEntry requires executeCommand for canvas mutations.");
    }
    const {
      width: width,
      height: height
    } = resolveNodeSize(_0x1a3dcf, _0x491185, _0x43fd37);
    _0x59d9a9("create_node", {
      type: _0x1a3dcf,
      x: _0x118b1f - width / 2,
      y: _0x5acc80 - height / 2,
      width: width,
      height: height,
      name: _0x1a3dcf === "media-clip" ? t("nodeCreation.items.mediaClip.defaultName") : ""
    });
  };
  const _0x5b21a3 = _0x5264da => {
    const {
      viewport: viewport
    } = _0x46e815.getState();
    const viewportScreenCenter = getViewportScreenCenter(viewport, window.innerWidth, window.innerHeight);
    const _0x236f0d = screenToWorld(viewportScreenCenter.x, viewportScreenCenter.y, viewport);
    _0x110926(_0x5264da, _0x236f0d.x, _0x236f0d.y);
  };
  if (element_1d3198) {
    let _0x353f9a = null;
    let _0x370242 = "";
    let _0x5dba0e = null;
    const _0x59d153 = () => {
      clearTimeout(_0x353f9a);
      _0x353f9a = null;
    };
    const _0x1b00c7 = () => {
      _0x59d153();
      _0x370242 = "";
      if (_0x5dba0e) {
        document.removeEventListener("pointerdown", _0x5dba0e, true);
        _0x5dba0e = null;
      }
      document.querySelector("#v2PickerOverlay")?.remove();
    };
    const _0x1d1dcd = () => {
      if (_0x370242 === "pinned") {
        return;
      }
      _0x59d153();
      _0x353f9a = setTimeout(_0x1b00c7, 200);
    };
    const _0x264ce9 = _0xc908c9 => {
      const element_519a2b = document.querySelector?.("#v2PickerOverlay .v2-node-picker");
      if (!element_519a2b?.getBoundingClientRect) {
        return;
      }
      const bottom = document.querySelector?.(".header")?.getBoundingClientRect?.().bottom || 0;
      const _0x5e61c4 = Math.max(12, bottom + 12);
      const _0x522462 = 12;
      const _0x291e09 = Math.max(180, _0xc908c9.top - _0x522462 - _0x5e61c4);
      element_519a2b.style.maxHeight = _0x291e09 + "px";
      element_519a2b.style.transformOrigin = "bottom left";
      const boundingClientRect = element_519a2b.getBoundingClientRect();
      const height = Number(element_519a2b.offsetHeight) || boundingClientRect.height;
      const _0x5b51e3 = Math.max(12, window.innerWidth - boundingClientRect.width - 12);
      element_519a2b.style.left = Math.min(Math.max(_0xc908c9.left, 12), _0x5b51e3) + "px";
      element_519a2b.style.top = Math.max(_0x5e61c4, _0xc908c9.top - _0x522462 - height) + "px";
    };
    const _0x56f838 = _0x4026f0 => {
      const element_f01046 = document.querySelector?.("#v2PickerOverlay .v2-node-picker");
      if (!element_f01046?.getBoundingClientRect) {
        return;
      }
      const _0x132771 = 12;
      const boundingClientRect = element_f01046.getBoundingClientRect();
      const width = Number(element_f01046.offsetWidth) || boundingClientRect.width;
      if (!(width > 0)) {
        return;
      }
      element_f01046.style.left = Math.max(12, _0x4026f0.left - _0x132771 - width) + "px";
      element_f01046.style.transformOrigin = "top right";
    };
    const _0xc5324e = _0x5b39c0 => {
      const element_4e629b = document.querySelector("#v2PickerOverlay");
      if (!element_4e629b) {
        return;
      }
      _0x59d153();
      _0x370242 = _0x5b39c0;
      element_4e629b.style.pointerEvents = "none";
      const element_12e151 = element_4e629b.querySelector(".v2-node-picker");
      if (element_12e151) {
        element_12e151.style.pointerEvents = "auto";
        element_12e151.addEventListener("mouseenter", _0x59d153);
        element_12e151.addEventListener("mouseleave", _0x1d1dcd);
      }
      if (_0x5dba0e) {
        document.removeEventListener("pointerdown", _0x5dba0e, true);
      }
      _0x5dba0e = _0x47e2ce => {
        if (element_12e151?.contains(_0x47e2ce.target) || element_1d3198.contains(_0x47e2ce.target)) {
          _0x59d153();
          return;
        }
        _0x1b00c7();
      };
      const _0x490c0e = _0x5dba0e;
      requestAnimationFrame(() => _0x5dba0e === _0x490c0e && _0x490c0e && document.addEventListener("pointerdown", _0x490c0e, true));
    };
    const _0x3e6006 = _0x6cce14 => {
      _0x59d153();
      _0x370242 = _0x6cce14;
      const boundingClientRect = element_1d3198.getBoundingClientRect();
      const canvasToolbarPlacement = normalizeCanvasToolbarPlacement(_0x316f0d?.());
      let _0x18f6b6 = boundingClientRect.right + 12;
      if (canvasToolbarPlacement === "bottom") {
        _0x18f6b6 = boundingClientRect.left;
      } else if (canvasToolbarPlacement === "right") {
        _0x18f6b6 = boundingClientRect.left - 12;
      }
      _0x2dacde._showPicker?.(_0x18f6b6, boundingClientRect.top, true);
      if (canvasToolbarPlacement === "bottom") {
        _0x264ce9(boundingClientRect);
      } else if (canvasToolbarPlacement === "right") {
        _0x56f838(boundingClientRect);
      }
      document.querySelector("#v2PickerOverlay")?.classList.add("is-sidebar-picker");
      requestAnimationFrame(() => _0xc5324e(_0x6cce14));
    };
    element_1d3198.addEventListener("click", event_2d979f => {
      event_2d979f.preventDefault();
      event_2d979f.stopPropagation();
      _0x3e6006("pinned");
    });
    element_1d3198.addEventListener("mouseenter", () => {
      _0x59d153();
      if (document.querySelector("#v2PickerOverlay")) {
        return;
      }
      _0x3e6006("hover");
    });
    element_1d3198.addEventListener("mouseleave", _0x1d1dcd);
  }
  document.addEventListener("click", _0x22211f => {
    if (_0x50184e && _0x50184e.style.display !== "none" && !_0x22211f.target.closest("#nodeMenu") && !_0x22211f.target.closest("#btnAdd")) {
      _0x50184e.style.display = "none";
    }
  });
  _0x344d06();
  if (document.body) {
    const mutationObserver = new MutationObserver(() => {
      _0x344d06();
    });
    mutationObserver.observe(document.body, {
      attributes: true,
      attributeFilter: ["class"]
    });
  }
  document.querySelectorAll(".nam-item").forEach(element_3ef7e5 => {
    element_3ef7e5.setAttribute("draggable", isNodeCreationTypeEnabled(element_3ef7e5.dataset.type) ? "true" : "false");
    element_3ef7e5.addEventListener("dragstart", event => {
      const type = event.currentTarget.dataset.type;
      if (!isNodeCreationTypeEnabled(type)) {
        event.preventDefault();
        return;
      }
      if (isDevOnlyNodeType(type) && !isDevModeOn()) {
        event.preventDefault();
        return;
      }
      event.dataTransfer.setData("application/v2-node-type", type);
      event.dataTransfer.effectAllowed = "copy";
    });
    element_3ef7e5.addEventListener("click", event_4413b9 => {
      event_4413b9.stopPropagation();
      const type = element_3ef7e5.dataset.type;
      if (!type || type === "resource") {
        return;
      }
      if (!isNodeCreationTypeEnabled(type)) {
        return;
      }
      if (isDevOnlyNodeType(type) && !isDevModeOn()) {
        return;
      }
      _0x5b21a3(type);
      if (_0x50184e) {
        _0x50184e.style.display = "none";
      }
    });
  });
  element_51d739.addEventListener("dragover", event_3c04aa => {
    if (event_3c04aa.dataTransfer.types.includes("application/v2-node-type")) {
      event_3c04aa.preventDefault();
      event_3c04aa.dataTransfer.dropEffect = "copy";
    }
  });
  element_51d739.addEventListener("drop", event => {
    const data = event.dataTransfer.getData("application/v2-node-type");
    if (!data) {
      return;
    }
    if (!isNodeCreationTypeEnabled(data)) {
      return;
    }
    if (isDevOnlyNodeType(data) && !isDevModeOn()) {
      return;
    }
    event.preventDefault();
    const {
      viewport: viewport
    } = _0x46e815.getState();
    const _0x3b18d1 = screenToWorld(event.clientX, event.clientY, viewport);
    _0x110926(data, _0x3b18d1.x, _0x3b18d1.y, {
      forDrop: true
    });
  });
}
