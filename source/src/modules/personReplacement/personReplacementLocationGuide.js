import { buildPersonReplacementLocationGuideSvg, resolvePersonReplacementLocationGuidePreview } from "./personReplacementLocationGuideSvg.js";
export function loadPersonReplacementGuideImage(_0x380f1b, _0x233ca2) {
  return new Promise((_0x532002, _0x3ddf4a) => {
    if (typeof globalThis.Image !== "function") {
      _0x3ddf4a(new Error("当前环境无法制作人物定位图"));
      return;
    }
    const image = new Image();
    const _0x13b94d = _0x4e15e8 => {
      clearTimeout(_0x3b1851);
      _0x233ca2?.removeEventListener("abort", _0x1741a7);
      image.onload = null;
      image.onerror = null;
      if (_0x4e15e8) {
        image.src = "";
        _0x3ddf4a(_0x4e15e8);
      } else {
        _0x532002(image);
      }
    };
    const _0x1741a7 = () => _0x13b94d(new DOMException("人物定位图制作已取消", "AbortError"));
    const _0x3b1851 = setTimeout(() => _0x13b94d(new Error("人物定位示意图加载超时")), 30000);
    image.crossOrigin = "anonymous";
    image.onload = () => _0x13b94d();
    image.onerror = () => _0x13b94d(new Error("无法加载人物定位示意图，未提交人物替换"));
    _0x233ca2?.addEventListener("abort", _0x1741a7, {
      once: true
    });
    if (_0x233ca2?.aborted) {
      _0x1741a7();
      return;
    }
    image.src = _0x380f1b;
  });
}
export async function buildPersonReplacementLocationGuide({
  frame = {},
  people = [],
  signal: _0x446cad
} = {}) {
  if (!people.length) {
    throw new Error("人物定位图缺少绑定人物");
  }
  const personReplacementLocationGuideSvg = buildPersonReplacementLocationGuideSvg({
    frame: frame,
    people: people
  });
  const personReplacementGuideImage = await loadPersonReplacementGuideImage(resolvePersonReplacementLocationGuidePreview(personReplacementLocationGuideSvg.dataUrl), _0x446cad);
  const element = document.createElement("canvas");
  element.width = personReplacementLocationGuideSvg.width;
  element.height = personReplacementLocationGuideSvg.height;
  try {
    const context = element.getContext("2d");
    if (!context) {
      throw new Error("无法绘制人物定位图");
    }
    context.drawImage(personReplacementGuideImage, 0, 0);
    const _0x3ec21a = element.toDataURL("image/png");
    if (!_0x3ec21a.startsWith("data:image/png;base64,")) {
      throw new Error("人物定位图 PNG 导出失败");
    }
    return {
      ...personReplacementLocationGuideSvg,
      dataUrl: _0x3ec21a
    };
  } finally {
    element.width = 0;
    element.height = 0;
  }
}
export function applyPersonReplacementLocationGuide(_0x406b1a, _0x22960) {
  if (!_0x406b1a.locationGuide) {
    return _0x406b1a;
  }
  if (!_0x22960?.dataUrl?.startsWith("data:image/png;base64,")) {
    throw new Error("人物定位图未生成，已停止提交，避免仅凭文字替换");
  }
  return {
    ..._0x406b1a,
    referenceImages: _0x406b1a.referenceImages.map(_0x446a8e => _0x446a8e.role === "person-location-guide" ? {
      ..._0x446a8e,
      ref: _0x22960.dataUrl
    } : _0x446a8e)
  };
}
