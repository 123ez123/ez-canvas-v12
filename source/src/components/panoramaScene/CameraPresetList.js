import { t } from "../../i18n/index.js";
function panoramaSceneText(_0x5afc75, _0x36ef78 = {}) {
  return t("panoramaSceneNode." + _0x5afc75, _0x36ef78);
}
export function createCameraPresetList() {
  const element = document.createElement("div");
  element.className = "panorama-camera-dock";
  element.dataset.uiStop = "1";
  return element;
}
function normalizeCameraSlot(_0x13b070) {
  const _0x273ff9 = Number(_0x13b070);
  if (!Number.isInteger(_0x273ff9)) {
    return null;
  }
  if (_0x273ff9 < 1 || _0x273ff9 > 10) {
    return null;
  }
  return _0x273ff9;
}
function resolveCameraSlotEntries(_0x55ac80 = []) {
  const _0x3c079f = Array.isArray(_0x55ac80) ? _0x55ac80 : [];
  const set = new Set();
  const _0x5ec1db = [];
  _0x3c079f.forEach(_0x3c22ea => {
    const cameraSlot = normalizeCameraSlot(_0x3c22ea?.slot);
    if (!cameraSlot || set.has(cameraSlot)) {
      return;
    }
    set.add(cameraSlot);
    _0x5ec1db.push({
      camera: _0x3c22ea,
      slot: cameraSlot
    });
  });
  _0x3c079f.forEach(_0x2307e8 => {
    if (_0x5ec1db.some(_0x2e12bf => _0x2e12bf.camera?.id === _0x2307e8?.id)) {
      return;
    }
    for (let _0x2279a9 = 1; _0x2279a9 <= 10; _0x2279a9 += 1) {
      if (set.has(_0x2279a9)) {
        continue;
      }
      set.add(_0x2279a9);
      _0x5ec1db.push({
        camera: _0x2307e8,
        slot: _0x2279a9
      });
      break;
    }
  });
  return _0x5ec1db.sort((_0x21e763, _0x3d7f0d) => _0x21e763.slot - _0x3d7f0d.slot);
}
function createCameraButton(_0x39923a, _0x29e3dc, {
  onActivate: _0x1c347d,
  onDelete: _0x53b317,
  onContextMenu: _0x280a30
} = {}) {
  const {
    camera: camera,
    slot: slot
  } = _0x39923a;
  const element = document.createElement("div");
  element.className = "panorama-camera-dock__item";
  element.dataset.cameraId = camera.id;
  element.dataset.cameraSlot = String(slot);
  element.tabIndex = 0;
  const _0x23e801 = slot >= 1 && slot <= 9;
  const _0x2a6d1b = _0x23e801 ? String(slot) : "";
  element.setAttribute("aria-label", camera.name || panoramaSceneText("camera.bookmarkAria", {
    slot: slot
  }));
  const _0x4c40a4 = _0x29e3dc?.viewport?.activeCameraId === camera.id;
  const _0x1ffdae = _0x29e3dc?.selection?.selectedObjectType === "camera" && _0x29e3dc?.selection?.selectedObjectId === camera.id;
  if (_0x4c40a4 || _0x1ffdae) {
    element.classList.add("is-active");
  }
  const element2 = document.createElement("button");
  element2.type = "button";
  element2.className = "panorama-camera-dock__activate";
  element2.setAttribute("aria-label", element.getAttribute("aria-label") || "");
  const element3 = document.createElement("span");
  element3.className = "panorama-camera-dock__number";
  element3.textContent = _0x2a6d1b;
  element2.appendChild(element3);
  const element4 = document.createElement("button");
  element4.type = "button";
  element4.className = "panorama-camera-dock__delete";
  element4.textContent = "×";
  element4.hidden = true;
  element4.setAttribute("aria-label", panoramaSceneText("camera.deleteBookmark"));
  element2.appendChild(element4);
  element2.addEventListener("click", event_4e1ffe => {
    event_4e1ffe.preventDefault();
    event_4e1ffe.stopPropagation();
    _0x1c347d?.(camera.id, slot);
  });
  element2.addEventListener("keydown", event => {
    if (event.key !== "Enter" && event.key !== " ") {
      return;
    }
    event.preventDefault();
    event.stopPropagation();
    _0x1c347d?.(camera.id, slot);
  });
  element.addEventListener("click", () => _0x1c347d?.(camera.id, slot));
  element.addEventListener("keydown", event => {
    if (event.key !== "Enter" && event.key !== " ") {
      return;
    }
    event.preventDefault();
    _0x1c347d?.(camera.id, slot);
  });
  element.addEventListener("mouseenter", () => {
    element4.hidden = false;
  });
  element.addEventListener("mouseleave", () => {
    element4.hidden = true;
  });
  element4.addEventListener("click", event_59f787 => {
    event_59f787.preventDefault();
    event_59f787.stopPropagation();
    _0x53b317?.(camera.id, slot);
  });
  element.addEventListener("contextmenu", event => {
    event.preventDefault();
    event.stopPropagation();
    _0x280a30?.({
      cameraId: camera.id,
      slot: slot,
      clientX: event.clientX,
      clientY: event.clientY
    });
  });
  element.appendChild(element2);
  return element;
}
export function renderCameraPresetList(element_1d9103, _0x4cded9, {
  onActivate: _0x4b3ac3,
  onDelete: _0x1aada1,
  onContextMenu: _0x2cf25d
} = {}) {
  if (!element_1d9103) {
    return;
  }
  const _0x27b28a = Array.isArray(_0x4cded9?.cameras) ? _0x4cded9.cameras : [];
  const cameraSlotEntries = resolveCameraSlotEntries(_0x27b28a);
  element_1d9103.replaceChildren();
  element_1d9103.classList.toggle("is-visible", cameraSlotEntries.length > 0);
  cameraSlotEntries.forEach(_0x1d416a => {
    element_1d9103.appendChild(createCameraButton(_0x1d416a, _0x4cded9, {
      onActivate: _0x4b3ac3,
      onDelete: _0x1aada1,
      onContextMenu: _0x2cf25d
    }));
  });
}
