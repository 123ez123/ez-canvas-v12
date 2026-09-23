import { normalizedMediaDragRect } from "../../core/math.js";
import { renderStoryGenerationSpinner } from "./storyAsyncButtonPresentation.js";
export function createStoryReplicationPortraitEditor({
  card: _0x4baf6f,
  character: _0x240c00,
  capture: _0x224858,
  isActive: _0x504762,
  onSaved: _0x289c14,
  showToast: _0x2836a6
}) {
  if (!_0x240c00.frame?.url) {
    _0x2836a6("请先保存该人物的代表画面，再裁剪人物图。", "warn");
    return null;
  }
  const frame = _0x240c00.frame;
  const _0x522b14 = () => _0x504762() && _0x240c00.frame === frame;
  const ownerDocument = _0x4baf6f.ownerDocument;
  const element = ownerDocument.createElement("section");
  element.className = "story-source-portrait-editor";
  element.innerHTML = "<strong>拖动框选人物，或输入裁剪百分比</strong><div class=\"story-source-portrait-image\"><img draggable=\"false\" alt=\"框选原片人物\"><span class=\"story-source-portrait-rect\"></span></div>\n    <div class=\"story-source-portrait-values\">" + [["x", "左侧"], ["y", "顶部"], ["width", "宽度"], ["height", "高度"]].map(([_0x46eec0, _0xe91395]) => "<label>" + _0xe91395 + "%<input type=\"number\" min=\"0\" max=\"100\" step=\"1\" data-crop-value=\"" + _0x46eec0 + "\"></label>").join("") + "</div>\n    <div class=\"story-source-actions\"><button type=\"button\" data-crop-save>保存人物图</button><button type=\"button\" data-crop-close>取消</button></div><span role=\"status\"></span>";
  element.querySelector("img").src = frame.url;
  _0x4baf6f.append(element);
  const element_11bfb1 = element.querySelector(".story-source-portrait-image");
  const element_459d34 = element_11bfb1.querySelector("img");
  const _0x43883c = element_11bfb1.querySelector("span");
  let _0x23c000 = {
    x: 0,
    y: 0,
    width: 1,
    height: 1
  };
  let _0x418de5 = null;
  let _0x1c9982 = null;
  let _0x427f65 = false;
  let _0x236842 = false;
  function _0x18deae() {
    for (const [_0x4ca0f3, _0x443b7e] of Object.entries(_0x23c000)) {
      _0x43883c.style.setProperty("--crop-" + _0x4ca0f3, _0x443b7e * 100 + "%");
      element.querySelector("[data-crop-value=\"" + _0x4ca0f3 + "\"]").value = String(Math.round(_0x443b7e * 100));
    }
  }
  function _0x4866e2() {
    const _0xb1d715 = _0x1c9982;
    _0x1c9982 = null;
    _0x418de5 = null;
    if (_0xb1d715 !== null && element_11bfb1.hasPointerCapture?.(_0xb1d715)) {
      element_11bfb1.releasePointerCapture(_0xb1d715);
    }
  }
  function _0x5dbf21() {
    _0x427f65 = true;
    _0x4866e2();
    element.remove();
  }
  element_11bfb1.addEventListener("pointerdown", event => {
    if (_0x236842 || event.button !== 0 || !element_459d34.naturalWidth) {
      return;
    }
    _0x418de5 = {
      x: event.clientX,
      y: event.clientY
    };
    _0x1c9982 = event.pointerId;
    element_11bfb1.setPointerCapture(event.pointerId);
    event.preventDefault();
  });
  element_11bfb1.addEventListener("pointermove", event => {
    if (!_0x418de5 || _0x236842) {
      return;
    }
    _0x23c000 = normalizedMediaDragRect(element_459d34.getBoundingClientRect(), _0x418de5, {
      x: event.clientX,
      y: event.clientY
    });
    _0x18deae();
  });
  for (const _0x4a57fe of ["pointerup", "pointercancel", "lostpointercapture"]) {
    element_11bfb1.addEventListener(_0x4a57fe, _0x4866e2);
  }
  element.addEventListener("input", _0x409b60 => {
    if (_0x236842 || !_0x409b60.target.dataset.cropValue) {
      return;
    }
    _0x23c000[_0x409b60.target.dataset.cropValue] = Number(_0x409b60.target.value) / 100;
    _0x18deae();
  });
  element.addEventListener("click", async _0x51531b => {
    if (_0x51531b.target.closest("[data-crop-close]")) {
      _0x5dbf21();
      return;
    }
    if (!_0x51531b.target.closest("[data-crop-save]") || _0x236842 || _0x427f65) {
      return;
    }
    if (!_0x522b14()) {
      _0x2836a6("代表画面已变化，请重新打开人物裁剪。", "warn");
      _0x5dbf21();
      return;
    }
    if (Object.values(_0x23c000).some(_0x575870 => !Number.isFinite(_0x575870) || _0x575870 < 0) || _0x23c000.width <= 0 || _0x23c000.height <= 0 || _0x23c000.x + _0x23c000.width > 1.000001 || _0x23c000.y + _0x23c000.height > 1.000001) {
      _0x2836a6("请在原图范围内框选完整人物。", "warn");
      return;
    }
    _0x236842 = true;
    element.setAttribute("aria-busy", "true");
    element.querySelector("[role=status]").innerHTML = renderStoryGenerationSpinner({
      button: true
    }) + "正在保存人物图…";
    element.querySelectorAll("input, [data-crop-save]").forEach(_0x1073c4 => {
      _0x1073c4.disabled = true;
    });
    try {
      const _0x33d87d = await _0x224858({
        crop: {
          ..._0x23c000
        },
        timeSec: frame.timeSec ?? _0x240c00.representativeTimeSec,
        isActive: () => !_0x427f65 && _0x522b14()
      });
      if (_0x33d87d && !_0x427f65 && _0x522b14()) {
        _0x240c00.portrait = _0x33d87d;
        _0x289c14();
        _0x5dbf21();
      }
    } catch (error_8217a3) {
      if (!_0x427f65) {
        _0x2836a6(error_8217a3?.message || "人物图保存失败。", "error");
      }
    } finally {
      _0x236842 = false;
      if (!_0x427f65) {
        element.setAttribute("aria-busy", "false");
        element.querySelector("[role=status]").textContent = "";
        element.querySelectorAll("input, [data-crop-save]").forEach(_0x4c274b => {
          _0x4c274b.disabled = false;
        });
      }
    }
  });
  _0x18deae();
  return {
    destroy: _0x5dbf21
  };
}
