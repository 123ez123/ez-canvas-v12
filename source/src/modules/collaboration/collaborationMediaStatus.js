import { worldToScreen } from "../../core/math.js";
import { readNodeGeometryPreview } from "../../core/nodeGeometryPreview.js";
export function drawCollaborationMediaStatus({
  state: _0x401631,
  nodes: _0x51acd9,
  viewport: _0x3cbbdb,
  bounds: _0x501f03,
  entryFor: _0x1fc584,
  getSession: _0x193ade,
  documentObject: _0x2cb691
}) {
  for (const _0x164390 of _0x401631?.mediaNodes || []) {
    if (!_0x164390.failed) {
      continue;
    }
    const nodeGeometryPreview = readNodeGeometryPreview(_0x164390.id, _0x51acd9[_0x164390.id]);
    if (!nodeGeometryPreview || !nodeGeometryPreview.width || !nodeGeometryPreview.height) {
      continue;
    }
    const _0x245e03 = worldToScreen(nodeGeometryPreview.x, nodeGeometryPreview.y, _0x3cbbdb);
    const _0x3d7b2f = nodeGeometryPreview.width * _0x3cbbdb.zoom;
    const _0x5aa99c = nodeGeometryPreview.height * _0x3cbbdb.zoom;
    if (_0x245e03.x + _0x3d7b2f < _0x501f03.left || _0x245e03.x > _0x501f03.left + _0x501f03.width || _0x245e03.y + _0x5aa99c < _0x501f03.top || _0x245e03.y > _0x501f03.top + _0x501f03.height) {
      continue;
    }
    const element_c76269 = _0x1fc584("media:" + _0x164390.id, "collaboration-media-status");
    if (!element_c76269.firstChild) {
      const element = _0x2cb691.createElement("span");
      const element2 = _0x2cb691.createElement("button");
      element2.type = "button";
      element2.textContent = "重试";
      element2.addEventListener("click", event_595a26 => {
        event_595a26.stopPropagation();
        _0x193ade()?.retryMedia(element_c76269.dataset.nodeId);
      });
      element_c76269.append(element, element2);
      element_c76269.setAttribute("role", "status");
    }
    element_c76269.dataset.nodeId = _0x164390.id;
    element_c76269.classList.toggle("is-failed", _0x164390.failed);
    element_c76269.firstChild.textContent = _0x164390.message ? "素材准备失败：" + _0x164390.message : "素材准备失败";
    element_c76269.lastChild.hidden = !_0x164390.retry;
    element_c76269.lastChild.setAttribute("aria-label", "重试 " + (nodeGeometryPreview.name || "素材"));
    element_c76269.title = _0x164390.failed && !_0x164390.retry ? "请添加此素材的成员重试" : element_c76269.firstChild.textContent;
    element_c76269.style.transform = "translate(" + _0x245e03.x + "px, " + _0x245e03.y + "px)";
    element_c76269.style.maxWidth = _0x3d7b2f + "px";
  }
}
