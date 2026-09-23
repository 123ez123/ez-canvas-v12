import { loadPersonReplacementGuideImage } from "./personReplacementLocationGuide.js";
import { PERSON_REPLACEMENT_MARKER_COLORS } from "./personReplacementPromptMode.js";
import { localPathToUrl } from "../../utils/localMediaPath.js";
export async function buildPersonReplacementAnnotatedSource({
  sourceRef: _0x489d67,
  people = [],
  signal: _0x472703
} = {}) {
  if (!_0x489d67 || !people.length) {
    throw new Error("测试模式缺少原图或绑定人物框");
  }
  const personReplacementGuideImage = await loadPersonReplacementGuideImage(localPathToUrl(_0x489d67) || _0x489d67, _0x472703);
  const element = document.createElement("canvas");
  element.width = personReplacementGuideImage.naturalWidth;
  element.height = personReplacementGuideImage.naturalHeight;
  try {
    const context = element.getContext("2d");
    if (!context || !element.width || !element.height) {
      throw new Error("无法绘制测试模式带框原图");
    }
    context.drawImage(personReplacementGuideImage, 0, 0);
    const computedStyle = getComputedStyle(document.documentElement);
    const _0x6b09d5 = _0x57da4f => {
      const _0x3889cd = computedStyle.getPropertyValue(_0x57da4f).trim();
      if (!_0x3889cd) {
        throw new Error("测试模式颜色未初始化：" + _0x57da4f);
      }
      return _0x3889cd;
    };
    const _0x53a5c3 = Math.min(element.width, element.height);
    const _0x565e78 = Math.max(2, Math.round(_0x53a5c3 / 180));
    const _0x404e1f = Math.max(12, Math.round(_0x53a5c3 / 28));
    context.lineWidth = _0x565e78;
    context.font = "700 " + _0x404e1f + "px Arial, sans-serif";
    context.textBaseline = "top";
    for (const {
      label: label,
      referenceSlot: referenceSlot,
      markerIndex: markerIndex,
      bbox: bbox
    } of people) {
      const _0x5289e5 = bbox.x * element.width;
      const _0x200fa3 = bbox.y * element.height;
      const _0x386355 = bbox.width * element.width;
      const _0x1e39a2 = bbox.height * element.height;
      context.strokeStyle = _0x6b09d5(PERSON_REPLACEMENT_MARKER_COLORS[markerIndex % PERSON_REPLACEMENT_MARKER_COLORS.length]);
      context.strokeRect(_0x5289e5 + _0x565e78 / 2, _0x200fa3 + _0x565e78 / 2, Math.max(0, _0x386355 - _0x565e78), Math.max(0, _0x1e39a2 - _0x565e78));
      const _0x17277a = label + " → 图" + referenceSlot;
      const _0x32027e = Math.min(element.width, context.measureText(_0x17277a).width + _0x565e78 * 4);
      const _0x3f513a = _0x404e1f + _0x565e78 * 4;
      const _0x424772 = Math.max(0, Math.min(_0x5289e5, element.width - _0x32027e));
      const _0x323cfc = Math.max(0, Math.min(_0x200fa3, element.height - _0x3f513a));
      context.fillStyle = context.strokeStyle;
      context.fillRect(_0x424772, _0x323cfc, _0x32027e, _0x3f513a);
      context.fillStyle = _0x6b09d5("--canvas-black");
      context.fillText(_0x17277a, _0x424772 + _0x565e78 * 2, _0x323cfc + _0x565e78 * 2, _0x32027e - _0x565e78 * 4);
    }
    if (_0x472703?.aborted) {
      throw new DOMException("测试模式制图已取消", "AbortError");
    }
    const _0x5f2e7c = element.toDataURL("image/png");
    if (!_0x5f2e7c.startsWith("data:image/png;base64,")) {
      throw new Error("测试模式带框原图导出失败");
    }
    return {
      dataUrl: _0x5f2e7c,
      width: element.width,
      height: element.height
    };
  } finally {
    element.width = 0;
    element.height = 0;
  }
}
export function applyPersonReplacementAnnotatedSource(_0x4cd1db, _0x3cc553) {
  if (!_0x4cd1db.annotatedSource) {
    return _0x4cd1db;
  }
  if (!_0x3cc553?.dataUrl?.startsWith("data:image/png;base64,")) {
    throw new Error("带框原图未生成，已停止提交测试模式");
  }
  return {
    ..._0x4cd1db,
    referenceImages: _0x4cd1db.referenceImages.map(_0x4f4dcb => _0x4f4dcb.role === "source-keyframe" ? {
      ..._0x4f4dcb,
      originalRef: _0x4cd1db.annotatedSource.sourceRef,
      ref: _0x3cc553.dataUrl
    } : _0x4f4dcb)
  };
}
