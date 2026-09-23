import { startLoading, stopLoading } from "./loadingOverlay.js";
function element(_0x5dab18, _0xfdd9db) {
  const element2 = document.createElement(_0x5dab18);
  element2.className = _0xfdd9db;
  return element2;
}
export function syncTaskElements(_0x44d569, _0x8c52d2) {
  const set = new Set(_0x8c52d2);
  for (const _0x4d7de3 of [..._0x44d569.children]) {
    if (!set.has(_0x4d7de3)) {
      _0x44d569.removeChild(_0x4d7de3);
    }
  }
  _0x8c52d2.forEach((_0x5ba9b0, _0x39bd0d) => {
    if (_0x44d569.children[_0x39bd0d] !== _0x5ba9b0) {
      _0x44d569.insertBefore(_0x5ba9b0, _0x44d569.children[_0x39bd0d] || null);
    }
  });
}
export function createTaskCardView(_0x1d3925) {
  const element_5cfb76 = element("article", "v2-task-card");
  element_5cfb76.dataset.taskId = _0x1d3925;
  const _0x4e1539 = element("div", "v2-task-card-header");
  const _0x3c9bb3 = element("div", "v2-task-card-main");
  const _0x2f37cb = element("div", "v2-task-card-title");
  const _0x1fad64 = element("div", "v2-task-card-context");
  const _0x4b26ab = element("div", "v2-task-card-meta");
  const _0x1b7368 = element("span", "v2-task-status");
  const element_152687 = element("div", "v2-task-progress");
  const _0x2615bf = element("div", "v2-task-progress-fill");
  const _0x979eb4 = element("div", "v2-task-card-error");
  const _0x5957c1 = element("div", "v2-task-card-context");
  const _0x566fac = element("div", "v2-task-card-actions");
  const map = new Map();
  const element_446172 = element("div", "v2-task-thumbnail");
  const _0x1e14d2 = element("img", "v2-task-thumbnail-image");
  _0x1e14d2.alt = "";
  _0x1e14d2.decoding = "async";
  _0x1e14d2.draggable = false;
  _0x1e14d2.hidden = true;
  const element_145314 = element("span", "v2-task-thumbnail-fallback");
  element_145314.setAttribute("aria-hidden", "true");
  const _0x39d08e = element("span", "v2-task-thumbnail-count");
  const _0x2b9eb8 = {
    wrap: element_446172,
    image: _0x1e14d2,
    src: ""
  };
  element_446172.append(element_145314, _0x1e14d2, _0x39d08e);
  element_152687.append(_0x2615bf);
  _0x3c9bb3.append(_0x2f37cb, _0x1fad64, _0x4b26ab);
  _0x4e1539.append(element_446172, _0x3c9bb3, _0x1b7368);
  element_5cfb76.append(_0x4e1539, element_152687, _0x979eb4, _0x5957c1, _0x566fac);
  return {
    card: element_5cfb76,
    thumbnail: _0x2b9eb8,
    update(response_1fed94) {
      element_446172.hidden = !response_1fed94.thumbnail;
      _0x2b9eb8.src = response_1fed94.thumbnail?.src || "";
      element_446172.setAttribute("aria-label", response_1fed94.thumbnailLabel || "");
      element_446172.setAttribute("role", "img");
      element_145314.textContent = {
        image: "▧",
        video: "▷",
        audio: "♫",
        text: "≡"
      }[response_1fed94.thumbnail?.kind] || "▧";
      _0x39d08e.textContent = response_1fed94.thumbnail?.count > 1 ? String(response_1fed94.thumbnail.count) : "";
      _0x39d08e.hidden = !_0x39d08e.textContent;
      _0x2f37cb.textContent = response_1fed94.title;
      _0x1fad64.textContent = response_1fed94.context;
      _0x1fad64.hidden = !response_1fed94.context;
      _0x4b26ab.textContent = response_1fed94.meta;
      _0x1b7368.textContent = response_1fed94.statusLabel;
      _0x1b7368.className = "v2-task-status v2-task-status--" + response_1fed94.status;
      _0x979eb4.textContent = response_1fed94.error;
      _0x979eb4.hidden = !response_1fed94.error;
      _0x5957c1.textContent = response_1fed94.remoteId ? "API ID: " + response_1fed94.remoteId : "";
      _0x5957c1.hidden = !response_1fed94.remoteId;
      element_5cfb76.setAttribute("aria-busy", String(response_1fed94.active));
      element_152687.hidden = !response_1fed94.active;
      element_152687.setAttribute("role", "progressbar");
      element_152687.setAttribute("aria-label", response_1fed94.statusLabel);
      if (response_1fed94.active && response_1fed94.progress === null) {
        _0x2615bf.hidden = true;
        element_152687.removeAttribute("aria-valuenow");
        startLoading(element_152687);
      } else {
        stopLoading(element_152687);
        _0x2615bf.hidden = false;
        _0x2615bf.style.width = Math.round((response_1fed94.progress || 0) * 100) + "%";
        element_152687.setAttribute("aria-valuenow", String(Math.round((response_1fed94.progress || 0) * 100)));
      }
      const _0x4d50d5 = response_1fed94.actions.map(_0x41d92e => {
        let element_4e753e = map.get(_0x41d92e.id);
        if (!element_4e753e) {
          element_4e753e = element("button", "v2-task-card-action");
          element_4e753e.type = "button";
          element_4e753e.dataset.taskAction = _0x41d92e.id;
          element_4e753e.dataset.taskId = _0x1d3925;
          map.set(_0x41d92e.id, element_4e753e);
        }
        element_4e753e.className = "v2-task-card-action" + (_0x41d92e.danger ? " v2-task-card-action--danger" : "");
        if (element_4e753e.textContent !== _0x41d92e.label) {
          element_4e753e.textContent = _0x41d92e.label;
        }
        element_4e753e.disabled = _0x41d92e.pending === true;
        element_4e753e.setAttribute("aria-busy", String(_0x41d92e.pending === true));
        element_4e753e.dataset.localPath = _0x41d92e.localPath || "";
        if (_0x41d92e.pending) {
          startLoading(element_4e753e);
        } else {
          stopLoading(element_4e753e);
        }
        return element_4e753e;
      });
      syncTaskElements(_0x566fac, _0x4d50d5);
      _0x566fac.hidden = !_0x4d50d5.length;
    }
  };
}
