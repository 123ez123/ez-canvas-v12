function normalizeText(_0x414cdd) {
  return String(_0x414cdd ?? "").trim();
}
function escapeHtml(_0x2320d6) {
  return String(_0x2320d6 ?? "").replaceAll("&", "&amp;").replaceAll("<", "&lt;").replaceAll(">", "&gt;").replaceAll("\"", "&quot;").replaceAll("'", "&#039;");
}
export function getWorkspaceProjectTaskPresentation({
  activeCount = 0,
  failedCount = 0
} = {}) {
  const _0x5c1a38 = Math.max(0, Math.trunc(Number(activeCount) || 0));
  const _0x4289c5 = Math.max(0, Math.trunc(Number(failedCount) || 0));
  return {
    activeCount: _0x5c1a38,
    failedCount: _0x4289c5,
    label: _0x5c1a38 ? "后台生成中 · " + _0x5c1a38 + " 个任务" : _0x4289c5 ? _0x4289c5 + " 个任务需重试" : "制作中"
  };
}
const WORKSPACE_PROJECT_SORT_ORDERS = Object.freeze(["updated-desc", "created-asc", "title-asc"]);
const WORKSPACE_PROJECT_SORT_OPTIONS = Object.freeze([{
  value: "updated-desc",
  label: "最近更新"
}, {
  value: "created-asc",
  label: "最早创建"
}, {
  value: "title-asc",
  label: "按名称"
}]);
export function normalizeWorkspaceProjectSortOrder(_0x21e4e3) {
  const text = normalizeText(_0x21e4e3);
  if (WORKSPACE_PROJECT_SORT_ORDERS.includes(text)) {
    return text;
  } else {
    return "updated-desc";
  }
}
function getWorkspaceProjectCreatedAt(_0x10a6a7 = {}) {
  const _0x20ee9b = Number(_0x10a6a7?.createdAt || _0x10a6a7?.data?.project?.createdAt || 0);
  if (Number.isFinite(_0x20ee9b) && _0x20ee9b > 0) {
    return _0x20ee9b;
  }
  const _0x210352 = Number(normalizeText(_0x10a6a7?.id).match(/\d{10,}/)?.[0] || 0);
  if (Number.isFinite(_0x210352) && _0x210352 > 0) {
    return _0x210352;
  }
  return Math.max(0, Number(_0x10a6a7?.updatedAt || 0));
}
export function getWorkspaceProjectHomeEntries(_0x32f5ea = [], {
  query = "",
  sortOrder = "updated-desc",
  showArchived = false
} = {}) {
  const _0x42c672 = normalizeText(query).toLocaleLowerCase("zh-CN");
  const workspaceProjectSortOrder = normalizeWorkspaceProjectSortOrder(sortOrder);
  return (Array.isArray(_0x32f5ea) ? _0x32f5ea : []).filter(_0x5b6f68 => Boolean(Number(_0x5b6f68?.archivedAt || 0)) === Boolean(showArchived)).filter(_0x1625bc => {
    if (!_0x42c672) {
      return true;
    }
    const _0x2be28a = normalizeText(_0x1625bc?.title || _0x1625bc?.data?.project?.title).toLocaleLowerCase("zh-CN");
    return _0x2be28a.includes(_0x42c672);
  }).map((_0x3b68c1, _0x4a51f8) => ({
    entry: _0x3b68c1,
    index: _0x4a51f8
  })).sort((_0x2c54f2, _0x1687ee) => {
    if (workspaceProjectSortOrder === "title-asc") {
      const text = normalizeText(_0x2c54f2.entry?.title || _0x2c54f2.entry?.data?.project?.title);
      const text2 = normalizeText(_0x1687ee.entry?.title || _0x1687ee.entry?.data?.project?.title);
      return text.localeCompare(text2, "zh-CN") || _0x2c54f2.index - _0x1687ee.index;
    }
    if (workspaceProjectSortOrder === "created-asc") {
      return getWorkspaceProjectCreatedAt(_0x2c54f2.entry) - getWorkspaceProjectCreatedAt(_0x1687ee.entry) || _0x2c54f2.index - _0x1687ee.index;
    }
    return Number(_0x1687ee.entry?.updatedAt || 0) - Number(_0x2c54f2.entry?.updatedAt || 0) || _0x2c54f2.index - _0x1687ee.index;
  }).map(({
    entry: _0x37fa1a
  }) => _0x37fa1a);
}
export function refreshWorkspaceProjectResultsInPlace({
  root: _0x242d6d,
  documentObject: _0x54924a,
  renderResults: _0x367310
} = {}) {
  const element_36e8dc = _0x242d6d?.querySelector?.(".story-projects-section");
  if (!element_36e8dc || !_0x54924a?.createElement || typeof _0x367310 !== "function") {
    return false;
  }
  const element = _0x54924a.createElement("template");
  element.innerHTML = String(_0x367310() || "").trim();
  const _0x46a63a = element_36e8dc.querySelector?.(".story-project-grid, .story-project-empty");
  const firstElementChild = element.content?.firstElementChild;
  if (!_0x46a63a || !firstElementChild?.matches?.(".story-project-grid, .story-project-empty")) {
    return false;
  }
  _0x46a63a.replaceWith(firstElementChild);
  return true;
}
export function renderWorkspaceProjectSortControl(_0x16af55 = "updated-desc") {
  const workspaceProjectSortOrder = normalizeWorkspaceProjectSortOrder(_0x16af55);
  const _0x5803f1 = WORKSPACE_PROJECT_SORT_OPTIONS.find(_0x1a1d87 => _0x1a1d87.value === workspaceProjectSortOrder) || WORKSPACE_PROJECT_SORT_OPTIONS[0];
  return "<div class=\"story-project-sort\" data-workspace-project-sort-wrap data-story-project-sort-wrap>\n    <button type=\"button\" class=\"story-project-sort-trigger story-menu-trigger\" data-workspace-action=\"toggle-project-sort-menu\" data-story-action=\"toggle-project-sort-menu\" aria-haspopup=\"menu\" aria-expanded=\"false\">\n      <span>" + _0x5803f1.label + "</span><span class=\"story-project-sort-chevron\" aria-hidden=\"true\"></span>\n    </button>\n    <div class=\"story-project-sort-menu\" data-workspace-project-sort-menu data-story-project-sort-menu role=\"menu\" aria-label=\"项目排序\" aria-hidden=\"true\">\n      " + WORKSPACE_PROJECT_SORT_OPTIONS.map(_0x582600 => "<button type=\"button\" class=\"story-project-sort-option" + (_0x582600.value === workspaceProjectSortOrder ? " is-selected" : "") + "\" data-workspace-action=\"select-project-sort\" data-story-action=\"select-project-sort\" data-workspace-project-sort-option=\"" + _0x582600.value + "\" data-story-project-sort-option=\"" + _0x582600.value + "\" role=\"menuitemradio\" aria-checked=\"" + (_0x582600.value === workspaceProjectSortOrder) + "\">\n        <span>" + _0x582600.label + "</span><span class=\"story-project-sort-check\" aria-hidden=\"true\">✓</span>\n      </button>").join("") + "\n    </div>\n  </div>";
}
function renderWorkspaceProjectCover(_0x52c642 = [], {
  emptyLabel = "项目",
  altPrefix = "项目封面",
  projectTypeLabel = ""
} = {}) {
  const text = normalizeText(projectTypeLabel);
  const _0x568791 = (Array.isArray(_0x52c642) ? _0x52c642 : []).map(normalizeText).filter((_0x35b011, _0x39bdc9, _0x7701e2) => _0x35b011 && _0x7701e2.indexOf(_0x35b011) === _0x39bdc9).slice(0, 3);
  if (!_0x568791.length) {
    return "<div class=\"story-project-cover story-media-empty\" data-workspace-project-cover role=\"img\" aria-label=\"" + escapeHtml(emptyLabel) + "\">" + (text ? "" : "<span class=\"story-project-empty-label\">" + escapeHtml(emptyLabel) + "</span>") + "</div>";
  }
  return "<div class=\"story-project-cover story-project-cover--collage story-project-cover--count-" + _0x568791.length + "\" data-workspace-project-cover>\n    " + _0x568791.map((_0x30e76c, _0x165718) => "<img src=\"" + escapeHtml(_0x30e76c) + "\" alt=\"" + escapeHtml(altPrefix) + " " + (_0x165718 + 1) + "\" loading=\"lazy\" decoding=\"async\" draggable=\"false\">").join("") + "\n  </div>";
}
export function renderWorkspaceProjectCard(_0x5c4c69, {
  isDeleteConfirming = false,
  isMenuOpen = false,
  fallbackTitle = "未命名项目",
  itemCount = 0,
  itemLabel = "项",
  coverImageUrls = [],
  emptyCoverLabel = "项目",
  coverAltPrefix = "项目封面",
  projectTypeLabel = "",
  taskSummary = null
} = {}) {
  const project = _0x5c4c69?.data?.project || {};
  const text = normalizeText(_0x5c4c69?.id || project.id) || "current";
  const _0x975bff = Number(_0x5c4c69?.archivedAt || 0) > 0;
  const _0x2b6daa = Number.isFinite(Number(itemCount)) ? Math.max(0, Math.trunc(Number(itemCount))) : 0;
  const text2 = normalizeText(project.title || _0x5c4c69?.title) || normalizeText(fallbackTitle) || "未命名项目";
  const _0x1c1a5f = Number(_0x5c4c69?.updatedAt || 0);
  const _0x52582b = taskSummary && typeof taskSummary === "object" ? taskSummary : {};
  const workspaceProjectTaskPresentation = getWorkspaceProjectTaskPresentation({
    activeCount: _0x52582b.activeCount,
    failedCount: _0x52582b.failedCount
  });
  const {
    activeCount: activeCount,
    failedCount: failedCount
  } = workspaceProjectTaskPresentation;
  const _0x901924 = activeCount ? " is-generating" : "";
  const _0x25bf6e = !activeCount && failedCount ? " has-task-error" : "";
  const _0x4ccdde = _0x975bff && !activeCount && !failedCount ? "已归档" : normalizeText(_0x52582b.label) || workspaceProjectTaskPresentation.label;
  const _0x3abe41 = activeCount ? "<span class=\"story-project-status" + _0x901924 + "\" data-workspace-project-status role=\"status\" aria-live=\"polite\">" + escapeHtml(_0x4ccdde) + "</span>" : "";
  const _0x1a0bf1 = failedCount || _0x975bff ? "<span class=\"story-project-inline-status" + (failedCount ? " has-task-error" : " is-archived") + "\" data-workspace-project-inline-status " + (failedCount ? "role=\"status\" aria-live=\"polite\"" : "") + ">" + escapeHtml(_0x4ccdde) + "</span>" : "";
  const _0x3dd536 = normalizeText(projectTypeLabel) ? "<span class=\"story-project-type\" data-workspace-project-type>" + escapeHtml(projectTypeLabel) + "</span>" : "";
  return "<article class=\"story-project-card " + (isDeleteConfirming ? "is-delete-confirming" : "") + (_0x975bff ? " is-archived" : "") + (isMenuOpen ? " is-menu-open" : "") + _0x901924 + _0x25bf6e + "\" data-workspace-open-project=\"" + escapeHtml(text) + "\" data-story-open-project=\"" + escapeHtml(text) + "\">\n    " + renderWorkspaceProjectCover(coverImageUrls, {
    emptyLabel: emptyCoverLabel,
    altPrefix: coverAltPrefix,
    projectTypeLabel: projectTypeLabel
  }) + "\n    " + _0x3abe41 + "\n    <div class=\"story-project-menu-wrap\" data-workspace-project-menu-wrap data-story-project-menu-wrap>\n      <button type=\"button\" class=\"story-project-menu-trigger\" data-workspace-action=\"toggle-project-menu\" data-story-action=\"toggle-project-menu\" data-workspace-project-id=\"" + escapeHtml(text) + "\" data-story-project-id=\"" + escapeHtml(text) + "\" aria-label=\"" + escapeHtml(text2) + " 项目操作\" aria-haspopup=\"menu\" aria-expanded=\"" + isMenuOpen + "\" " + (isDeleteConfirming ? "hidden" : "") + ">•••</button>\n      <div class=\"story-project-menu\" data-workspace-project-menu data-story-project-menu role=\"menu\" aria-hidden=\"" + (!isMenuOpen || !!isDeleteConfirming) + "\" " + (isMenuOpen && !isDeleteConfirming ? "" : "hidden") + ">\n        <button type=\"button\" data-workspace-action=\"rename-project\" data-story-action=\"rename-project\" data-workspace-project-id=\"" + escapeHtml(text) + "\" data-story-project-id=\"" + escapeHtml(text) + "\" role=\"menuitem\">重命名</button>\n        <button type=\"button\" data-workspace-action=\"duplicate-project\" data-story-action=\"duplicate-project\" data-workspace-project-id=\"" + escapeHtml(text) + "\" data-story-project-id=\"" + escapeHtml(text) + "\" role=\"menuitem\">复制项目</button>\n        <button type=\"button\" data-workspace-action=\"collect-project\" data-story-action=\"collect-project\" data-workspace-project-id=\"" + escapeHtml(text) + "\" data-story-project-id=\"" + escapeHtml(text) + "\" role=\"menuitem\">收集项目</button>\n        <button type=\"button\" data-workspace-action=\"" + (_0x975bff ? "unarchive-project" : "archive-project") + "\" data-story-action=\"" + (_0x975bff ? "unarchive-project" : "archive-project") + "\" data-workspace-project-id=\"" + escapeHtml(text) + "\" data-story-project-id=\"" + escapeHtml(text) + "\" role=\"menuitem\">" + (_0x975bff ? "取消归档" : "归档项目") + "</button>\n        <button type=\"button\" class=\"is-danger\" data-workspace-action=\"request-delete-project\" data-story-action=\"request-delete-project\" data-workspace-project-id=\"" + escapeHtml(text) + "\" data-story-project-id=\"" + escapeHtml(text) + "\" role=\"menuitem\">删除项目</button>\n      </div>\n    </div>\n    <div data-workspace-project-delete-confirm class=\"story-project-delete-confirm\" " + (isDeleteConfirming ? "" : "hidden") + " aria-label=\"确认删除 " + escapeHtml(text2) + "\">\n      <button type=\"button\" class=\"confirm-btn confirm-cancel\" data-workspace-action=\"cancel-delete-project\" data-story-action=\"cancel-delete-project\" data-workspace-project-id=\"" + escapeHtml(text) + "\" data-story-project-id=\"" + escapeHtml(text) + "\">取消</button>\n      <button type=\"button\" class=\"confirm-btn confirm-ok\" data-workspace-action=\"confirm-delete-project\" data-story-action=\"confirm-delete-project\" data-workspace-project-id=\"" + escapeHtml(text) + "\" data-story-project-id=\"" + escapeHtml(text) + "\">删除</button>\n    </div>\n    <div class=\"story-project-card-copy" + (_0x3dd536 ? " has-project-type" : "") + "\" data-workspace-project-card-copy>\n      " + _0x3dd536 + "\n      <input class=\"story-project-title-input\" data-workspace-project-title=\"" + escapeHtml(text) + "\" data-story-project-title=\"" + escapeHtml(text) + "\" value=\"" + escapeHtml(text2) + "\" maxlength=\"120\" aria-label=\"项目名称\">\n      <div class=\"story-project-card-meta\"><small>" + (_0x1c1a5f ? "已自动保存" : "刚刚更新") + " · " + _0x2b6daa + " " + escapeHtml(itemLabel) + "</small>" + _0x1a0bf1 + "</div>\n    </div>\n  </article>";
}
