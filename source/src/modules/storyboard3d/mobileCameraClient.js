import { publishDirectorMobilePose } from "../../../api/directorMobileClientApi.js";
const token = location.hash.slice(1);
const status = document.querySelector("#status");
const look = document.querySelector("#look");
let translation = [0, 0, 0];
let rotation = [0, 0, 0];
let origin = null;
let dirty = true;
let sequence = Date.now();
let sending = false;
const radians = _0x17e020 => (Number(_0x17e020) || 0) * Math.PI / 180;
const wrapped = _0x1ec7c3 => Math.atan2(Math.sin(_0x1ec7c3), Math.cos(_0x1ec7c3));
document.querySelectorAll("[data-move]").forEach(element_9a3a98 => element_9a3a98.addEventListener("click", () => {
  const [_0x235d90, _0xbef028] = element_9a3a98.dataset.move.split(",").map(Number);
  translation[_0x235d90] = Math.max(-100, Math.min(100, translation[_0x235d90] + _0xbef028));
  dirty = true;
}));
document.querySelector("#reset").addEventListener("click", () => {
  origin = null;
  translation = [0, 0, 0];
  rotation = [0, 0, 0];
  dirty = true;
});
let gesture = null;
let gyroEnabled = false;
look.addEventListener("keydown", event => {
  if (!["ArrowLeft", "ArrowRight", "ArrowUp", "ArrowDown"].includes(event.key)) {
    return;
  }
  event.preventDefault();
  rotation[event.key === "ArrowLeft" || event.key === "ArrowRight" ? 1 : 0] += ["ArrowLeft", "ArrowUp"].includes(event.key) ? 0.03 : -0.03;
  rotation = rotation.map(wrapped);
  dirty = true;
});
look.addEventListener("pointerdown", event => {
  gesture = {
    x: event.clientX,
    y: event.clientY,
    rotation: [...rotation]
  };
  look.setPointerCapture(event.pointerId);
});
look.addEventListener("pointermove", event => {
  if (!gesture) {
    return;
  }
  rotation = [Math.max(-1.5, Math.min(1.5, gesture.rotation[0] - (event.clientY - gesture.y) * 0.005)), wrapped(gesture.rotation[1] - (event.clientX - gesture.x) * 0.005), gesture.rotation[2]];
  dirty = true;
});
for (const name of ["pointerup", "pointercancel", "lostpointercapture"]) {
  look.addEventListener(name, () => {
    gesture = null;
  });
}
document.querySelector("#gyro").addEventListener("click", async () => {
  if (gyroEnabled) {
    return;
  }
  if (!window.isSecureContext) {
    status.textContent = "陀螺仪需要可信 HTTPS 连接；当前可使用触控控制。";
    return;
  }
  try {
    const DeviceOrientationEvent = window.DeviceOrientationEvent;
    if (!DeviceOrientationEvent) {
      throw new Error("当前设备不支持方向传感器。");
    }
    if (typeof DeviceOrientationEvent.requestPermission === "function" && (await DeviceOrientationEvent.requestPermission()) !== "granted") {
      throw new Error("未获得传感器权限。");
    }
    window.addEventListener("deviceorientation", _0x128f6c => {
      if (_0x128f6c.alpha == null || _0x128f6c.beta == null || _0x128f6c.gamma == null) {
        return;
      }
      const _0x2d3016 = [radians(_0x128f6c.beta), radians(_0x128f6c.alpha), radians(_0x128f6c.gamma)];
      origin ||= _0x2d3016;
      rotation = _0x2d3016.map((_0x5bec11, _0x392fc2) => wrapped(_0x5bec11 - origin[_0x392fc2]));
      dirty = true;
    });
    gyroEnabled = true;
    status.textContent = "陀螺仪已开启，可重新校准零位。";
  } catch (error_49c1be) {
    status.textContent = error_49c1be.message;
  }
});
const timer = setInterval(async () => {
  if (!dirty || sending || !token) {
    return;
  }
  sending = true;
  dirty = false;
  try {
    await publishDirectorMobilePose(token, {
      translation: translation,
      rotation: rotation,
      seq: ++sequence
    });
  } catch (error_192fa4) {
    status.textContent = error_192fa4.message;
  } finally {
    sending = false;
  }
}, 80);
window.addEventListener("pagehide", () => clearInterval(timer), {
  once: true
});
