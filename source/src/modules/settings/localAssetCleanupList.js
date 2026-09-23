import { t } from "../../i18n/index.js";
import { formatCleanupBytes } from "../../services/localAssetCleanupService.js";
const PAGE_SIZE = 50;
const text = (_0x4cd846, _0x30472b = {}) => t("settings.fileSave.cleanupRuntime." + _0x4cd846, _0x30472b);
export function createLocalAssetCleanupList({
  list: element_2df221,
  toolbar: element_4c629b,
  details: _0xd0c756,
  onSelectionChange: _0x10c707
}) {
  let _0x1ea1ff = null;
  let _0x44fcd4 = 0;
  let _0x249ad0 = false;
  const set = new Set();
  const map = new Map();
  const element = document.createElement("span");
  element.className = "settings-desc";
  element.setAttribute("aria-live", "polite");
  element_4c629b.appendChild(element);
  function _0x188736(_0x4d79da, _0x57efd6) {
    const element2 = document.createElement("button");
    element2.type = "button";
    element2.className = "settings-save-btn settings-btn-ghost";
    element2.textContent = text(_0x4d79da);
    element2.dataset.cleanupAction = _0x4d79da;
    element2.addEventListener("click", () => {
      if (!element2.disabled) {
        _0x57efd6();
      }
    });
    element_4c629b.appendChild(element2);
    return element2;
  }
  const _0x5cab88 = () => (_0x1ea1ff?.items || []).slice(_0x44fcd4 * PAGE_SIZE, (_0x44fcd4 + 1) * PAGE_SIZE);
  const _0x54d968 = () => (_0x1ea1ff?.items || []).filter(_0x8750f6 => set.has(_0x8750f6.localPath));
  const _0x37c454 = _0x188736("selectPage", () => {
    _0x5cab88().forEach(_0x3ef92b => set.add(_0x3ef92b.localPath));
    _0x2206ec();
  });
  const _0xe3fc17 = _0x188736("clearSelection", () => {
    set.clear();
    _0x2206ec();
  });
  const _0x246be4 = _0x188736("previousPage", () => {
    _0x44fcd4--;
    _0x28c3b2();
  });
  const element2 = document.createElement("span");
  element2.className = "settings-desc";
  element_4c629b.appendChild(element2);
  const _0x3df5f6 = _0x188736("nextPage", () => {
    _0x44fcd4++;
    _0x28c3b2();
  });
  function _0x2206ec() {
    const _0x13c648 = _0x54d968();
    const _0x15d728 = _0x1ea1ff?.ok === true && _0x1ea1ff?.canTrash !== false && !_0x249ad0;
    element.textContent = text("selectedSummary", {
      count: _0x13c648.length,
      bytes: formatCleanupBytes(_0x13c648.reduce((_0x429e7e, _0x4c6c2b) => _0x429e7e + Number(_0x4c6c2b.size || 0), 0))
    });
    _0x37c454.disabled = !_0x15d728 || !_0x5cab88().length;
    _0xe3fc17.disabled = _0x249ad0 || !set.size;
    _0x246be4.disabled = _0x249ad0 || _0x44fcd4 === 0;
    _0x3df5f6.disabled = _0x249ad0 || (_0x44fcd4 + 1) * PAGE_SIZE >= (_0x1ea1ff?.items?.length || 0);
    element2.textContent = text("pageSummary", {
      page: _0x44fcd4 + 1,
      pages: Math.max(1, Math.ceil((_0x1ea1ff?.items?.length || 0) / PAGE_SIZE))
    });
    for (const [_0x4aa6e8, _0x388398] of map) {
      _0x388398.checked = set.has(_0x4aa6e8);
      _0x388398.disabled = !_0x15d728;
    }
    _0x10c707(_0x15d728 ? _0x13c648 : []);
  }
  function _0x28c3b2() {
    map.clear();
    element_2df221.replaceChildren();
    element_2df221.hidden = !_0x1ea1ff?.items?.length;
    element_4c629b.hidden = element_2df221.hidden;
    for (const _0x57971a of _0x5cab88()) {
      const element3 = document.createElement("label");
      element3.className = "settings-local-cleanup-item";
      const element4 = document.createElement("input");
      element4.type = "checkbox";
      element4.className = "settings-local-cleanup-checkbox";
      element4.setAttribute("aria-label", text("selectFile", {
        path: _0x57971a.localPath
      }));
      element4.addEventListener("change", () => {
        if (element4.disabled) {
          return;
        }
        if (element4.checked) {
          set.add(_0x57971a.localPath);
        } else {
          set.delete(_0x57971a.localPath);
        }
        _0x2206ec();
      });
      map.set(_0x57971a.localPath, element4);
      const element5 = document.createElement("div");
      element5.className = "settings-local-cleanup-info";
      const element6 = document.createElement("div");
      element6.className = "settings-local-cleanup-filename";
      element6.textContent = _0x57971a.localPath.split("/").pop();
      const element7 = document.createElement("div");
      element7.className = "settings-local-cleanup-path";
      element7.textContent = _0x57971a.absolutePath || _0x57971a.localPath;
      element7.dataset.tooltip = element7.textContent;
      element7.dataset.tooltipOverflow = "true";
      element5.appendChild(element6);
      element5.appendChild(element7);
      const element8 = document.createElement("span");
      element8.className = "settings-local-cleanup-meta";
      const _0x4cfacf = ["image", "video", "audio", "waveform"].includes(_0x57971a.kind) ? _0x57971a.kind : "media";
      element8.textContent = text("kinds." + _0x4cfacf) + " · " + formatCleanupBytes(_0x57971a.size);
      element3.appendChild(element4);
      element3.appendChild(element5);
      element3.appendChild(element8);
      element_2df221.appendChild(element3);
    }
    element_2df221.scrollTop = 0;
    _0x2206ec();
  }
  return {
    selectedItems: _0x54d968,
    setBusy(_0xc31385) {
      _0x249ad0 = _0xc31385;
      _0x2206ec();
    },
    setScan(_0x2c379f) {
      _0x1ea1ff = _0x2c379f;
      set.clear();
      _0x44fcd4 = 0;
      const coverage = _0x1ea1ff?.coverage;
      const _0x4c8bf4 = _0x1ea1ff ? [text("scopeNotice")] : [];
      if (coverage) {
        _0x4c8bf4.push(text("scopeProjects", {
          count: coverage.projectFiles || 0,
          path: coverage.canvasDirectory || "—"
        }));
        for (const _0x3d8730 of coverage.mediaDirectories || []) {
          _0x4c8bf4.push(_0x3d8730.prefix + " → " + _0x3d8730.path);
        }
      }
      for (const _0x2f4944 of _0x1ea1ff?.warnings || []) {
        _0x4c8bf4.push(_0x2f4944.source + ": " + _0x2f4944.message);
      }
      _0xd0c756.textContent = _0x4c8bf4.join("\n");
      _0xd0c756.hidden = !_0x4c8bf4.length;
      _0x28c3b2();
    }
  };
}
