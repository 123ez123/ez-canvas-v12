import { onLocaleChange, t } from "../../i18n/index.js";
import { isModelProviderPubliclyListed } from "../../manifests/modelCatalogVisibility.js";
import { listFocusableElements } from "../../utils/focusTrap.js";
import { setModelServiceSettingsSearchCards } from "./modelServiceSettingsNavigator.js";
function isSearchable(element_536e06, _0x5b0c8a) {
  const _0x44c618 = element_536e06.closest("[data-model-service-provider]");
  if (_0x44c618 && !isModelProviderPubliclyListed(_0x44c618.dataset.modelServiceProvider)) {
    return false;
  }
  for (let element_1aeebb = element_536e06; element_1aeebb && element_1aeebb !== _0x5b0c8a; element_1aeebb = element_1aeebb.parentElement) {
    if (element_1aeebb.hidden && !element_1aeebb.classList.contains("model-service-provider-detail")) {
      return false;
    }
    if (element_1aeebb.classList.contains("dev-mode-only") && !_0x5b0c8a.ownerDocument.body.classList.contains("dev-mode")) {
      return false;
    }
  }
  return true;
}
export function collectSettingsSearchEntries(element_1f5a0a) {
  const _0x186f32 = [];
  element_1f5a0a.querySelectorAll(".settings-pane:not(#pane-search)").forEach(element_487aa6 => {
    const _0x51bd67 = element_487aa6.id.replace(/^pane-/, "");
    const _0x2c2d14 = element_487aa6.querySelector(".settings-pane-title")?.textContent.trim() || "";
    const _0x5961cd = element_487aa6.querySelector(".settings-pane-body") || element_487aa6;
    _0x186f32.push({
      paneName: _0x51bd67,
      category: _0x2c2d14,
      title: _0x2c2d14,
      description: "",
      target: _0x5961cd
    });
    element_487aa6.querySelectorAll(".settings-label, .settings-card-title, .sc-label").forEach(element_4166e2 => {
      if (!isSearchable(element_4166e2, element_487aa6)) {
        return;
      }
      const element_17e0df = element_487aa6.dataset.settingsSearchScope === "pane" ? _0x5961cd : element_4166e2.closest("[data-model-service-provider], .settings-section") || _0x5961cd;
      const _0xbbfb98 = element_4166e2.textContent.trim();
      const _0x33aebd = Array.from(element_17e0df.querySelectorAll(".settings-desc[data-i18n]")).map(_0xfb8ed5 => _0xfb8ed5.textContent.trim()).join(" ");
      const _0x1dfe0b = element_4166e2.closest(".settings-card")?.querySelector(".settings-card-title")?.textContent.trim();
      const _0x4b8e4d = _0x1dfe0b && _0x1dfe0b !== _0xbbfb98 ? _0x2c2d14 + " · " + _0x1dfe0b : _0x2c2d14;
      if (_0xbbfb98) {
        _0x186f32.push({
          paneName: _0x51bd67,
          category: _0x4b8e4d,
          title: _0xbbfb98,
          description: _0x33aebd,
          target: element_17e0df
        });
      }
    });
  });
  return _0x186f32;
}
export function initSettingsSearch({
  root: element_1809fb,
  activatePane: _0x465537
}) {
  const element_784d90 = element_1809fb?.querySelector?.("#settingsSearchInput");
  const element_247b97 = element_1809fb?.querySelector?.("#settingsSearchResults");
  const _0x2eac9f = element_1809fb?.querySelector?.("#settingsSearchStatus");
  if (!element_784d90 || !element_247b97 || !_0x2eac9f) {
    return null;
  }
  let _0x9302c6 = "general";
  let _0x298453 = false;
  let _0x1accb0 = false;
  const _0x39e3e1 = Array.from(element_1809fb.querySelectorAll(".settings-pane:not(#pane-search)"));
  const set = new Set();
  const map = new Map();
  const _0x4b4992 = () => {
    set.forEach(element_1f15a2 => element_1f15a2.classList.remove("is-settings-search-hidden"));
    set.clear();
    _0x39e3e1.forEach(element_965331 => element_965331.classList.remove("is-settings-search-match"));
  };
  const _0x49193c = (_0x27f5a5, _0x53ccc8) => {
    if (_0x53ccc8.has(_0x27f5a5)) {
      return;
    }
    for (const element_2d98ef of _0x27f5a5.children) {
      if (Array.from(_0x53ccc8).some(_0x1ab469 => element_2d98ef === _0x1ab469 || element_2d98ef.contains(_0x1ab469))) {
        _0x49193c(element_2d98ef, _0x53ccc8);
      } else {
        element_2d98ef.classList.add("is-settings-search-hidden");
        set.add(element_2d98ef);
      }
    }
  };
  const _0xc11e3 = ({
    restore = true
  } = {}) => {
    element_784d90.value = "";
    _0x2eac9f.textContent = "";
    _0x4b4992();
    element_1809fb.classList.remove("is-settings-searching");
    if (_0x298453) {
      setModelServiceSettingsSearchCards(null);
    }
    if (_0x298453 && restore) {
      _0x465537(_0x9302c6);
    }
    map.forEach(({
      top: _0x3f6fec,
      left: _0x5900e1
    }, _0x2afa54) => {
      _0x2afa54.scrollTop = _0x3f6fec;
      _0x2afa54.scrollLeft = _0x5900e1;
    });
    map.clear();
    _0x298453 = false;
  };
  const _0x1676e7 = () => {
    if (_0x1accb0) {
      return;
    }
    const _0xb92a0d = element_784d90.value.trim().toLocaleLowerCase();
    if (!_0xb92a0d) {
      _0xc11e3({
        restore: true
      });
      return;
    }
    if (!_0x298453) {
      _0x9302c6 = element_1809fb.querySelector(".settings-nav-item.active")?.dataset.pane || "general";
      _0x39e3e1.forEach(element_393799 => {
        const _0x571189 = element_393799.querySelector(".settings-pane-body");
        if (_0x571189) {
          map.set(_0x571189, {
            top: _0x571189.scrollTop,
            left: _0x571189.scrollLeft
          });
        }
      });
      _0x298453 = true;
    }
    const _0x2e81e1 = _0xb92a0d.split(/\s+/);
    const _0x4513c4 = collectSettingsSearchEntries(element_1809fb).filter(_0x36e2bc => {
      const _0x2efb04 = (_0x36e2bc.category + " " + _0x36e2bc.title + " " + _0x36e2bc.description).toLocaleLowerCase();
      return _0x2e81e1.every(_0x10de7b => _0x2efb04.includes(_0x10de7b));
    });
    _0x4b4992();
    const set2 = new Set(_0x4513c4.map(_0x3df175 => _0x3df175.target));
    set2.forEach(_0x1ab87c => {
      if (Array.from(set2).some(_0x510b1b => _0x510b1b !== _0x1ab87c && _0x510b1b.contains(_0x1ab87c))) {
        set2.delete(_0x1ab87c);
      }
    });
    const set3 = new Set();
    _0x39e3e1.forEach(element_36ef1b => {
      const set4 = new Set(Array.from(set2).filter(_0x912d20 => element_36ef1b.contains(_0x912d20)));
      if (!set4.size) {
        return;
      }
      element_36ef1b.classList.add("is-settings-search-match");
      element_36ef1b.querySelectorAll("[data-model-service-provider]").forEach(_0x26fb2e => {
        if (Array.from(set4).some(_0x1ee7f4 => _0x1ee7f4 === _0x26fb2e || _0x1ee7f4.contains(_0x26fb2e))) {
          set3.add(_0x26fb2e);
        }
      });
      const _0x3057d4 = element_36ef1b.querySelector(".settings-pane-body");
      if (_0x3057d4) {
        _0x49193c(_0x3057d4, set4);
      }
    });
    setModelServiceSettingsSearchCards(set3);
    element_1809fb.classList.add("is-settings-searching");
    element_247b97.scrollTop = 0;
    _0x2eac9f.textContent = set2.size ? t("settings.search.count", {
      count: set2.size
    }) : t("settings.search.empty");
    _0x465537("search");
  };
  const _0x3d2ced = event => {
    if (event.defaultPrevented || event.isComposing || _0x1accb0) {
      return;
    }
    if (event.key === "Escape" && _0x298453) {
      event.preventDefault();
      event.stopPropagation();
      _0xc11e3({
        restore: true
      });
      element_784d90.focus({
        preventScroll: true
      });
    } else if (event.key === "ArrowDown" && event.target === element_784d90 && _0x298453) {
      event.preventDefault();
      listFocusableElements(element_247b97)[0]?.focus();
    }
  };
  const _0x3895cc = () => {
    _0x1accb0 = true;
  };
  const _0x2d7ee0 = () => {
    _0x1accb0 = false;
    _0x1676e7();
  };
  element_784d90.addEventListener("input", _0x1676e7);
  element_784d90.addEventListener("compositionstart", _0x3895cc);
  element_784d90.addEventListener("compositionend", _0x2d7ee0);
  element_784d90.addEventListener("keydown", _0x3d2ced);
  element_247b97.addEventListener("keydown", _0x3d2ced);
  const _0x49f3ff = onLocaleChange(() => queueMicrotask(() => {
    if (_0x298453) {
      _0x1676e7();
    }
  }));
  return {
    clear: _0xc11e3,
    destroy() {
      _0xc11e3({
        restore: true
      });
      element_784d90.removeEventListener("input", _0x1676e7);
      element_784d90.removeEventListener("compositionstart", _0x3895cc);
      element_784d90.removeEventListener("compositionend", _0x2d7ee0);
      element_784d90.removeEventListener("keydown", _0x3d2ced);
      element_247b97.removeEventListener("keydown", _0x3d2ced);
      _0x49f3ff?.();
    }
  };
}
