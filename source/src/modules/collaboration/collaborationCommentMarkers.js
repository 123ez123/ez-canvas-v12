import { worldToScreen } from "../../core/math.js";
import { readNodeGeometryPreview } from "../../core/nodeGeometryPreview.js";
import { createContextMenuIcon } from "../../components/contextMenuIcon.js";
export function drawCollaborationCommentMarkers({
  state: _0x38a6d4,
  nodes: _0x101dc4,
  selected: _0x4e9de7,
  viewport: _0x11a6eb,
  bounds: _0x53d2a8,
  entryFor: _0x518da2,
  comments: _0x41d6be
}) {
  if (!_0x38a6d4) {
    return;
  }
  const map = new Map((_0x38a6d4.review?.summaries || []).map(_0x5304c7 => [_0x5304c7.node, _0x5304c7]));
  const set = new Set([...map.keys(), ...(_0x4e9de7 || [])]);
  if (_0x41d6be.nodeId()) {
    set.add(_0x41d6be.nodeId());
  }
  for (const _0x2cb747 of set) {
    const nodeGeometryPreview = readNodeGeometryPreview(_0x2cb747, _0x101dc4[_0x2cb747]);
    if (!nodeGeometryPreview) {
      continue;
    }
    const _0xa68b32 = worldToScreen(nodeGeometryPreview.x + (nodeGeometryPreview.width || 200), nodeGeometryPreview.y, _0x11a6eb);
    if (_0x41d6be.nodeId() === _0x2cb747) {
      _0x41d6be.position(_0xa68b32);
    }
    if (_0xa68b32.x < _0x53d2a8.left || _0xa68b32.x > _0x53d2a8.left + _0x53d2a8.width || _0xa68b32.y < _0x53d2a8.top || _0xa68b32.y > _0x53d2a8.top + _0x53d2a8.height) {
      continue;
    }
    const _0x4c1b9e = _0x518da2("comment:" + _0x2cb747, "collaboration-comment-marker");
    if (!_0x4c1b9e.firstChild) {
      const element = document.createElement("button");
      element.type = "button";
      element.className = "collaboration-button";
      element.append(createContextMenuIcon("comment"), document.createElement("span"));
      element.addEventListener("pointerdown", event_c1c6d6 => event_c1c6d6.stopPropagation());
      element.addEventListener("click", event_3cbc88 => {
        event_3cbc88.stopPropagation();
        _0x41d6be.open(_0x4c1b9e.dataset.nodeId, element);
      });
      _0x4c1b9e.append(element);
    }
    _0x4c1b9e.dataset.nodeId = _0x2cb747;
    const unresolved = map.get(_0x2cb747)?.unresolved || 0;
    const _0x383489 = unresolved ? "unresolved" : map.get(_0x2cb747)?.count ? "resolved" : "empty";
    if (_0x4c1b9e.dataset.status !== _0x383489) {
      _0x4c1b9e.dataset.status = _0x383489;
    }
    const _0x23cac4 = unresolved ? String(unresolved) : "";
    if (_0x4c1b9e.firstChild.lastChild.textContent !== _0x23cac4) {
      _0x4c1b9e.firstChild.lastChild.textContent = _0x23cac4;
    }
    _0x4c1b9e.firstChild.setAttribute("aria-label", (nodeGeometryPreview.name || _0x2cb747) + "的评论，" + unresolved + " 条未解决");
    _0x4c1b9e.style.transform = "translate(" + _0xa68b32.x + "px, " + _0xa68b32.y + "px)";
  }
}
