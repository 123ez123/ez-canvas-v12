import { getNodeClass, isNodeType } from "../modules/registry.js";
import { getNodeWrapperExtraClasses, hasNodeTypeBetaBadge, normalizeNodeType } from "../modules/nodeMeta.js";
import { syncNodeMediaMetricsDataset } from "../modules/nodeMediaMetrics.js";
import { withRendererDeferredMountHints } from "./rendererDeferredMedia.js";
import { formatRendererNodeLabelText, getRendererDefaultNodeLabel, getRendererGroupColorWithOpacity, getRendererNodeLabelKind, getRendererNodeZIndex, setRendererNodeLabelContent, syncRendererNodeDragTransform } from "./rendererNodePresentation.js";
const VISIBLE_CONTENT_OVERFLOW_NODE_TYPES = new Set(["storyboard", "storyboard-script", "collage", "whiteboard", "media-clip", "panorama-scene", "panorama-360"]);
function createNodeLabel(_0x5952b, _0x1587f6, _0x354f84) {
  const id = _0x5952b.id;
  const element = _0x354f84.createElement("div");
  element.className = "node-label";
  element.dataset.nodeId = id;
  const rendererNodeLabelKind = getRendererNodeLabelKind(_0x1587f6);
  if (rendererNodeLabelKind) {
    element.dataset.labelKind = rendererNodeLabelKind;
  }
  const rendererDefaultNodeLabel = getRendererDefaultNodeLabel(_0x5952b);
  const hasNodeTypeBetaBadge2 = hasNodeTypeBetaBadge(_0x1587f6);
  const _0x2344f0 = _0x5952b.name || rendererDefaultNodeLabel;
  const rendererNodeLabelText = formatRendererNodeLabelText(_0x2344f0);
  element.dataset.fullName = _0x2344f0;
  element.dataset.defaultName = rendererDefaultNodeLabel;
  element.dataset.isBeta = hasNodeTypeBetaBadge2 ? "1" : "0";
  setRendererNodeLabelContent(element, {
    labelKind: rendererNodeLabelKind,
    displayLabelText: rendererNodeLabelText,
    defaultName: rendererDefaultNodeLabel,
    isBeta: hasNodeTypeBetaBadge2,
    fullLabelText: _0x2344f0
  }, _0x354f84);
  return element;
}
function createNodeTimer(_0x44d1fb, _0xd490e5) {
  const element = _0xd490e5.createElement("div");
  element.className = "node-timer";
  element.dataset.nodeId = _0x44d1fb;
  element.style.position = "absolute";
  element.style.bottom = "calc(100% + 8px)";
  element.style.right = "0";
  element.style.fontSize = "13px";
  element.style.fontWeight = "600";
  element.style.color = "var(--text-primary)";
  element.style.padding = "2px 8px";
  element.style.whiteSpace = "nowrap";
  element.style.userSelect = "none";
  element.style.pointerEvents = "none";
  element.style.zIndex = "10";
  element.style.maxWidth = "100%";
  element.style.borderRadius = "6px";
  element.style.transition = "all 0.2s";
  element.style.background = "transparent";
  element.style.border = "1px solid transparent";
  element.style.display = "none";
  element.textContent = "";
  return element;
}
function createVideoMeta(_0x12895, _0x370578) {
  const element = _0x370578.createElement("div");
  element.className = "node-video-meta";
  element.dataset.nodeId = _0x12895;
  element.dataset.visible = "0";
  element.textContent = "";
  return element;
}
export function prepareRendererNodeRuntime({
  node: _0x14bf98,
  selectedNodeSet: _0x5734b4,
  selectedNodeRankMap: _0x3f6cc1,
  dragContext: _0x85a6f3,
  dragTargets: _0x33e26b,
  options = {},
  documentObject = globalThis.document
} = {}) {
  if (!_0x14bf98?.id || !documentObject?.createElement) {
    throw new TypeError("[rendererNodeRuntimeFactory] node and document are required");
  }
  const id = _0x14bf98.id;
  const set = _0x5734b4 || new Set();
  const _0x3cd090 = _0x85a6f3 || {};
  const element = documentObject.createElement("div");
  element.id = id;
  element.dataset.nodeId = id;
  syncNodeMediaMetricsDataset(element, _0x14bf98);
  const nodeType = normalizeNodeType(_0x14bf98.type);
  const nodeWrapperExtraClasses = getNodeWrapperExtraClasses(nodeType);
  element.className = "v2-node node" + (nodeWrapperExtraClasses ? " " + nodeWrapperExtraClasses : "");
  const _0x36b515 = set.has(id);
  if (_0x36b515) {
    element.classList.add("selected", "v2-selected");
  }
  Object.assign(element.style, {
    position: "absolute",
    top: "0",
    left: "0",
    width: _0x14bf98.width + "px",
    height: _0x14bf98.height + "px",
    transform: "translate(" + _0x14bf98.x + "px, " + _0x14bf98.y + "px)",
    zIndex: getRendererNodeZIndex(_0x14bf98, _0x36b515, _0x3f6cc1?.get?.(id) ?? -1),
    display: "flex",
    flexDirection: "column"
  });
  element._posKey = _0x14bf98.x + "," + _0x14bf98.y + "," + _0x14bf98.width + "," + _0x14bf98.height;
  syncRendererNodeDragTransform(element, _0x14bf98, {
    active: _0x3cd090.isDragging === true && _0x33e26b?.has?.(id) === true,
    offsetX: _0x3cd090.pendingDx,
    offsetY: _0x3cd090.pendingDy
  });
  const _0x31ab0e = _0x3cd090.isDragging === true && _0x33e26b?.has?.(id) === true;
  if (_0x31ab0e) {
    element.classList.add("is-dragging");
  }
  if (_0x31ab0e && (_0x3cd090.hasMoved || !_0x3cd090.wasSelectedOnDown)) {
    element.classList.add("is-ui-hidden");
  }
  if (isNodeType(_0x14bf98, "group")) {
    const color = _0x14bf98.color || "var(--indigo)";
    element.style.borderColor = getRendererGroupColorWithOpacity(color, "60");
    element.style.backgroundColor = getRendererGroupColorWithOpacity(color, "05");
    element.style.setProperty("--current-group-color", color);
  }
  if (!isNodeType(_0x14bf98, ["group", "comment-note"])) {
    const nodeLabel = createNodeLabel(_0x14bf98, nodeType, documentObject);
    element.appendChild(nodeLabel);
    element.__v2_name_el = nodeLabel;
    const nodeTimer = createNodeTimer(id, documentObject);
    element.appendChild(nodeTimer);
    element.__v2_timer_el = nodeTimer;
    if (isNodeType(_0x14bf98, ["source-video", "ai-video"])) {
      const videoMeta = createVideoMeta(id, documentObject);
      element.appendChild(videoMeta);
      element.__v2_video_meta_el = videoMeta;
    }
  }
  const nodeClass = getNodeClass(_0x14bf98.type);
  const nodeClass2 = new nodeClass(withRendererDeferredMountHints(_0x14bf98, {
    deferMedia: options.deferMediaOnMount === true,
    deferDetails: options.deferDetailsOnMount === true,
    eagerVideoPreview: options.eagerVideoPreviewOnMount === true,
    prebuildOffscreen: options.prebuildOffscreen === true
  }));
  const element_12127d = nodeClass2.mount();
  if (element_12127d) {
    element_12127d.classList.add("v2-node-component");
    element_12127d.style.flex = "1";
    element_12127d.style.width = "100%";
    element_12127d.style.minHeight = "0";
    element_12127d.style.minWidth = "0";
    element_12127d.style.display = "flex";
    element_12127d.style.flexDirection = "column";
    element_12127d.style.overflow = VISIBLE_CONTENT_OVERFLOW_NODE_TYPES.has(nodeType) ? "visible" : "hidden";
    element.appendChild(element_12127d);
  }
  return {
    nodeId: id,
    wrapperEl: element,
    instance: nodeClass2,
    canonicalType: nodeType
  };
}
export function disposePreparedRendererNodeRuntime(_0x5e6aff) {
  if (!_0x5e6aff) {
    return;
  }
  try {
    _0x5e6aff.instance?.unmount?.();
  } catch {}
  _0x5e6aff.wrapperEl?.remove?.();
}
