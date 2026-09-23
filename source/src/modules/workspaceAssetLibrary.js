import { getAssetMentionCandidates, getAssetMentionLibrarySettings } from "./assetMentionRegistry.js";
import { DEFAULT_MATERIAL_LIBRARY_CATEGORIES, getMaterialFolderAssetCounts, getMaterialLibraryGroups, normalizeMaterialFolderParents } from "./materialLibraryPolicy.js";
const MEDIA_LABELS = Object.freeze({
  image: "图片",
  video: "视频",
  audio: "音频",
  text: "文本"
});
function normalizeText(_0x146490) {
  return String(_0x146490 ?? "").trim();
}
function normalizeCategoryKey(_0x1d414e) {
  return normalizeText(_0x1d414e).toLocaleLowerCase();
}
function escapeHtml(_0x1c6c52) {
  return String(_0x1c6c52 ?? "").replaceAll("&", "&amp;").replaceAll("<", "&lt;").replaceAll(">", "&gt;").replaceAll("\"", "&quot;").replaceAll("'", "&#39;");
}
function resolveAssetCategory(_0x49252f = {}) {
  return normalizeText(_0x49252f.category || _0x49252f.assetCategory) || "其他";
}
function formatCategoryLabel(_0x51c0e5) {
  if (normalizeText(_0x51c0e5) === "Others") {
    return "其他";
  } else {
    return normalizeText(_0x51c0e5);
  }
}
function createCategoryValueMap(_0x4fc5de = {}) {
  return new Map(Object.entries(_0x4fc5de && typeof _0x4fc5de === "object" ? _0x4fc5de : {}).map(([_0x1d6487, _0x2a7a12]) => [normalizeCategoryKey(_0x1d6487), normalizeText(_0x2a7a12)]).filter(([_0x2c08ef, _0x4112c8]) => _0x2c08ef && _0x4112c8));
}
function activateWorkspaceAssetLibraryImages(_0xd8d714) {
  _0xd8d714?.querySelectorAll?.(":scope > .workspace-asset-library-grid [data-workspace-asset-library-image]")?.forEach?.(_0x3d9ca5 => {
    _0x3d9ca5.loading = "eager";
  });
}
export function handleWorkspaceAssetLibraryImageError(_0x3650d5) {
  const target = _0x3650d5?.target;
  const text = normalizeText(target?.getAttribute?.("data-workspace-asset-library-fallback-src"));
  if (!text) {
    return false;
  }
  target.removeAttribute?.("data-workspace-asset-library-fallback-src");
  if (normalizeText(target.getAttribute?.("src")) === text) {
    return false;
  }
  target.loading = "eager";
  target.setAttribute?.("src", text);
  return true;
}
export function getWorkspaceAssetLibraryMediaLabel(_0xf3ebfb) {
  return MEDIA_LABELS[normalizeText(_0xf3ebfb).toLocaleLowerCase()] || "素材";
}
export function buildWorkspaceAssetLibraryItems({
  allowedTypes = ["image"],
  limit = 0
} = {}) {
  const assetMentionCandidates = getAssetMentionCandidates({
    allowedTypes: allowedTypes
  });
  const _0x2373a0 = Number(limit) > 0 ? assetMentionCandidates.slice(0, Math.trunc(Number(limit))) : assetMentionCandidates;
  return _0x2373a0.map(_0x27c8a1 => {
    const text = normalizeText(_0x27c8a1.thumbUrl);
    const text2 = normalizeText(_0x27c8a1.url) || text;
    const text3 = normalizeText(_0x27c8a1.category || _0x27c8a1.assetCategory) || "其他";
    return {
      id: "library-" + _0x27c8a1.assetId + "-" + _0x27c8a1.itemIndex,
      sourceAssetId: _0x27c8a1.assetId,
      sourceItemIndex: _0x27c8a1.itemIndex,
      kind: "library",
      mediaKind: _0x27c8a1.type,
      category: text3,
      assetCategory: text3,
      name: _0x27c8a1.name || _0x27c8a1.assetName || "素材",
      assetName: _0x27c8a1.assetName || "未分组素材",
      role: getWorkspaceAssetLibraryMediaLabel(_0x27c8a1.type) + "素材",
      occurrences: "来自总素材",
      description: _0x27c8a1.assetName ? "来自素材组「" + _0x27c8a1.assetName + "」" : "来自总素材",
      prompt: "",
      imageUrl: text2,
      thumbnailUrl: text,
      sourceUrl: text2,
      isLibraryAsset: true
    };
  });
}
export function buildWorkspaceAssetLibraryHierarchy({
  assets = [],
  categories = null,
  displayNames = null,
  parents = null
} = {}) {
  const assetMentionLibrarySettings = getAssetMentionLibrarySettings();
  const _0x3d7c17 = Array.isArray(categories) ? categories : assetMentionLibrarySettings.categories;
  const _0x5e6792 = displayNames && typeof displayNames === "object" ? displayNames : assetMentionLibrarySettings.displayNames;
  const _0x10f543 = parents && typeof parents === "object" ? parents : assetMentionLibrarySettings.parents;
  const _0x39d9a6 = (Array.isArray(assets) ? assets : []).map(_0x21edad => ({
    ..._0x21edad,
    category: resolveAssetCategory(_0x21edad)
  }));
  const materialLibraryGroups = getMaterialLibraryGroups({
    assets: _0x39d9a6,
    categories: _0x3d7c17.length ? _0x3d7c17 : DEFAULT_MATERIAL_LIBRARY_CATEGORIES,
    categoryKey: normalizeCategoryKey
  });
  const materialFolderParents = normalizeMaterialFolderParents({
    parents: _0x10f543,
    userCategories: Object.keys(_0x10f543 || {}),
    allCategories: materialLibraryGroups.map(_0x45680d => _0x45680d.category),
    categoryKey: normalizeCategoryKey
  });
  const categoryValueMap = createCategoryValueMap(materialFolderParents);
  const categoryValueMap2 = createCategoryValueMap(_0x5e6792);
  const materialFolderAssetCounts = getMaterialFolderAssetCounts({
    groups: materialLibraryGroups,
    parents: materialFolderParents,
    categoryKey: normalizeCategoryKey
  });
  const _0x2beeaa = materialLibraryGroups.map(_0x2500f7 => {
    const assetCategory = resolveAssetCategory(_0x2500f7);
    const categoryKey = normalizeCategoryKey(assetCategory);
    return {
      category: assetCategory,
      label: categoryValueMap2.get(categoryKey) || formatCategoryLabel(assetCategory),
      count: materialFolderAssetCounts.get(categoryKey) ?? _0x2500f7.assets.length,
      assets: _0x2500f7.assets,
      children: []
    };
  });
  const map = new Map(_0x2beeaa.map(_0x26c3b3 => [normalizeCategoryKey(_0x26c3b3.category), _0x26c3b3]));
  const _0x1284b2 = [];
  _0x2beeaa.forEach(_0x3e44cb => {
    const _0x4d6746 = map.get(normalizeCategoryKey(categoryValueMap.get(normalizeCategoryKey(_0x3e44cb.category))));
    if (_0x4d6746 && _0x4d6746 !== _0x3e44cb) {
      _0x4d6746.children.push(_0x3e44cb);
    } else {
      _0x1284b2.push(_0x3e44cb);
    }
  });
  const _0x47c4ab = _0x3917f5 => {
    _0x3917f5.children = _0x3917f5.children.filter(_0x47c4ab);
    return _0x3917f5.assets.length > 0 || _0x3917f5.children.length > 0;
  };
  return _0x1284b2.filter(_0x47c4ab);
}
export function renderWorkspaceAssetLibraryGroups({
  assets = [],
  expandedCategories = [],
  renderAsset = () => ""
} = {}) {
  const set = new Set((Array.isArray(expandedCategories) ? expandedCategories : []).map(normalizeCategoryKey).filter(Boolean));
  const workspaceAssetLibraryHierarchy = buildWorkspaceAssetLibraryHierarchy({
    assets: assets
  });
  if (!workspaceAssetLibraryHierarchy.length) {
    return "";
  }
  const _0xa90594 = (_0x56afee, _0xd44243 = 0) => {
    const category = _0x56afee.category;
    const _0x1faff8 = escapeHtml(category);
    const _0x382bf = set.has(normalizeCategoryKey(category));
    const _0x1c3898 = _0x56afee.children.map(_0x21fdc2 => _0xa90594(_0x21fdc2, _0xd44243 + 1)).join("");
    const _0x453fc2 = _0x56afee.assets.length ? "<div class=\"story-asset-grid workspace-asset-library-grid\">" + _0x56afee.assets.map(renderAsset).join("") + "</div>" : "";
    return "<section class=\"v2-material-folder workspace-asset-library-group" + (_0xd44243 > 0 ? " is-nested" : "") + "\" data-workspace-asset-library-category=\"" + _0x1faff8 + "\" role=\"treeitem\" aria-level=\"" + (_0xd44243 + 1) + "\" aria-expanded=\"" + _0x382bf + "\">\n      <div class=\"v2-material-folder-row workspace-asset-library-folder-row\">\n        <button type=\"button\" class=\"v2-material-folder-toggle workspace-asset-library-folder-toggle\" data-workspace-asset-library-toggle=\"" + _0x1faff8 + "\" aria-expanded=\"" + _0x382bf + "\">\n          <span class=\"v2-material-tree-chevron" + (_0x382bf ? " is-open" : "") + "\" aria-hidden=\"true\"><svg viewBox=\"0 0 24 24\" fill=\"none\"><path d=\"m9 6 6 6-6 6\" stroke=\"currentColor\" stroke-width=\"1.8\" stroke-linecap=\"round\" stroke-linejoin=\"round\"/></svg></span>\n          <span class=\"v2-material-folder-icon\" aria-hidden=\"true\"><svg viewBox=\"0 0 28 24\"><path d=\"M2 5.5A2.5 2.5 0 0 1 4.5 3H11l2.4 2.5h10.1A2.5 2.5 0 0 1 26 8v11.5a2.5 2.5 0 0 1-2.5 2.5h-19A2.5 2.5 0 0 1 2 19.5v-14Z\" fill=\"currentColor\"/></svg></span>\n          <span class=\"v2-material-folder-name\">" + escapeHtml(_0x56afee.label) + "</span>\n        </button>\n        <span class=\"v2-material-folder-count\">" + _0x56afee.count + "</span>\n      </div>\n      <div class=\"v2-material-folder-content workspace-asset-library-category-content\" data-workspace-asset-library-category-content=\"" + _0x1faff8 + "\" role=\"group\" aria-hidden=\"" + !_0x382bf + "\"" + (_0x382bf ? "" : " hidden") + ">\n        " + _0x1c3898 + _0x453fc2 + "\n      </div>\n    </section>";
  };
  return "<div class=\"workspace-asset-library-groups\" data-workspace-asset-library-groups role=\"tree\" aria-label=\"总素材分类\">\n    " + workspaceAssetLibraryHierarchy.map(_0x5f42cb => _0xa90594(_0x5f42cb)).join("") + "\n  </div>";
}
export function createWorkspaceAssetLibraryDisclosure({
  expandedCategories = []
} = {}) {
  const set = new Set((Array.isArray(expandedCategories) ? expandedCategories : []).map(normalizeCategoryKey).filter(Boolean));
  const map = new Map();
  const _0x2aaab4 = _0x1c83aa => set.has(normalizeCategoryKey(_0x1c83aa));
  const _0x3fa456 = _0x1ebd91 => {
    const text = normalizeText(_0x1ebd91);
    const categoryKey = normalizeCategoryKey(text);
    if (!categoryKey) {
      return false;
    }
    map.set(categoryKey, text);
    if (set.has(categoryKey)) {
      set.delete(categoryKey);
    } else {
      set.add(categoryKey);
    }
    return set.has(categoryKey);
  };
  return {
    getExpandedCategories: () => [...set].map(_0x1d2ebf => map.get(_0x1d2ebf) || _0x1d2ebf),
    isExpanded: _0x2aaab4,
    toggle: _0x3fa456,
    toggleFromTarget(_0x1737e2) {
      const element_c9c282 = _0x1737e2?.closest?.("[data-workspace-asset-library-toggle]");
      if (!element_c9c282) {
        return false;
      }
      const workspaceAssetLibraryToggle = element_c9c282.dataset?.workspaceAssetLibraryToggle;
      const _0x1fde8e = _0x3fa456(workspaceAssetLibraryToggle);
      const _0x1dd147 = element_c9c282.closest?.("[data-workspace-asset-library-category]");
      const element_5b1530 = _0x1dd147?.querySelector?.("[data-workspace-asset-library-category-content]");
      _0x1dd147?.setAttribute?.("aria-expanded", String(_0x1fde8e));
      element_c9c282.setAttribute?.("aria-expanded", String(_0x1fde8e));
      element_c9c282.querySelector?.(".v2-material-tree-chevron")?.classList?.toggle?.("is-open", _0x1fde8e);
      if (element_5b1530) {
        element_5b1530.hidden = !_0x1fde8e;
        element_5b1530.setAttribute?.("aria-hidden", String(!_0x1fde8e));
        if (_0x1fde8e) {
          activateWorkspaceAssetLibraryImages(element_5b1530);
        }
      }
      return true;
    },
    render(_0x1d0204 = {}) {
      return renderWorkspaceAssetLibraryGroups({
        ..._0x1d0204,
        expandedCategories: [...set]
      });
    }
  };
}
