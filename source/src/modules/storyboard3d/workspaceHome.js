import { getActiveStoryboard3DScene, getActiveStoryboard3DShot, migrateStoryboard3DProject, summarizeStoryboard3DProject } from "./projectModel.js";
import { bindAIGenTextModelSelector, renderAIGenTextModelSelectorMarkup } from "../../components/aigenText/modelSelector.js";
import { getDisplayModelName } from "../providers.js";
import { getStoryboard3DTextModelIds, resolveStoryboard3DTextModelSelection } from "./modelSelection.js";
import { STORYBOARD_3D_PROMPT_MAX_CHARACTERS } from "./projectGeneration.js";
import { containWorkspaceContextMenu } from "../workspaceContextMenuGuard.js";
function escapeHtml(_0x22f8c7) {
  return String(_0x22f8c7 ?? "").replaceAll("&", "&amp;").replaceAll("<", "&lt;").replaceAll(">", "&gt;").replaceAll("\"", "&quot;").replaceAll("'", "&#39;");
}
function normalizeText(_0x33cc44) {
  return String(_0x33cc44 || "").trim();
}
function normalizeSearchText(_0x29013c) {
  return normalizeText(_0x29013c).toLocaleLowerCase("zh-CN");
}
function formatModelPackSize(_0x44b26d) {
  const _0xc367f0 = Math.max(0, Number(_0x44b26d) || 0);
  if (!_0xc367f0) {
    return "";
  }
  return Math.max(1, Math.round(_0xc367f0 / 1048576)) + " MB";
}
function formatDownloadedBytes(_0x27b18c) {
  const _0x642fb4 = Math.max(0, Number(_0x27b18c) || 0);
  if (_0x642fb4 < 1024) {
    return Math.floor(_0x642fb4) + " B";
  }
  if (_0x642fb4 < 1048576) {
    return (_0x642fb4 / 1024).toFixed(1) + " KB";
  }
  return (_0x642fb4 / 1048576).toFixed(1) + " MB";
}
function getModelPackInstallProgress(_0x5595a7 = {}) {
  const _0x31483b = _0x5595a7?.installProgress && typeof _0x5595a7.installProgress === "object" ? _0x5595a7.installProgress : {};
  const _0x2416ea = Math.max(0, Number(_0x31483b.downloadedBytes) || 0);
  const _0xc1c7f9 = Math.max(0, Number(_0x31483b.totalBytes) || Number(_0x5595a7?.downloadBytes) || 0);
  const _0xbb7d70 = _0xc1c7f9 > 0 ? _0x2416ea / _0xc1c7f9 * 100 : 0;
  return {
    state: normalizeText(_0x31483b.state),
    downloadedBytes: _0x2416ea,
    totalBytes: _0xc1c7f9,
    percent: Math.min(100, Math.max(0, Number(_0x31483b.percent) || _0xbb7d70)),
    currentSource: normalizeText(_0x31483b.currentSource),
    completedSources: Math.max(0, Math.floor(Number(_0x31483b.completedSources) || 0)),
    totalSources: Math.max(0, Math.floor(Number(_0x31483b.totalSources) || 0)),
    message: normalizeText(_0x31483b.message)
  };
}
function getModelPackProgressMessage(_0x58fb0e) {
  if (_0x58fb0e.message) {
    return _0x58fb0e.message;
  }
  if (_0x58fb0e.state === "extracting") {
    return "正在解压并校验模型";
  }
  if (_0x58fb0e.state === "installing") {
    return "正在安装模型素材";
  }
  if (_0x58fb0e.state === "complete") {
    return "模型包下载完成";
  }
  return "正在下载模型包";
}
export function isStoryboard3DModelPackReady(_0x5ad898 = {}) {
  return _0x5ad898?.installed === true && Array.isArray(_0x5ad898?.assets) && _0x5ad898.assets.length > 0;
}
export function formatStoryboard3DProjectUpdatedAt(_0x446286, {
  now = Date.now()
} = {}) {
  const _0xa89ba8 = Number(_0x446286 || 0);
  if (!Number.isFinite(_0xa89ba8) || _0xa89ba8 <= 0) {
    return "刚刚更新";
  }
  const _0x2c48e6 = Math.max(0, Number(now) - _0xa89ba8);
  const _0x56a9cf = 60000;
  const _0x5022c0 = _0x56a9cf * 60;
  const _0x18d365 = _0x5022c0 * 24;
  if (_0x2c48e6 < _0x56a9cf) {
    return "刚刚更新";
  }
  if (_0x2c48e6 < _0x5022c0) {
    return Math.max(1, Math.floor(_0x2c48e6 / _0x56a9cf)) + " 分钟前";
  }
  if (_0x2c48e6 < _0x18d365) {
    return Math.max(1, Math.floor(_0x2c48e6 / _0x5022c0)) + " 小时前";
  }
  if (_0x2c48e6 < _0x18d365 * 7) {
    return Math.max(1, Math.floor(_0x2c48e6 / _0x18d365)) + " 天前";
  }
  return new Date(_0xa89ba8).toLocaleDateString("zh-CN", {
    year: "numeric",
    month: "2-digit",
    day: "2-digit"
  });
}
export function getStoryboard3DWorkspaceProjects(_0x8085 = {}) {
  const _0x45b334 = Array.isArray(_0x8085?.storyboard3dProjects) ? _0x8085.storyboard3dProjects : [];
  return _0x45b334.filter(_0x554a23 => _0x554a23 && typeof _0x554a23 === "object" && normalizeText(_0x554a23.id)).map(_0x2053e6 => {
    const _0x424eb2 = migrateStoryboard3DProject(_0x2053e6);
    const activeStoryboard3DScene = getActiveStoryboard3DScene(_0x424eb2);
    const activeStoryboard3DShot = getActiveStoryboard3DShot(_0x424eb2);
    const _0x3a652b = summarizeStoryboard3DProject(_0x424eb2);
    return {
      projectId: _0x424eb2.id,
      title: _0x424eb2.name,
      previewUrl: activeStoryboard3DShot?.thumbnailUrl || "",
      activeSceneName: activeStoryboard3DScene?.name || "未命名场景",
      ..._0x3a652b,
      updatedAt: Number(_0x424eb2.updatedAt || 0)
    };
  }).sort((_0x1332bc, _0xfb4ac2) => _0xfb4ac2.updatedAt - _0x1332bc.updatedAt || _0x1332bc.title.localeCompare(_0xfb4ac2.title, "zh-CN"));
}
export function filterStoryboard3DWorkspaceProjects(_0x27b0d4 = [], _0x1129ce = "") {
  const searchText = normalizeSearchText(_0x1129ce);
  if (!searchText) {
    return [..._0x27b0d4];
  }
  return _0x27b0d4.filter(_0x382048 => normalizeSearchText((_0x382048?.title || "") + " " + (_0x382048?.activeSceneName || "")).includes(searchText));
}
function renderCubeIcon(_0x20f0f1 = "") {
  return "<svg class=\"" + escapeHtml(_0x20f0f1) + "\" viewBox=\"0 0 24 24\" fill=\"none\" aria-hidden=\"true\">\n    <path d=\"m12 3 8 4.5v9L12 21l-8-4.5v-9z\"/>\n    <path d=\"m4 7.5 8 4.5 8-4.5M12 12v9\"/>\n    <circle cx=\"12\" cy=\"8\" r=\"1.5\"/>\n  </svg>";
}
function renderProjectPreview(_0x439366) {
  if (_0x439366.previewUrl) {
    return "<img src=\"" + escapeHtml(_0x439366.previewUrl) + "\" alt=\"" + escapeHtml(_0x439366.title) + " 的镜头预览\">";
  }
  return "<div class=\"storyboard-3d-home-project-placeholder\" aria-hidden=\"true\">\n    <span class=\"storyboard-3d-home-grid-plane\"></span>\n    " + renderCubeIcon("storyboard-3d-home-placeholder-icon") + "\n    <small>" + escapeHtml(_0x439366.activeSceneName) + "</small>\n  </div>";
}
export function renderStoryboard3DProjectCard(_0x2fdd51, _0x5f2f22, {
  menuOpen = false,
  editing = false,
  editingName = "",
  confirmingDelete = false
} = {}) {
  const _0x2dee59 = _0x2fdd51.title + " " + _0x2fdd51.activeSceneName;
  const _0x1e6b10 = escapeHtml(_0x2fdd51.projectId);
  return "<article class=\"storyboard-3d-home-project-card" + (menuOpen ? " is-menu-open" : "") + (editing ? " is-renaming" : "") + (confirmingDelete ? " is-delete-confirming" : "") + "\" data-storyboard-3d-project-id=\"" + _0x1e6b10 + "\" data-storyboard-3d-project-search=\"" + escapeHtml(normalizeSearchText(_0x2dee59)) + "\">\n    <button type=\"button\" class=\"storyboard-3d-home-project-preview\" data-storyboard-3d-home-action=\"open-project\" data-storyboard-3d-project-id=\"" + _0x1e6b10 + "\" aria-label=\"打开项目 " + escapeHtml(_0x2fdd51.title) + "\">\n      " + renderProjectPreview(_0x2fdd51) + "\n    </button>\n    " + (confirmingDelete ? "<div class=\"storyboard-3d-home-project-delete-confirm\" role=\"group\" aria-label=\"确认删除项目 " + escapeHtml(_0x2fdd51.title) + "\">\n          <button type=\"button\" class=\"storyboard-3d-home-project-delete-confirm-button is-danger\" data-storyboard-3d-home-action=\"confirm-project-delete\" data-storyboard-3d-project-id=\"" + _0x1e6b10 + "\">删除</button>\n          <button type=\"button\" class=\"storyboard-3d-home-project-delete-confirm-button\" data-storyboard-3d-home-action=\"cancel-project-delete\" data-storyboard-3d-project-id=\"" + _0x1e6b10 + "\">取消</button>\n        </div>" : "<button type=\"button\" class=\"storyboard-3d-home-project-more\" data-storyboard-3d-home-action=\"toggle-project-menu\" data-storyboard-3d-project-id=\"" + _0x1e6b10 + "\" aria-label=\"" + escapeHtml(_0x2fdd51.title) + " 的更多选项\" aria-haspopup=\"menu\" aria-expanded=\"" + menuOpen + "\">\n          <span aria-hidden=\"true\">•••</span>\n        </button>\n        <div class=\"storyboard-3d-home-project-menu\" role=\"menu\" aria-label=\"" + escapeHtml(_0x2fdd51.title) + " 的项目操作\" " + (menuOpen ? "" : "hidden") + ">\n          <button type=\"button\" role=\"menuitem\" data-storyboard-3d-home-action=\"clone-project\" data-storyboard-3d-project-id=\"" + _0x1e6b10 + "\">克隆</button>\n          <button type=\"button\" role=\"menuitem\" data-storyboard-3d-home-action=\"start-project-rename\" data-storyboard-3d-project-id=\"" + _0x1e6b10 + "\">重命名</button>\n          <button type=\"button\" class=\"is-danger\" role=\"menuitem\" data-storyboard-3d-home-action=\"delete-project\" data-storyboard-3d-project-id=\"" + _0x1e6b10 + "\">删除</button>\n        </div>") + "\n    <span class=\"storyboard-3d-home-project-copy\">\n      <span class=\"storyboard-3d-home-project-heading\">\n        " + (editing ? "<input type=\"text\" value=\"" + escapeHtml(editingName) + "\" maxlength=\"120\" data-storyboard-3d-project-rename-input data-storyboard-3d-project-id=\"" + _0x1e6b10 + "\" aria-label=\"重命名项目 " + escapeHtml(_0x2fdd51.title) + "\">" : "<button type=\"button\" class=\"storyboard-3d-home-project-title\" data-storyboard-3d-home-action=\"start-project-rename\" data-storyboard-3d-project-id=\"" + _0x1e6b10 + "\" title=\"点击重命名\"><strong>" + escapeHtml(_0x2fdd51.title) + "</strong></button>") + "\n        <small>" + escapeHtml(formatStoryboard3DProjectUpdatedAt(_0x2fdd51.updatedAt, {
    now: _0x5f2f22
  })) + "</small>\n      </span>\n      <button type=\"button\" class=\"storyboard-3d-home-project-details\" data-storyboard-3d-home-action=\"open-project\" data-storyboard-3d-project-id=\"" + _0x1e6b10 + "\" aria-label=\"打开项目 " + escapeHtml(_0x2fdd51.title) + "\">\n        <span class=\"storyboard-3d-home-visually-hidden\">" + escapeHtml(_0x2fdd51.title) + "</span>\n        <span class=\"storyboard-3d-home-project-scene\">当前场景 · " + escapeHtml(_0x2fdd51.activeSceneName) + "</span>\n        <span class=\"storyboard-3d-home-project-stats\">\n          <span><b>" + _0x2fdd51.sceneCount + "</b> 场景</span>\n          <span><b>" + _0x2fdd51.shotCount + "</b> 镜头</span>\n          <span><b>" + _0x2fdd51.objectCount + "</b> 物体</span>\n        </span>\n      </button>\n    </span>\n  </article>";
}
function renderHome({
  projects: _0x5ba554,
  searchQuery: _0x3bf684,
  prompt: _0x578f9b,
  modelId: _0x1ca3b7,
  provider: _0x1d5e58,
  isGenerating: _0x4c48b5,
  generationStatus: _0xddac5,
  generationError: _0x48d406,
  modelPackStatus: _0x5ed132,
  modelPackDialogOpen: _0x448f9c,
  referenceImageUrl: _0x55dd26,
  referenceImageName: _0x397a3b,
  referenceImages = [],
  openProjectMenuId: _0x1ab3ae,
  editingProjectId: _0xe1a780,
  editingProjectName: _0x1074e8,
  confirmingDeleteProjectId: _0x1d3d1a
}) {
  const _0x39ceee = Date.now();
  const isStoryboard3DModelPackReady2 = isStoryboard3DModelPackReady(_0x5ed132);
  const _0x320cd6 = Boolean(normalizeText(_0x578f9b) && _0x1ca3b7 && _0x1d5e58 && isStoryboard3DModelPackReady2);
  const _0x3a30b8 = _0x5ed132?.state === "installing";
  const _0x5d6d5c = Math.max(0, Math.floor(Number(_0x5ed132?.assetCount) || 0), Array.isArray(_0x5ed132?.assets) ? _0x5ed132.assets.length : 0);
  const modelPackSize = formatModelPackSize(_0x5ed132?.downloadBytes);
  const modelPackInstallProgress = getModelPackInstallProgress(_0x5ed132);
  const _0x4cb5a4 = [_0x5d6d5c ? _0x5d6d5c.toLocaleString("zh-CN") + " 项素材" : "", modelPackSize ? "约 " + modelPackSize : ""].filter(Boolean).join(" · ");
  return "<div class=\"storyboard-3d-workspace-home-page\">\n    <section class=\"storyboard-3d-home-hero\">\n      <span class=\"storyboard-3d-home-eyebrow\">EZ Canvas · Previz Studio</span>\n      <h1>先在空间里走一遍，再把镜头交给生成模型</h1>\n      <p>用场景、人物、道具和机位搭建可持续编辑的 3D 预演项目，让镜头关系在生成前就清晰可控。</p>\n      <div class=\"storyboard-3d-home-composer " + (_0x4c48b5 ? "is-generating" : "") + "\" aria-busy=\"" + (_0x4c48b5 ? "true" : "false") + "\">\n        <div class=\"storyboard-3d-home-prompt-wrap\">\n          <label for=\"storyboard3DHomePrompt\">描述想要搭建的 3D 场景</label>\n          <textarea id=\"storyboard3DHomePrompt\" data-storyboard-3d-prompt-input maxlength=\"" + STORYBOARD_3D_PROMPT_MAX_CHARACTERS + "\" placeholder=\"例如：雨夜的旧车站，站台中央有一张长椅，两个人隔着行李箱对坐，使用低机位中景。\">" + escapeHtml(_0x578f9b) + "</textarea>\n          <div class=\"storyboard-3d-home-prompt-meta\">\n            <p>AI 会规划场景类型、可用素材、空间位置和首个镜头，生成后仍可逐项编辑。</p>\n            <span data-storyboard-3d-prompt-count>" + _0x578f9b.length + " / " + STORYBOARD_3D_PROMPT_MAX_CHARACTERS + "</span>\n          </div>\n        </div>\n        <div class=\"storyboard-3d-home-model-bar\">\n          " + renderAIGenTextModelSelectorMarkup({
    modelId: _0x1ca3b7,
    provider: _0x1d5e58,
    getDisplayModelName: getDisplayModelName,
    className: "storyboard-3d-home-text-model-selector",
    allowedModelIds: getStoryboard3DTextModelIds()
  }) + "\n          <div class=\"storyboard-3d-home-composer-actions\">\n            <input type=\"file\" accept=\"image/*\" multiple data-storyboard-3d-reference-image-input hidden>\n            <button type=\"button\" class=\"storyboard-3d-home-reference-button\" data-storyboard-3d-home-action=\"choose-reference-image\">\n              <span aria-hidden=\"true\">▧</span><span>参考图</span>\n            </button>\n            <button type=\"button\" class=\"storyboard-3d-home-primary storyboard-3d-home-generate\" data-storyboard-3d-home-action=\"generate-project\" " + (_0x320cd6 && !_0x4c48b5 ? "" : "disabled") + ">\n              <span data-storyboard-3d-generate-label>" + escapeHtml(_0x4c48b5 ? _0xddac5 || "正在创建 3D 场景" : "生成 3D 场景") + "</span>\n              <span class=\"storyboard-3d-home-generate-arrow\" aria-hidden=\"true\">→</span>\n            </button>\n          </div>\n        </div>\n        " + (referenceImages.length ? referenceImages : _0x55dd26 ? [{
    url: _0x55dd26,
    name: _0x397a3b
  }] : []).map((_0x5d31f1, _0x9116f3) => "<div class=\"storyboard-3d-home-reference-preview\" data-storyboard-3d-reference-preview>\n              <img src=\"" + escapeHtml(_0x5d31f1.url) + "\" alt=\"参考图 " + (_0x9116f3 + 1) + "\">\n              <span><strong>" + escapeHtml(_0x5d31f1.name || "参考图") + "</strong><small>" + (_0x9116f3 + 1) + " / 6 · AI 估计人物、物品和空间关系</small></span>\n              <button type=\"button\" data-storyboard-3d-home-action=\"remove-reference-image\" data-reference-index=\"" + _0x9116f3 + "\" aria-label=\"移除参考图 " + (_0x9116f3 + 1) + "\">×</button>\n            </div>").join("") + "\n        " + (!isStoryboard3DModelPackReady2 && _0x5ed132?.state !== "checking" ? "<div class=\"storyboard-3d-home-model-pack-hint\" role=\"status\">需要先下载基础轻量模型包，场景 Agent 才能调用固定素材搭建场景。</div>" : "") + "\n        <div class=\"storyboard-3d-home-generation-error\" data-storyboard-3d-generation-error role=\"alert\" " + (_0x48d406 ? "" : "hidden") + ">" + escapeHtml(_0x48d406) + "</div>\n        <div class=\"storyboard-3d-home-generation-loading storyboard-script-loading-overlay\" data-storyboard-3d-generation-loading role=\"status\" aria-live=\"polite\" " + (_0x4c48b5 ? "" : "hidden") + ">\n          <div class=\"storyboard-script-loading-spinner\"></div>\n          <div class=\"storyboard-script-loading-label\" data-storyboard-3d-generation-loading-label>" + escapeHtml(_0xddac5 || "正在创建 3D 场景") + "</div>\n          <div class=\"storyboard-script-loading-bar\"><div class=\"storyboard-script-loading-bar-fill\"></div></div>\n        </div>\n      </div>\n    </section>\n\n    <section class=\"storyboard-3d-home-projects\" aria-labelledby=\"storyboard3DHomeProjectsTitle\">\n      <div class=\"storyboard-3d-home-section-heading\">\n        <div>\n          <span class=\"storyboard-3d-home-eyebrow\">独立项目 · " + _0x5ba554.length + "</span>\n          <h2 id=\"storyboard3DHomeProjectsTitle\">我的3D场景项目</h2>\n        </div>\n        " + (_0x5ba554.length ? "<label class=\"storyboard-3d-home-search\">\n              <span aria-hidden=\"true\">⌕</span>\n              <input type=\"search\" value=\"" + escapeHtml(_0x3bf684) + "\" data-storyboard-3d-project-search-input placeholder=\"搜索项目或场景\" aria-label=\"搜索 3D 场景项目\">\n            </label>" : "") + "\n      </div>\n      " + (_0x5ba554.length ? "<div class=\"storyboard-3d-home-project-grid\">\n            " + _0x5ba554.map(_0x2a7502 => renderStoryboard3DProjectCard(_0x2a7502, _0x39ceee, {
    menuOpen: _0x2a7502.projectId === _0x1ab3ae,
    editing: _0x2a7502.projectId === _0xe1a780,
    editingName: _0x2a7502.projectId === _0xe1a780 ? _0x1074e8 : _0x2a7502.title,
    confirmingDelete: _0x2a7502.projectId === _0x1d3d1a
  })).join("") + "\n            <button type=\"button\" class=\"storyboard-3d-home-create-card\" data-storyboard-3d-home-action=\"new-project\">\n              <span aria-hidden=\"true\">+</span><strong>新建 3D 场景项目</strong><small>创建空场景与首个镜头</small>\n            </button>\n          </div>\n          <div class=\"storyboard-3d-home-search-empty\" data-storyboard-3d-search-empty hidden>\n            <strong>没有找到匹配的项目</strong><span>换一个项目名称或场景名称试试。</span>\n          </div>" : "<div class=\"storyboard-3d-home-empty-projects\">\n            <div>" + renderCubeIcon("storyboard-3d-home-empty-icon") + "</div>\n            <strong>还没有 3D 场景项目</strong>\n            <span>创建项目后，它会保存在当前用户项目数据中。</span>\n            <button type=\"button\" class=\"storyboard-3d-home-primary\" data-storyboard-3d-home-action=\"new-project\">创建第一个项目</button>\n          </div>") + "\n    </section>\n    " + (_0x448f9c ? "<div class=\"storyboard-3d-model-pack-backdrop\" data-storyboard-3d-model-pack-dialog role=\"presentation\">\n          <section class=\"storyboard-3d-model-pack-dialog\" role=\"dialog\" aria-modal=\"true\" aria-labelledby=\"storyboard3DModelPackTitle\">\n            <span class=\"storyboard-3d-model-pack-mark\" aria-hidden=\"true\">" + renderCubeIcon() + "</span>\n            <div>\n              <span class=\"storyboard-3d-home-eyebrow\">首次使用准备</span>\n              <h2 id=\"storyboard3DModelPackTitle\">下载 3D 场景基础模型包</h2>\n              <p>场景 Agent 只会调用这个固定的轻量素材库来搭建人物、家具和环境物品，不会在线搜索模型。素材以性能友好的中低复杂度模型为主，未下载时无法生成 3D 场景。</p>\n              " + (_0x4cb5a4 ? "<small>" + escapeHtml(_0x4cb5a4) + " · 按需加载，不会一次性占用内存</small>" : "") + "\n              <small>下载渠道：本地服务通过 HTTPS 从 Kenney 官方与 OpenGameArt 镜像获取，并在安装前校验文件。</small>\n              " + (_0x3a30b8 ? "<div class=\"storyboard-3d-model-pack-progress\" data-storyboard-3d-model-pack-progress>\n                    <div class=\"storyboard-3d-model-pack-progress-heading\">\n                      <strong>" + escapeHtml(getModelPackProgressMessage(modelPackInstallProgress)) + "</strong>\n                      <span>" + Math.round(modelPackInstallProgress.percent) + "%</span>\n                    </div>\n                    <progress max=\"100\" value=\"" + modelPackInstallProgress.percent + "\" aria-label=\"模型包下载进度\">" + Math.round(modelPackInstallProgress.percent) + "%</progress>\n                    <div class=\"storyboard-3d-model-pack-progress-meta\">\n                      <span>" + escapeHtml(formatDownloadedBytes(modelPackInstallProgress.downloadedBytes)) + " / " + escapeHtml(formatDownloadedBytes(modelPackInstallProgress.totalBytes)) + "</span>\n                      " + (modelPackInstallProgress.totalSources ? "<span>" + modelPackInstallProgress.completedSources + " / " + modelPackInstallProgress.totalSources + " 个资源包</span>" : "") + "\n                    </div>\n                    " + (modelPackInstallProgress.currentSource ? "<small title=\"" + escapeHtml(modelPackInstallProgress.currentSource) + "\">下载源 · " + escapeHtml(modelPackInstallProgress.currentSource) + "</small>" : "") + "\n                  </div>" : "") + "\n              " + (_0x5ed132?.error ? "<small class=\"storyboard-3d-model-pack-error\">" + escapeHtml(_0x5ed132.error) + "</small>" : "") + "\n            </div>\n            <footer>\n              <button type=\"button\" data-storyboard-3d-home-action=\"skip-model-pack\" " + (_0x3a30b8 ? "disabled" : "") + ">暂不下载</button>\n              <button type=\"button\" class=\"storyboard-3d-home-primary\" data-storyboard-3d-home-action=\"install-model-pack\" " + (_0x3a30b8 ? "disabled" : "") + ">" + (_0x3a30b8 ? "正在下载模型包…" : "下载模型包") + "</button>\n            </footer>\n          </section>\n        </div>" : "") + "\n  </div>";
}
export class Storyboard3DWorkspaceHome {
  constructor({
    getProjects: _0x275f9a,
    onCreateProject: _0x3fc747,
    onGenerateProject: _0x465eca,
    onOpenProject: _0x3f17b2,
    onCloneProject: _0x152008,
    onRenameProject: _0x38830a,
    onDeleteProject: _0x3c342a,
    onNotify: _0x30a067,
    modelPackApi = null,
    documentObject = globalThis.document,
    urlApi = globalThis.URL,
    setTimeoutFn = globalThis.setTimeout,
    clearTimeoutFn = globalThis.clearTimeout,
    modelPackProgressPollIntervalMs = 350
  } = {}) {
    this.document = documentObject;
    this.getProjects = _0x275f9a;
    this.onCreateProject = _0x3fc747;
    this.onGenerateProject = _0x465eca;
    this.onOpenProject = _0x3f17b2;
    this.onCloneProject = _0x152008;
    this.onRenameProject = _0x38830a;
    this.onDeleteProject = _0x3c342a;
    this.onNotify = _0x30a067;
    this.modelPackApi = modelPackApi;
    this.urlApi = urlApi;
    this.setTimeoutFn = setTimeoutFn;
    this.clearTimeoutFn = clearTimeoutFn;
    this.modelPackProgressPollIntervalMs = Math.min(500, Math.max(250, Number(modelPackProgressPollIntervalMs) || 350));
    this.root = null;
    this.searchQuery = "";
    this.prompt = "";
    const storyboard3DTextModelSelection = resolveStoryboard3DTextModelSelection();
    this.modelId = storyboard3DTextModelSelection.modelId;
    this.provider = storyboard3DTextModelSelection.provider;
    this.isGenerating = false;
    this.generationStatus = "";
    this.generationError = "";
    this.modelPackStatus = {
      state: "checking",
      installed: false,
      assets: [],
      error: ""
    };
    this.modelPackDialogOpen = false;
    this.referenceImageUrl = "";
    this.referenceImageName = "";
    this.referenceImages = [];
    this.openProjectMenuId = "";
    this.editingProjectId = "";
    this.editingProjectName = "";
    this.confirmingDeleteProjectId = "";
    this._modelPackCheckPromise = null;
    this._modelPackProgressTimer = null;
    this._modelPackProgressPollGeneration = 0;
    this._destroyed = false;
    this._promptForMissingModelPack = false;
    this._modelSelectorController = null;
    this._handleClick = this._handleClick.bind(this);
    this._handleInput = this._handleInput.bind(this);
    this._handleChange = this._handleChange.bind(this);
    this._handleKeyDown = this._handleKeyDown.bind(this);
  }
  mount() {
    if (this.root || !this.document?.body) {
      return this.root;
    }
    const element = this.document.createElement("section");
    element.id = "storyboard3DWorkspaceHome";
    element.className = "storyboard-3d-workspace-home";
    element.hidden = true;
    element.setAttribute("aria-hidden", "true");
    element.setAttribute("aria-label", "3D 场景预演项目首页");
    element.dataset.uiStop = "1";
    element.addEventListener("contextmenu", containWorkspaceContextMenu);
    element.addEventListener("pointerdown", event_4c1c37 => event_4c1c37.stopPropagation());
    element.addEventListener("wheel", event_3503ca => event_3503ca.stopPropagation(), {
      passive: true
    });
    element.addEventListener("click", this._handleClick);
    element.addEventListener("input", this._handleInput);
    element.addEventListener("change", this._handleChange);
    element.addEventListener("keydown", this._handleKeyDown);
    this.document.body.appendChild(element);
    this.root = element;
    this._destroyed = false;
    this._refreshModelPackStatus({
      promptIfMissing: false
    });
    return element;
  }
  _readProjects() {
    const _0xfbd0c9 = this.getProjects?.();
    if (Array.isArray(_0xfbd0c9)) {
      return _0xfbd0c9;
    } else {
      return [];
    }
  }
  render() {
    if (!this.root) {
      return;
    }
    const scrollTop = this.root.scrollTop;
    const _0x4c76f8 = this.root.contains(this.document?.activeElement) ? this.document.activeElement?.getAttribute?.("data-storyboard-3d-project-id") || "" : "";
    this._modelSelectorController?.destroy?.();
    this.root.innerHTML = renderHome({
      projects: this._readProjects(),
      searchQuery: this.searchQuery,
      prompt: this.prompt,
      modelId: this.modelId,
      provider: this.provider,
      isGenerating: this.isGenerating,
      generationStatus: this.generationStatus,
      generationError: this.generationError,
      modelPackStatus: this.modelPackStatus,
      modelPackDialogOpen: this.modelPackDialogOpen,
      referenceImageUrl: this.referenceImageUrl,
      referenceImageName: this.referenceImageName,
      referenceImages: this.referenceImages,
      openProjectMenuId: this.openProjectMenuId,
      editingProjectId: this.editingProjectId,
      editingProjectName: this.editingProjectName,
      confirmingDeleteProjectId: this.confirmingDeleteProjectId
    });
    this._bindModelSelector();
    this._applySearch();
    this.root.scrollTop = scrollTop;
    const element_8b61fc = this.root.querySelector("[data-storyboard-3d-project-rename-input]");
    if (element_8b61fc) {
      element_8b61fc.focus();
      element_8b61fc.select?.();
    } else if (_0x4c76f8) {
      this.focusProject(_0x4c76f8);
    }
  }
  _bindModelSelector() {
    const _0x390c3c = this.root?.querySelector("[data-aigen-text-model-selector]");
    if (!_0x390c3c) {
      return;
    }
    this._modelSelectorController = bindAIGenTextModelSelector(_0x390c3c, {
      modelId: this.modelId,
      provider: this.provider,
      getDisplayModelName: getDisplayModelName,
      documentObject: this.document,
      onChange: ({
        modelId: _0x455584
      }) => {
        const storyboard3DTextModelSelection = resolveStoryboard3DTextModelSelection(_0x455584);
        this.modelId = storyboard3DTextModelSelection.modelId;
        this.provider = storyboard3DTextModelSelection.provider;
        this._syncGenerationUi();
      }
    });
  }
  _syncGenerationUi() {
    if (!this.root) {
      return;
    }
    const _0xca7ec0 = Boolean(normalizeText(this.prompt) && this.modelId && this.provider && isStoryboard3DModelPackReady(this.modelPackStatus));
    const _0x2b9475 = this.root.querySelector("[data-storyboard-3d-home-action=\"generate-project\"]");
    if (_0x2b9475) {
      _0x2b9475.disabled = !_0xca7ec0 || this.isGenerating;
    }
    const _0xfc2384 = this.root.querySelector("[data-storyboard-3d-generate-label]");
    if (_0xfc2384) {
      _0xfc2384.textContent = this.isGenerating ? this.generationStatus || "正在创建 3D 场景" : "生成 3D 场景";
    }
    const _0x37dfa9 = this.root.querySelector(".storyboard-3d-home-composer");
    _0x37dfa9?.classList.toggle("is-generating", this.isGenerating);
    _0x37dfa9?.setAttribute("aria-busy", this.isGenerating ? "true" : "false");
    const _0x88ce15 = this.root.querySelector("[data-storyboard-3d-generation-loading]");
    if (_0x88ce15) {
      _0x88ce15.hidden = !this.isGenerating;
    }
    const _0x1ced91 = this.root.querySelector("[data-storyboard-3d-generation-loading-label]");
    if (_0x1ced91) {
      _0x1ced91.textContent = this.generationStatus || "正在创建 3D 场景";
    }
    const _0x5a1a7b = this.root.querySelector("[data-storyboard-3d-generation-error]");
    if (_0x5a1a7b) {
      _0x5a1a7b.hidden = !this.generationError;
      _0x5a1a7b.textContent = this.generationError;
    }
    const _0x1d732a = this.root.querySelector("[data-storyboard-3d-prompt-count]");
    if (_0x1d732a) {
      _0x1d732a.textContent = this.prompt.length + " / " + STORYBOARD_3D_PROMPT_MAX_CHARACTERS;
    }
  }
  async _generateProject() {
    if (this.isGenerating) {
      return null;
    }
    if (!isStoryboard3DModelPackReady(this.modelPackStatus)) {
      this.generationError = "请先下载 3D 场景基础模型包。";
      this.modelPackDialogOpen = true;
      this.render();
      return null;
    }
    const text = normalizeText(this.prompt);
    if (!text) {
      this.generationError = "请先描述要搭建的 3D 场景。";
      this._syncGenerationUi();
      return null;
    }
    if (typeof this.onGenerateProject !== "function") {
      this.generationError = "3D 场景生成功能尚未初始化。";
      this._syncGenerationUi();
      return null;
    }
    this.isGenerating = true;
    this.generationStatus = "正在规划场景、物体与镜头";
    this.generationError = "";
    this._syncGenerationUi();
    const _0x281d5b = this.referenceImages.filter(_0x197a15 => _0x197a15.file).map(_0x2e44ec => this.urlApi.createObjectURL(_0x2e44ec.file));
    try {
      const _0x5bcb3a = await this.onGenerateProject({
        prompt: text,
        model: this.modelId,
        provider: this.provider,
        assets: this.modelPackStatus.assets,
        inputImageUrls: _0x281d5b.length ? _0x281d5b : this.referenceImageUrl ? [this.referenceImageUrl] : [],
        onProgress: ({
          message: _0x463b2a
        } = {}) => {
          this.generationStatus = normalizeText(_0x463b2a) || "正在创建 3D 场景";
          this._syncGenerationUi();
        }
      });
      this.isGenerating = false;
      this.generationStatus = "";
      this.onNotify?.("3D 场景项目创建完成。", "success");
      this._syncGenerationUi();
      return _0x5bcb3a;
    } catch (error_604048) {
      this.isGenerating = false;
      this.generationStatus = "";
      this.generationError = normalizeText(error_604048?.message) || "3D 场景创建失败，请稍后重试。";
      this.onNotify?.(this.generationError, "error");
      this._syncGenerationUi();
      return null;
    } finally {
      _0x281d5b.forEach(_0x55e2dd => this.urlApi.revokeObjectURL(_0x55e2dd));
    }
  }
  _applySearch() {
    if (!this.root) {
      return;
    }
    const searchText = normalizeSearchText(this.searchQuery);
    let _0x572346 = 0;
    this.root.querySelectorAll("[data-storyboard-3d-project-search]").forEach(_0x4c21a0 => {
      const attribute = _0x4c21a0.getAttribute("data-storyboard-3d-project-search") || "";
      const _0x138a50 = !searchText || attribute.includes(searchText);
      _0x4c21a0.hidden = !_0x138a50;
      if (_0x138a50) {
        _0x572346 += 1;
      }
    });
    const _0x18a0f6 = this.root.querySelector("[data-storyboard-3d-search-empty]");
    if (_0x18a0f6) {
      _0x18a0f6.hidden = _0x572346 > 0 || !searchText;
    }
  }
  _findProject(_0x2da4f5) {
    const text = normalizeText(_0x2da4f5);
    return this._readProjects().find(_0xbec07e => _0xbec07e.projectId === text) || null;
  }
  _cloneProject(_0x1b813a) {
    const _0x2b979a = this._findProject(_0x1b813a);
    if (!_0x2b979a) {
      return false;
    }
    try {
      const _0x54fa17 = this.onCloneProject?.(_0x2b979a.projectId);
      if (!_0x54fa17) {
        this.onNotify?.("克隆项目失败。", "error");
        return false;
      }
      this.onNotify?.("已克隆：" + _0x2b979a.title, "success");
      this.render();
      return _0x54fa17;
    } catch (error_17ea22) {
      this.onNotify?.(error_17ea22?.message || "克隆项目失败。", "error");
      return false;
    }
  }
  _startProjectRename(_0x4418e1) {
    const _0x117631 = this._findProject(_0x4418e1);
    if (!_0x117631) {
      return false;
    }
    this.openProjectMenuId = "";
    this.confirmingDeleteProjectId = "";
    this.editingProjectId = _0x117631.projectId;
    this.editingProjectName = _0x117631.title;
    this.render();
    return true;
  }
  _commitProjectRename({
    render = true
  } = {}) {
    const editingProjectId = this.editingProjectId;
    const _0x5a7cc6 = this._findProject(editingProjectId);
    const _0x3e6e8d = normalizeText(this.editingProjectName).slice(0, 120);
    if (!_0x5a7cc6) {
      this._cancelProjectRename({
        render: render
      });
      return false;
    }
    if (!_0x3e6e8d) {
      this.onNotify?.("项目名称不能为空。", "error");
      if (render) {
        this.render();
      }
      return false;
    }
    if (_0x3e6e8d === _0x5a7cc6.title) {
      this._cancelProjectRename({
        render: render
      });
      return _0x5a7cc6;
    }
    try {
      const _0x43f156 = this.onRenameProject?.(editingProjectId, _0x3e6e8d);
      if (!_0x43f156) {
        this.onNotify?.("重命名项目失败。", "error");
        if (render) {
          this.render();
        }
        return false;
      }
      this.editingProjectId = "";
      this.editingProjectName = "";
      this.onNotify?.("已重命名：" + _0x3e6e8d, "success");
      if (render) {
        this.render();
      }
      return _0x43f156;
    } catch (error_8c990d) {
      this.onNotify?.(error_8c990d?.message || "重命名项目失败。", "error");
      if (render) {
        this.render();
      }
      return false;
    }
  }
  _cancelProjectRename({
    render = true
  } = {}) {
    const _0x3f388a = Boolean(this.editingProjectId);
    this.editingProjectId = "";
    this.editingProjectName = "";
    if (render && _0x3f388a) {
      this.render();
    }
    return _0x3f388a;
  }
  _closeProjectMenu() {
    if (!this.openProjectMenuId) {
      return false;
    }
    this.openProjectMenuId = "";
    this.root?.querySelectorAll(".storyboard-3d-home-project-card.is-menu-open").forEach(element_2ee499 => element_2ee499.classList.remove("is-menu-open"));
    this.root?.querySelectorAll(".storyboard-3d-home-project-menu:not([hidden])").forEach(_0x2ecc51 => {
      _0x2ecc51.hidden = true;
    });
    this.root?.querySelectorAll("[data-storyboard-3d-home-action=\"toggle-project-menu\"]").forEach(element_39b99d => element_39b99d.setAttribute("aria-expanded", "false"));
    return true;
  }
  _deleteProject(_0x591f1b) {
    const _0x969c3f = this._findProject(_0x591f1b);
    if (!_0x969c3f || this.confirmingDeleteProjectId !== _0x969c3f.projectId) {
      return false;
    }
    try {
      const _0x250ced = this.onDeleteProject?.(_0x969c3f.projectId);
      if (!_0x250ced) {
        this.onNotify?.("删除项目失败。", "error");
        this.render();
        return false;
      }
      this.confirmingDeleteProjectId = "";
      this.onNotify?.("已删除：" + _0x969c3f.title, "success");
      this.render();
      return true;
    } catch (error_571f62) {
      this.onNotify?.(error_571f62?.message || "删除项目失败。", "error");
      this.render();
      return false;
    }
  }
  _startProjectDelete(_0x51cb82) {
    const _0x9e1a06 = this._findProject(_0x51cb82);
    if (!_0x9e1a06) {
      return false;
    }
    this.openProjectMenuId = "";
    this._cancelProjectRename({
      render: false
    });
    this.confirmingDeleteProjectId = _0x9e1a06.projectId;
    this.render();
    [...(this.root?.querySelectorAll("[data-storyboard-3d-home-action=\"confirm-project-delete\"]") || [])].find(_0x2fbeaa => _0x2fbeaa.getAttribute("data-storyboard-3d-project-id") === _0x9e1a06.projectId)?.focus?.();
    return true;
  }
  _cancelProjectDelete({
    render = true,
    focusProjectId = ""
  } = {}) {
    const confirmingDeleteProjectId = this.confirmingDeleteProjectId || normalizeText(focusProjectId);
    const _0x2ca43d = Boolean(this.confirmingDeleteProjectId);
    this.confirmingDeleteProjectId = "";
    if (render && _0x2ca43d) {
      this.render();
    }
    if (render && confirmingDeleteProjectId) {
      [...(this.root?.querySelectorAll("[data-storyboard-3d-home-action=\"toggle-project-menu\"]") || [])].find(_0x311973 => _0x311973.getAttribute("data-storyboard-3d-project-id") === confirmingDeleteProjectId)?.focus?.();
    }
    return _0x2ca43d;
  }
  _handleClick(_0x2254d7) {
    const _0x141bf9 = _0x2254d7.target.closest("[data-storyboard-3d-home-action]");
    if (!_0x141bf9 || !this.root?.contains(_0x141bf9)) {
      this._closeProjectMenu();
      return;
    }
    const attribute = _0x141bf9.getAttribute("data-storyboard-3d-home-action");
    const attribute2 = _0x141bf9.getAttribute("data-storyboard-3d-project-id") || "";
    if (attribute === "toggle-project-menu") {
      this._cancelProjectDelete({
        render: false
      });
      this.openProjectMenuId = this.openProjectMenuId === attribute2 ? "" : attribute2;
      this._cancelProjectRename({
        render: false
      });
      this.render();
      if (this.openProjectMenuId) {
        [...(this.root?.querySelectorAll("[data-storyboard-3d-home-action=\"clone-project\"]") || [])].find(_0x4495b5 => _0x4495b5.getAttribute("data-storyboard-3d-project-id") === attribute2)?.focus?.();
      }
      return;
    }
    if (attribute === "clone-project") {
      this.openProjectMenuId = "";
      this._cloneProject(attribute2);
      return;
    }
    if (attribute === "start-project-rename") {
      this._startProjectRename(attribute2);
      return;
    }
    if (attribute === "delete-project") {
      this._startProjectDelete(attribute2);
      return;
    }
    if (attribute === "confirm-project-delete") {
      if (this.confirmingDeleteProjectId === attribute2) {
        this._deleteProject(attribute2);
      }
      return;
    }
    if (attribute === "cancel-project-delete") {
      this._cancelProjectDelete({
        focusProjectId: attribute2
      });
      return;
    }
    this._closeProjectMenu();
    if (attribute === "choose-reference-image") {
      this.root?.querySelector("[data-storyboard-3d-reference-image-input]")?.click();
      return;
    }
    if (attribute === "remove-reference-image") {
      const _0x4d87c5 = Number(_0x141bf9.dataset.referenceIndex);
      if (Number.isInteger(_0x4d87c5) && this.referenceImages[_0x4d87c5]) {
        this.urlApi?.revokeObjectURL?.(this.referenceImages[_0x4d87c5].url);
        this.referenceImages.splice(_0x4d87c5, 1);
        this.referenceImageUrl = this.referenceImages[0]?.url || "";
        this.referenceImageName = this.referenceImages[0]?.name || "";
      } else {
        this._clearReferenceImage();
      }
      this.render();
      return;
    }
    if (attribute === "install-model-pack") {
      this._installModelPack();
      return;
    }
    if (attribute === "skip-model-pack") {
      this.modelPackDialogOpen = false;
      this.generationError = "未下载模型包，暂时不能生成 3D 场景。";
      this.render();
      return;
    }
    if (attribute === "generate-project") {
      this._generateProject();
      return;
    }
    if (attribute === "new-project") {
      this.onCreateProject?.();
      return;
    }
    if (attribute === "open-project") {
      this.onOpenProject?.(attribute2);
    }
  }
  _handleInput(_0x5969dc) {
    if (_0x5969dc.target.matches("[data-storyboard-3d-project-rename-input]")) {
      this.editingProjectName = String(_0x5969dc.target.value || "").slice(0, 120);
      return;
    }
    if (_0x5969dc.target.matches("[data-storyboard-3d-prompt-input]")) {
      this.prompt = String(_0x5969dc.target.value || "").slice(0, STORYBOARD_3D_PROMPT_MAX_CHARACTERS);
      this.generationError = "";
      this._syncGenerationUi();
      return;
    }
    if (!_0x5969dc.target.matches("[data-storyboard-3d-project-search-input]")) {
      return;
    }
    this.searchQuery = String(_0x5969dc.target.value || "");
    this._applySearch();
  }
  _handleChange(_0x3df679) {
    if (_0x3df679.target.matches("[data-storyboard-3d-project-rename-input]")) {
      this._commitProjectRename({
        render: false
      });
      this.setTimeoutFn?.(() => {
        if (!this._destroyed) {
          this.render();
        }
      }, 0);
      return;
    }
    if (!_0x3df679.target.matches("[data-storyboard-3d-reference-image-input]")) {
      return;
    }
    const _0x5e51a6 = Array.from(_0x3df679.target.files || []);
    _0x3df679.target.value = "";
    if (!_0x5e51a6.length) {
      return;
    }
    if (_0x5e51a6.some(_0x2929c5 => !String(_0x2929c5.type || "").toLowerCase().startsWith("image/") || _0x2929c5.size > 33554432) || this.referenceImages.length + _0x5e51a6.length > 6) {
      this.generationError = "最多添加 6 张参考图，每张图片不超过 32 MB。";
      this._syncGenerationUi();
      return;
    }
    this.referenceImages.push(..._0x5e51a6.map(_0xed8158 => ({
      file: _0xed8158,
      url: this.urlApi?.createObjectURL?.(_0xed8158) || "",
      name: String(_0xed8158.name || "参考图")
    })));
    this.referenceImageUrl = this.referenceImages[0]?.url || "";
    this.referenceImageName = this.referenceImages[0]?.name || "";
    if (!this.referenceImageUrl) {
      this.generationError = "无法读取参考图，请重新选择。";
    }
    this.render();
  }
  _clearReferenceImage() {
    for (const _0x40f91f of new Set([this.referenceImageUrl, ...this.referenceImages.map(_0x4d9988 => _0x4d9988.url)].filter(Boolean))) {
      this.urlApi?.revokeObjectURL?.(_0x40f91f);
    }
    this.referenceImages = [];
    this.referenceImageUrl = "";
    this.referenceImageName = "";
  }
  async _refreshModelPackStatus({
    promptIfMissing = false
  } = {}) {
    if (promptIfMissing) {
      this._promptForMissingModelPack = true;
    }
    if (this.modelPackStatus.state === "installing") {
      return this.modelPackStatus;
    }
    if (this._modelPackCheckPromise) {
      return this._modelPackCheckPromise;
    }
    if (typeof this.modelPackApi?.getStatus !== "function") {
      this.modelPackStatus = {
        state: "error",
        installed: false,
        assets: [],
        error: "模型包服务尚未初始化。"
      };
      if (this._promptForMissingModelPack) {
        this.modelPackDialogOpen = true;
      }
      this.render();
      return this.modelPackStatus;
    }
    this.modelPackStatus = {
      ...this.modelPackStatus,
      state: "checking",
      error: ""
    };
    this._syncGenerationUi();
    const _0x310e5c = Promise.resolve(this.modelPackApi.getStatus()).then(_0x1713f1 => {
      const _0x1e4137 = Array.isArray(_0x1713f1?.assets) ? _0x1713f1.assets : [];
      const _0x46e96d = _0x1713f1?.installed === true && _0x1e4137.length > 0;
      this.modelPackStatus = {
        ..._0x1713f1,
        state: _0x46e96d ? "installed" : "missing",
        installed: _0x46e96d,
        assets: _0x1e4137,
        error: ""
      };
      this.modelPackDialogOpen = !_0x46e96d && this._promptForMissingModelPack;
      this.render();
      return this.modelPackStatus;
    }).catch(_0x24075c => {
      this.modelPackStatus = {
        state: "error",
        installed: false,
        assets: [],
        error: normalizeText(_0x24075c?.message) || "无法检测模型包状态。"
      };
      if (this._promptForMissingModelPack) {
        this.modelPackDialogOpen = true;
      }
      this.render();
      return this.modelPackStatus;
    }).finally(() => {
      this._modelPackCheckPromise = null;
    });
    this._modelPackCheckPromise = _0x310e5c;
    return _0x310e5c;
  }
  async _installModelPack() {
    if (this.modelPackStatus.state === "installing") {
      return null;
    }
    if (typeof this.modelPackApi?.install !== "function") {
      this.modelPackStatus = {
        ...this.modelPackStatus,
        error: "模型包下载服务尚未初始化。"
      };
      this.render();
      return null;
    }
    this.modelPackDialogOpen = true;
    this.modelPackStatus = {
      ...this.modelPackStatus,
      state: "installing",
      installed: false,
      error: "",
      installProgress: {
        state: "downloading",
        downloadedBytes: 0,
        totalBytes: Math.max(0, Number(this.modelPackStatus.downloadBytes) || 0),
        percent: 0,
        currentSource: "",
        completedSources: 0,
        totalSources: 0,
        message: "正在连接模型包下载源"
      }
    };
    this.render();
    try {
      const _0x47f972 = this.modelPackApi.install();
      this._startModelPackProgressPolling();
      const _0x14003c = await _0x47f972;
      const _0x53d486 = Array.isArray(_0x14003c?.assets) ? _0x14003c.assets : [];
      if (_0x14003c?.installed !== true || _0x53d486.length === 0) {
        throw new Error("模型包下载未完成，请重试。");
      }
      this._stopModelPackProgressPolling();
      this.modelPackStatus = {
        ..._0x14003c,
        state: "installed",
        installed: true,
        assets: _0x53d486,
        error: ""
      };
      this.modelPackDialogOpen = false;
      this.generationError = "";
      this.onNotify?.("3D 场景基础模型包下载完成。", "success");
      this.render();
      return this.modelPackStatus;
    } catch (error_573145) {
      this._stopModelPackProgressPolling();
      try {
        const _0x21709d = await this.modelPackApi.getStatus?.();
        const _0x5391a9 = Array.isArray(_0x21709d?.assets) ? _0x21709d.assets : [];
        if (_0x21709d?.installed === true && _0x5391a9.length > 0) {
          this.modelPackStatus = {
            ..._0x21709d,
            state: "installed",
            installed: true,
            assets: _0x5391a9,
            error: ""
          };
          this.modelPackDialogOpen = false;
          this.generationError = "";
          this.onNotify?.("3D 场景基础模型包下载完成。", "success");
          this.render();
          return this.modelPackStatus;
        }
      } catch {}
      this.modelPackStatus = {
        state: "error",
        installed: false,
        assets: [],
        error: normalizeText(error_573145?.message) || "模型包下载失败，请稍后重试。"
      };
      this.modelPackDialogOpen = true;
      this.render();
      return null;
    }
  }
  _startModelPackProgressPolling() {
    this._stopModelPackProgressPolling();
    if (typeof this.modelPackApi?.getStatus !== "function") {
      return;
    }
    const _0x24e369 = ++this._modelPackProgressPollGeneration;
    const _0x23218e = async () => {
      if (this._destroyed || _0x24e369 !== this._modelPackProgressPollGeneration || this.modelPackStatus.state !== "installing") {
        return;
      }
      try {
        const status = await this.modelPackApi.getStatus();
        if (this._destroyed || _0x24e369 !== this._modelPackProgressPollGeneration || this.modelPackStatus.state !== "installing") {
          return;
        }
        this.modelPackStatus = {
          ...this.modelPackStatus,
          ...status,
          state: "installing",
          installed: false,
          assets: this.modelPackStatus.assets,
          error: ""
        };
        this.render();
      } catch {}
      if (this._destroyed || _0x24e369 !== this._modelPackProgressPollGeneration || this.modelPackStatus.state !== "installing") {
        return;
      }
      this._modelPackProgressTimer = this.setTimeoutFn?.(_0x23218e, this.modelPackProgressPollIntervalMs);
    };
    _0x23218e();
  }
  _stopModelPackProgressPolling() {
    this._modelPackProgressPollGeneration += 1;
    if (this._modelPackProgressTimer !== null) {
      this.clearTimeoutFn?.(this._modelPackProgressTimer);
      this._modelPackProgressTimer = null;
    }
  }
  _handleKeyDown(event) {
    if (event.key === "Escape" && this.confirmingDeleteProjectId) {
      event.preventDefault();
      this._cancelProjectDelete();
      return;
    }
    if (event.target.matches("[data-storyboard-3d-project-rename-input]")) {
      if (event.isComposing) {
        return;
      }
      if (event.key === "Enter") {
        event.preventDefault();
        this.editingProjectName = String(event.target.value || "").slice(0, 120);
        this._commitProjectRename();
      } else if (event.key === "Escape") {
        event.preventDefault();
        this._cancelProjectRename();
      }
      return;
    }
    if (!event.target.matches("[data-storyboard-3d-prompt-input]")) {
      return;
    }
    if (event.isComposing || event.key !== "Enter" || !event.ctrlKey && !event.metaKey) {
      return;
    }
    event.preventDefault();
    this._generateProject();
  }
  show() {
    this.mount();
    if (!this.root) {
      return null;
    }
    this.render();
    this.root.hidden = false;
    this.root.setAttribute("aria-hidden", "false");
    this._refreshModelPackStatus({
      promptIfMissing: true
    });
    return this;
  }
  hide() {
    if (!this.root) {
      return false;
    }
    this.openProjectMenuId = "";
    this.editingProjectId = "";
    this.editingProjectName = "";
    this.confirmingDeleteProjectId = "";
    this.root.hidden = true;
    this.root.setAttribute("aria-hidden", "true");
    return true;
  }
  isVisible() {
    return Boolean(this.root && !this.root.hidden);
  }
  focusProject(_0xa81687) {
    const _0x243fe1 = String(_0xa81687 || "").trim();
    if (!_0x243fe1 || !this.root || this.root.hidden) {
      return false;
    }
    const element_36657b = [...this.root.querySelectorAll(".storyboard-3d-home-project-details[data-storyboard-3d-home-action=\"open-project\"]")].find(_0x47884a => _0x47884a.getAttribute("data-storyboard-3d-project-id") === _0x243fe1);
    if (!element_36657b || typeof element_36657b.focus !== "function") {
      return false;
    }
    element_36657b.focus({
      preventScroll: true
    });
    return true;
  }
  destroy() {
    this._destroyed = true;
    this._stopModelPackProgressPolling();
    if (!this.root) {
      return;
    }
    this.root.removeEventListener("contextmenu", containWorkspaceContextMenu);
    this.root.removeEventListener("click", this._handleClick);
    this.root.removeEventListener("input", this._handleInput);
    this.root.removeEventListener("change", this._handleChange);
    this.root.removeEventListener("keydown", this._handleKeyDown);
    this._modelSelectorController?.destroy?.();
    this._modelSelectorController = null;
    this._clearReferenceImage();
    this.root.remove();
    this.root = null;
  }
}
export function initStoryboard3DWorkspaceHome(_0x2ff9a6 = {}) {
  const storyboard3DWorkspaceHome = new Storyboard3DWorkspaceHome(_0x2ff9a6);
  storyboard3DWorkspaceHome.mount();
  return storyboard3DWorkspaceHome;
}
