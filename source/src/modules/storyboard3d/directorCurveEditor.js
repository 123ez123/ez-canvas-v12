const curvePath = _0x545b37 => "M20 120 C" + (20 + _0x545b37[0] * 160) + " " + (120 - _0x545b37[1] * 100) + "," + (20 + _0x545b37[2] * 160) + " " + (120 - _0x545b37[3] * 100) + ",180 20";
export function renderDirectorCurveEditor(_0x150426) {
  const easingCurve = _0x150426.easingCurve || [0, 0, 1, 1];
  return "<details class=\"storyboard-3d-director-curve\"><summary>运动曲线与空间切线</summary>\n    <svg viewBox=\"0 0 200 140\" data-director-curve aria-label=\"缓动曲线，拖动控制柄调整速度\">\n      <path data-curve-line d=\"" + curvePath(easingCurve) + "\"/>\n      " + [0, 1].map(_0x282a2c => "<circle tabindex=\"0\" role=\"slider\" aria-label=\"缓动控制柄 " + (_0x282a2c + 1) + "，方向键微调\" data-curve-handle=\"" + _0x282a2c + "\" cx=\"" + (20 + easingCurve[_0x282a2c * 2] * 160) + "\" cy=\"" + (120 - easingCurve[_0x282a2c * 2 + 1] * 100) + "\" r=\"6\"/>").join("") + "\n    </svg><div class=\"storyboard-3d-director-fields\">" + easingCurve.map((_0x4ea349, _0x4da26e) => "<label>" + ["起点 X", "起点 Y", "终点 X", "终点 Y"][_0x4da26e] + "<input type=\"number\" step=\"0.05\" min=\"" + (_0x4da26e % 2 ? -4 : 0) + "\" max=\"" + (_0x4da26e % 2 ? 4 : 1) + "\" data-curve-value=\"" + _0x4da26e + "\" value=\"" + _0x4ea349 + "\"></label>").join("") + "</div>\n    " + ["inTangent", "outTangent"].map(_0x1a5535 => "<div class=\"storyboard-3d-director-fields\"><b>" + (_0x1a5535 === "inTangent" ? "入" : "出") + "切线 / 米</b>" + (_0x150426[_0x1a5535] || [0, 0, 0]).map((_0x1b5250, _0x59bf80) => "<label>" + ["X", "Y", "Z"][_0x59bf80] + "<input type=\"number\" step=\"0.1\" data-curve-tangent=\"" + _0x1a5535 + "\" data-axis=\"" + _0x59bf80 + "\" value=\"" + _0x1b5250 + "\"></label>").join("") + "</div>").join("") + "</details>";
}
export class DirectorCurveEditor {
  constructor(_0x258312) {
    this.path = _0x258312;
  }
  change(_0x338ee3) {
    const target = _0x338ee3.target;
    const _0x3441b4 = this.path.selected();
    if (!_0x3441b4 || !target.matches?.("[data-curve-value],[data-curve-tangent]")) {
      return false;
    }
    const _0x52b2bf = Number(target.value);
    if (!Number.isFinite(_0x52b2bf)) {
      return true;
    }
    if (target.dataset.curveValue != null) {
      const _0x513bd3 = [...(_0x3441b4.easingCurve || [0, 0, 1, 1])];
      _0x513bd3[Number(target.dataset.curveValue)] = _0x52b2bf;
      this.path.change({
        easingCurve: _0x513bd3
      });
    } else {
      const curveTangent = target.dataset.curveTangent;
      const _0x16b0f5 = [...(_0x3441b4[curveTangent] || [0, 0, 0])];
      _0x16b0f5[Number(target.dataset.axis)] = _0x52b2bf;
      this.path.change({
        [curveTangent]: _0x16b0f5
      });
    }
    return true;
  }
  key(event) {
    const curveHandle = event.target?.dataset?.curveHandle;
    if (curveHandle == null || !["ArrowLeft", "ArrowRight", "ArrowUp", "ArrowDown"].includes(event.key)) {
      return false;
    }
    const _0x392e25 = [...(this.path.selected()?.easingCurve || [0, 0, 1, 1])];
    const _0x5a89fb = event.key === "ArrowLeft" || event.key === "ArrowRight" ? 0 : 1;
    _0x392e25[Number(curveHandle) * 2 + _0x5a89fb] += event.key === "ArrowLeft" || event.key === "ArrowDown" ? -0.05 : 0.05;
    event.preventDefault();
    event.stopImmediatePropagation();
    this.path.change({
      easingCurve: _0x392e25
    });
    return true;
  }
  down(event) {
    const element_13ce5b = event.target.closest?.("[data-curve-handle]");
    if (!element_13ce5b || event.button !== 0) {
      return false;
    }
    event.preventDefault();
    event.stopImmediatePropagation();
    const _0x41f7a6 = this.path.selected();
    const _0x4126e1 = this.path.identity();
    const _0x3f7f97 = JSON.stringify(_0x41f7a6);
    const ownerSVGElement = element_13ce5b.ownerSVGElement;
    const _0x1394a7 = [...(_0x41f7a6.easingCurve || [0, 0, 1, 1])];
    const _0x24a873 = Number(element_13ce5b.dataset.curveHandle) * 2;
    const boundingClientRect = ownerSVGElement.getBoundingClientRect();
    const abortController = new this.path.timeline.window.AbortController();
    this.cancel?.();
    this.cancel = () => {
      abortController.abort();
      this.cancel = null;
      this.path.timeline.requestRender?.();
    };
    this.path.timeline.window.addEventListener("pointermove", event2 => {
      if (event2.pointerId !== event.pointerId) {
        return;
      }
      _0x1394a7[_0x24a873] = Math.max(0, Math.min(1, ((event2.clientX - boundingClientRect.left) / boundingClientRect.width * 200 - 20) / 160));
      _0x1394a7[_0x24a873 + 1] = Math.max(-4, Math.min(4, (120 - (event2.clientY - boundingClientRect.top) / boundingClientRect.height * 140) / 100));
      element_13ce5b.setAttribute("cx", 20 + _0x1394a7[_0x24a873] * 160);
      element_13ce5b.setAttribute("cy", 120 - _0x1394a7[_0x24a873 + 1] * 100);
      ownerSVGElement.querySelector("[data-curve-line]").setAttribute("d", curvePath(_0x1394a7));
    }, {
      signal: abortController.signal
    });
    this.path.timeline.window.addEventListener("pointercancel", () => this.cancel?.(), {
      signal: abortController.signal
    });
    this.path.timeline.window.addEventListener("pointerup", event_4afcbd => {
      if (event_4afcbd.pointerId !== event.pointerId) {
        return;
      }
      this.cancel?.();
      if (_0x4126e1 === this.path.identity() && _0x3f7f97 === JSON.stringify(this.path.selected())) {
        this.path.change({
          easingCurve: _0x1394a7
        });
      }
    }, {
      signal: abortController.signal
    });
    return true;
  }
}
