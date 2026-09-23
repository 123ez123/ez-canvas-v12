import { canUseLocalAssetCleanup, formatCleanupBytes, scanLocalAssetCleanup, summarizeLocalAssetCleanupScan, trashLocalAssetCleanup } from "../../services/localAssetCleanupService.js";
import { t } from "../../i18n/index.js";
import { showError, showSuccess } from "../../services/toastService.js";
import { createLocalAssetCleanupList } from "./localAssetCleanupList.js";
const text = (_0x423365, _0x2d78da = {}) => t("settings.fileSave.localCleanup." + _0x423365, _0x2d78da);
const runtimeText = (_0x11e1c3, _0x2144a8 = {}) => t("settings.fileSave.cleanupRuntime." + _0x11e1c3, _0x2144a8);
export function initLocalAssetCleanupSettings() {
  const elementById = document.getElementById("localAssetCleanupCard");
  const elementById2 = document.getElementById("btnLocalAssetCleanupScan");
  const elementById3 = document.getElementById("btnLocalAssetCleanupTrash");
  if (!elementById || !elementById2 || !elementById3) {
    return;
  }
  elementById.hidden = !canUseLocalAssetCleanup();
  if (elementById.hidden || elementById.dataset.cleanupInitialized) {
    return;
  }
  elementById.dataset.cleanupInitialized = "true";
  const elementById4 = document.getElementById("localAssetCleanupStatus");
  const elementById5 = document.getElementById("localAssetCleanupCount");
  const elementById6 = document.getElementById("localAssetCleanupSize");
  let response_2d2d75 = null;
  let _0x2ffadf = false;
  const localAssetCleanupList = createLocalAssetCleanupList({
    list: document.getElementById("localAssetCleanupList"),
    toolbar: document.getElementById("localAssetCleanupToolbar"),
    details: document.getElementById("localAssetCleanupDetails"),
    onSelectionChange: _0x2e0381 => {
      elementById3.disabled = _0x2ffadf || !_0x2e0381.length;
    }
  });
  function _0x2f545d(_0x20e1d1, _0x57dad2 = "") {
    elementById4.textContent = _0x20e1d1;
    elementById4.classList.toggle("is-error", _0x57dad2 === "error");
    elementById4.classList.toggle("is-success", _0x57dad2 === "success");
  }
  function _0x2c6224(_0x1ef6ce, _0x23a588) {
    _0x2ffadf = _0x1ef6ce;
    elementById2.disabled = _0x1ef6ce;
    for (const [element_30f1dd, _0x4589e5] of [[elementById2, "scan"], [elementById3, "trash"]]) {
      element_30f1dd.setAttribute("aria-busy", String(_0x1ef6ce && _0x23a588 === _0x4589e5));
      element_30f1dd.textContent = text(_0x1ef6ce && _0x23a588 === _0x4589e5 ? _0x4589e5 + "Busy" : _0x4589e5);
    }
    localAssetCleanupList.setBusy(_0x1ef6ce);
  }
  function _0x127ee8(_0x3d3403) {
    response_2d2d75 = _0x3d3403 ? {
      ..._0x3d3403,
      items: Array.isArray(_0x3d3403.items) ? _0x3d3403.items : []
    } : null;
    elementById5.textContent = String(response_2d2d75?.items.length || 0);
    elementById6.textContent = formatCleanupBytes(response_2d2d75?.orphanBytes);
    localAssetCleanupList.setScan(response_2d2d75);
    if (response_2d2d75) {
      _0x2f545d(summarizeLocalAssetCleanupScan(response_2d2d75), response_2d2d75.ok ? "" : "error");
    }
  }
  _0x127ee8(null);
  _0x2f545d(text("idle"));
  elementById2.addEventListener("click", async () => {
    if (_0x2ffadf) {
      return;
    }
    _0x127ee8(null);
    _0x2c6224(true, "scan");
    _0x2f545d(text("scanning"));
    try {
      _0x127ee8(await scanLocalAssetCleanup());
    } catch (error_16c00b) {
      _0x2f545d(error_16c00b?.message || runtimeText("scanFailed"), "error");
      showError(runtimeText("scanFailedDetail", {
        error: error_16c00b?.message || runtimeText("scanFailed")
      }));
    } finally {
      _0x2c6224(false);
    }
  });
  elementById3.addEventListener("click", async () => {
    if (_0x2ffadf || !response_2d2d75?.ok || response_2d2d75.canTrash === false) {
      return;
    }
    const _0x5073c2 = localAssetCleanupList.selectedItems();
    if (!_0x5073c2.length) {
      return;
    }
    const _0x469939 = window.confirm?.(runtimeText("confirmTrash", {
      count: _0x5073c2.length,
      bytes: formatCleanupBytes(_0x5073c2.reduce((_0x5743cb, _0x32141b) => _0x5743cb + Number(_0x32141b.size || 0), 0))
    }));
    if (!_0x469939) {
      return;
    }
    _0x2c6224(true, "trash");
    _0x2f545d(text("trashing"));
    try {
      const _0xb45f53 = await trashLocalAssetCleanup(response_2d2d75, _0x5073c2.map(_0x41e6a2 => _0x41e6a2.localPath));
      const _0x36855a = _0xb45f53?.skipped?.length || 0;
      const _0x100fae = _0xb45f53?.errors?.length || 0;
      const _0x1d13f2 = runtimeText("trashedMessage", {
        count: _0xb45f53?.trashedCount || 0,
        bytes: formatCleanupBytes(_0xb45f53?.trashedBytes)
      });
      const _0x43e3b9 = _0x36855a || _0x100fae ? runtimeText("trashPartial", {
        message: _0x1d13f2,
        skipped: _0x36855a,
        failed: _0x100fae
      }) : _0x1d13f2;
      _0x127ee8(null);
      try {
        const response_24b84a = await scanLocalAssetCleanup();
        _0x127ee8(response_24b84a);
        _0x2f545d(response_24b84a.ok ? _0x43e3b9 : _0x43e3b9 + "；" + runtimeText("scanIncomplete"), _0x100fae || !response_24b84a.ok ? "error" : "success");
      } catch (error_2013cb) {
        _0x2f545d(runtimeText("refreshFailed", {
          message: _0x43e3b9,
          error: error_2013cb?.message || runtimeText("scanFailed")
        }), "error");
      }
      if (_0x100fae) {
        showError(runtimeText("trashPartialToast"));
      } else {
        showSuccess(_0x43e3b9);
      }
    } catch (error_3fdc2e) {
      _0x127ee8(null);
      _0x2f545d(error_3fdc2e?.message || runtimeText("trashFailed"), "error");
      showError(runtimeText("trashFailedDetail", {
        error: error_3fdc2e?.message || runtimeText("trashFailed")
      }));
    } finally {
      _0x2c6224(false);
    }
  });
}
