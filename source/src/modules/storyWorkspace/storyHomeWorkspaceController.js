import { createDemoStoryWorkspaceData } from "./storyWorkspaceData.js";
import { normalizeStoryWorkspaceAssetData } from "./storyAssetAppearances.js";
import { getStoryHomeGenerateButtonLabel, getStoryHomeModeDescription, renderStoryHomeComposerBody, renderStoryHomeModelBar } from "./storyHomePresentation.js";
import { STORY_HOME_REWRITE_SOURCE_HINT, canStartStoryHomeGeneration, hasStoryHomeReferenceScript } from "./storyHomeRewrite.js";
import { STORY_IDEA_MAX_CHARACTERS, STORY_SCRIPT_MAX_CHARACTERS, getStoryScriptModeHint, normalizeStoryProjectPlanning, normalizeStoryScriptMode, resolveStoryTextProviderProfileId } from "./storyProjectPlanning.js";
import { duplicateStoryProjectEntry } from "./storyProjectSession.js";
import { syncStoryAsyncButton } from "./storyAsyncButtonPresentation.js";
import { getStoryWorkspaceModelChoice, resolveStoryVideoInputTextModelId } from "./storyWorkspaceModelCatalog.js";
import { resolveStoryVideoReplicationHomeTab } from "./storyVideoReplication.js";
function normalizeText(_0x310167) {
  return String(_0x310167 ?? "").trim();
}
export function createStoryHomeWorkspaceController({
  state: _0x57d133,
  root: element_4d56a2,
  viewport: element_37e680,
  documentObject = globalThis.document,
  windowObject = globalThis.window || globalThis,
  projectData: _0x260946,
  extractDocumentText: _0xfe5af4,
  syncCurrentProjectEntry: _0x2e3b44,
  beginProjectSession: _0x2c593f,
  advanceProjectSession: _0x29c759,
  invalidateProjectRuntime: _0x1f306b,
  releaseReplicationSourcePreviewUrls: _0x1df6eb,
  schedulePersistence: _0x31b651,
  render: _0x3e53a1,
  showToast: _0x17e886,
  showTaskResultToast: _0x372c60,
  refreshTextModelSelector: _0x71a456
} = {}) {
  if (!_0x57d133 || !element_4d56a2 || !element_37e680 || !documentObject || typeof _0x260946?.addEntry !== "function" || typeof _0x2e3b44 !== "function" || typeof _0x2c593f !== "function" || typeof _0x29c759 !== "function" || typeof _0x1f306b !== "function" || typeof _0x1df6eb !== "function" || typeof _0x31b651 !== "function" || typeof _0x3e53a1 !== "function" || typeof _0x17e886 !== "function" || typeof _0x372c60 !== "function" || typeof _0x71a456 !== "function") {
    throw new TypeError("Story home workspace requires project, persistence, and presentation adapters.");
  }
  function _0x27684a({
    preserveCurrentProject = true
  } = {}) {
    if (_0x57d133.hasCreatedProject && preserveCurrentProject) {
      _0x2e3b44();
    }
    _0x2c593f();
    _0x57d133.homeTab = _0x57d133.workspaceSurface === "replication" ? "replication" : "generate";
    _0x57d133.scriptMode = "plot";
    _0x57d133.uploadInputMode = "file";
    _0x57d133.projectTitleEdited = false;
    _0x57d133.idea = "";
    _0x1df6eb();
    _0x57d133.replicationSourceFiles = [];
    _0x57d133.scriptFileName = "";
    _0x57d133.scriptText = "";
    _0x57d133.scriptCharacterCount = null;
    _0x57d133.hasCreatedProject = false;
    _0x57d133.openProjectMenuId = "";
    _0x57d133.pendingDeleteProjectId = "";
    _0x260946.replaceCurrent(normalizeStoryWorkspaceAssetData(createDemoStoryWorkspaceData()));
    _0x57d133.data.project.planning = normalizeStoryProjectPlanning(_0x57d133.data.project, {
      allowDeveloperPromptModes: _0x57d133.developerModeAvailable
    });
    _0x57d133.assetSelectionMode = false;
    _0x57d133.selectedAssetIds = [];
    _0x57d133.scriptSelectionMode = false;
    _0x57d133.selectedScriptEpisodeIds = [];
    _0x57d133.generatingEpisodeScriptId = "";
    _0x57d133.isBatchGeneratingScripts = false;
    _0x57d133.episodeScriptBatchId = "";
    _0x57d133.episodeScriptBatchCancelRequested = false;
    _0x57d133.scriptGenerationFocusMode = false;
    _0x57d133.outlineSectionOpenState = {};
    _0x57d133.episodeScriptGenerationStatus = "";
    _0x57d133.assetAppearanceIndexes = {};
    _0x57d133.characterVoiceEditor = null;
    _0x57d133.characterVoicePanelMotion = "";
    _0x57d133.pendingCharacterVoiceAssetId = "";
    _0x57d133.pendingDeleteClipId = "";
    _0x57d133.pendingDeleteAssetAppearanceKey = "";
    _0x57d133.clipSelectionMode = false;
    _0x57d133.selectedClipGenerationIds = [];
    _0x57d133.clipBatchGenerationByEpisode = {};
  }
  function _0x109fa9() {
    const set = new Set(_0x57d133.projects.map(_0x39a8ea => normalizeText(_0x39a8ea?.id || _0x39a8ea?.data?.project?.id)).filter(Boolean));
    const _0x5506fb = "story-" + Date.now() + "-copy";
    let _0x4e1065 = _0x5506fb;
    let _0x2f49ef = 2;
    while (set.has(_0x4e1065)) {
      _0x4e1065 = _0x5506fb + "-" + _0x2f49ef;
      _0x2f49ef += 1;
    }
    return _0x4e1065;
  }
  function _0x84c4a0(_0x42cf19) {
    const text = normalizeText(_0x42cf19);
    const _0x572cf5 = () => {
      const _0x53bb62 = [...element_4d56a2.querySelectorAll("[data-story-project-title]")].find(_0x7cebaf => normalizeText(_0x7cebaf.dataset.storyProjectTitle) === text);
      _0x53bb62?.focus();
      _0x53bb62?.select();
    };
    if (typeof windowObject.requestAnimationFrame === "function") {
      windowObject.requestAnimationFrame(_0x572cf5);
    } else {
      _0x572cf5();
    }
  }
  function _0x5c9fde(_0x20d66d) {
    _0x2e3b44();
    const text = normalizeText(_0x20d66d);
    const entry = _0x260946.getEntry(text);
    const _0x97834f = duplicateStoryProjectEntry(entry, {
      projectId: _0x109fa9()
    });
    if (!_0x97834f?.data?.project) {
      _0x17e886("复制项目失败，请刷新后重试。", "error");
      return false;
    }
    _0x260946.addEntry(_0x97834f);
    _0x29c759(_0x57d133, _0x97834f.id);
    _0x57d133.openProjectMenuId = "";
    _0x57d133.pendingDeleteProjectId = "";
    _0x31b651({
      immediate: true
    });
    _0x3e53a1();
    _0x17e886("已创建“" + _0x97834f.title + "”。", "success");
    return true;
  }
  function _0x48fcdc(_0x2f391a, _0x36b1) {
    _0x2e3b44();
    const text = normalizeText(_0x2f391a);
    const entry = _0x260946.getEntry(text);
    if (!entry) {
      _0x17e886("项目状态更新失败，请刷新后重试。", "error");
      return false;
    }
    entry.archivedAt = _0x36b1 ? Date.now() : 0;
    entry.updatedAt = Date.now();
    _0x57d133.openProjectMenuId = "";
    _0x57d133.pendingDeleteProjectId = "";
    _0x31b651({
      immediate: true
    });
    _0x3e53a1();
    _0x17e886(_0x36b1 ? "剧本项目已归档。" : "剧本项目已取消归档。", "success");
    return true;
  }
  function _0x3c9ee4(_0x156682) {
    const text = normalizeText(_0x156682);
    if (!text) {
      return false;
    }
    if (!_0x260946.removeEntry(text)) {
      _0x57d133.openProjectMenuId = "";
      _0x57d133.pendingDeleteProjectId = "";
      _0x3e53a1();
      return false;
    }
    _0x1f306b(text);
    if (normalizeText(_0x57d133.data?.project?.id) === text) {
      _0x2c593f();
      _0x57d133.hasCreatedProject = false;
      _0x27684a({
        preserveCurrentProject: false
      });
      _0x57d133.view = "home";
    } else {
      _0x57d133.openProjectMenuId = "";
      _0x57d133.pendingDeleteProjectId = "";
    }
    _0x31b651({
      immediate: true
    });
    _0x3e53a1();
    _0x17e886("剧本项目已删除。", "success");
    return true;
  }
  function _0x73d6cc() {
    const _0x21ed63 = element_37e680.querySelector(".story-page.is-current");
    const element_312c7d = _0x21ed63?.querySelector("[data-story-action=\"generate-story\"], [data-collaboration-start]");
    const _0x489d02 = _0x57d133.homeTab === "collaborate" ? Boolean(_0x57d133.idea?.trim()) : canStartStoryHomeGeneration(_0x57d133);
    if (element_312c7d) {
      element_312c7d.disabled = !_0x489d02 || _0x57d133.isGeneratingStory;
      syncStoryAsyncButton(element_312c7d, _0x57d133.isGeneratingStory);
      const _0x58c38c = element_312c7d.querySelector("[data-story-generate-label]");
      if (_0x58c38c) {
        _0x58c38c.textContent = getStoryHomeGenerateButtonLabel(_0x57d133);
      }
      const _0x1be15e = element_312c7d.querySelector(".story-generate-arrow");
      if (_0x1be15e) {
        _0x1be15e.hidden = _0x57d133.isGeneratingStory;
      }
    }
    const element_2e2356 = _0x21ed63?.querySelector("[data-story-script-mode-control]");
    if (element_2e2356) {
      const storyScriptMode = normalizeStoryScriptMode(_0x57d133.scriptMode);
      const _0x214236 = storyScriptMode === "narration" ? "解说模式" : "剧情模式";
      const _0x3e4c9c = storyScriptMode === "narration" ? "剧情模式" : "解说模式";
      element_2e2356.hidden = !["generate", "collaborate"].includes(_0x57d133.homeTab);
      element_2e2356.dataset.storyScriptMode = storyScriptMode;
      element_2e2356.classList.toggle("is-narration", storyScriptMode === "narration");
      element_2e2356.setAttribute("aria-pressed", String(storyScriptMode === "narration"));
      element_2e2356.setAttribute("aria-label", "当前" + _0x214236 + "，点击切换为" + _0x3e4c9c);
      const _0x30baf1 = element_2e2356.querySelector("[data-story-script-mode-label]");
      if (_0x30baf1) {
        _0x30baf1.textContent = _0x214236;
      }
    }
    const _0x1bc003 = _0x21ed63?.querySelector("[data-story-script-mode-hint]");
    if (_0x1bc003) {
      _0x1bc003.textContent = hasStoryHomeReferenceScript(_0x57d133) ? STORY_HOME_REWRITE_SOURCE_HINT : getStoryScriptModeHint(_0x57d133.scriptMode);
    }
    const _0x2c4185 = _0x21ed63?.querySelector("[data-story-planning-picker=\"episodeCount\"]");
    if (_0x2c4185) {
      _0x2c4185.hidden = !["generate", "collaborate"].includes(_0x57d133.homeTab);
    }
    const _0x25b18d = _0x21ed63?.querySelector("[data-story-planning-picker=\"promptMode\"]");
    if (_0x25b18d) {
      _0x25b18d.hidden = false;
    }
    const _0x2e85bf = _0x21ed63?.querySelector("[data-story-planning-picker=\"targetLocale\"]");
    if (_0x2e85bf) {
      _0x2e85bf.hidden = _0x57d133.homeTab !== "replication";
    }
    const _0xdc6483 = _0x21ed63?.querySelector(".story-home-composer");
    _0xdc6483?.classList.toggle("is-generating", _0x57d133.isGeneratingStory);
    _0xdc6483?.setAttribute("aria-busy", _0x57d133.isGeneratingStory ? "true" : "false");
    const _0x339d22 = _0x21ed63?.querySelector("[data-story-generation-loading]");
    if (_0x339d22) {
      _0x339d22.hidden = !_0x57d133.isGeneratingStory;
    }
    const _0x323eca = _0x21ed63?.querySelector("[data-story-generation-loading-label]");
    if (_0x323eca) {
      _0x323eca.textContent = _0x57d133.generationStatus || "正在创建剧情";
    }
    const _0x53b4d4 = _0x21ed63?.querySelector("[data-story-idea-count]");
    if (_0x53b4d4) {
      _0x53b4d4.textContent = _0x57d133.idea.length + " / " + STORY_IDEA_MAX_CHARACTERS;
    }
    const _0x127f75 = _0x21ed63?.querySelector("[data-story-paste-count]");
    if (_0x127f75) {
      _0x127f75.textContent = _0x57d133.scriptText.length + " / " + STORY_SCRIPT_MAX_CHARACTERS;
    }
  }
  function _0x4717df(_0x319f7c) {
    if (_0x319f7c === "collaborate" && _0x57d133.developerModeAvailable !== true) {
      return false;
    }
    const storyVideoReplicationHomeTab = resolveStoryVideoReplicationHomeTab(_0x57d133, _0x319f7c);
    if (_0x319f7c === "replication" && storyVideoReplicationHomeTab !== _0x319f7c) {
      return false;
    }
    if (_0x57d133.homeTab === storyVideoReplicationHomeTab) {
      return false;
    }
    _0x57d133.homeTab = storyVideoReplicationHomeTab;
    const element_ee0140 = element_37e680.querySelector(".story-page.is-current");
    const element_7f47ce = element_ee0140?.querySelector("[data-story-home-tabs]");
    const _0x214105 = element_ee0140?.querySelector(".story-home-composer-body");
    if (!element_7f47ce || !_0x214105) {
      _0x3e53a1();
      return;
    }
    element_7f47ce.dataset.activeTab = storyVideoReplicationHomeTab;
    const _0x473d5a = element_ee0140.querySelector("[data-story-home-mode-description]");
    if (_0x473d5a) {
      _0x473d5a.textContent = getStoryHomeModeDescription(storyVideoReplicationHomeTab);
    }
    element_7f47ce.querySelectorAll("[data-story-home-tab]").forEach(element_2c43ea => {
      const _0x126c7c = element_2c43ea.dataset.storyHomeTab === storyVideoReplicationHomeTab;
      element_2c43ea.classList.toggle("is-active", _0x126c7c);
      element_2c43ea.setAttribute("aria-selected", String(_0x126c7c));
      element_2c43ea.tabIndex = _0x126c7c ? 0 : -1;
    });
    if (storyVideoReplicationHomeTab === "replication") {
      const storyVideoInputTextModelId = resolveStoryVideoInputTextModelId(_0x57d133.models.text);
      if (storyVideoInputTextModelId) {
        const storyWorkspaceModelChoice = getStoryWorkspaceModelChoice("text", storyVideoInputTextModelId);
        _0x57d133.models.text = storyVideoInputTextModelId;
        _0x57d133.textProvider = storyWorkspaceModelChoice?.provider || _0x57d133.textProvider;
        _0x57d133.textProviderProfileId = resolveStoryTextProviderProfileId(_0x57d133.textProvider, _0x57d133.textProviderProfileId);
      }
    }
    _0x214105.innerHTML = renderStoryHomeComposerBody(_0x57d133);
    const _0x549eae = element_ee0140.querySelector(".story-home-model-bar");
    const element = documentObject.createElement("template");
    element.innerHTML = renderStoryHomeModelBar(_0x57d133).trim();
    const firstElementChild = element.content.firstElementChild;
    if (_0x549eae && firstElementChild) {
      _0x549eae.replaceWith(firstElementChild);
      _0x71a456(element_ee0140);
    }
    _0x73d6cc();
    _0x31b651();
    return true;
  }
  function _0x5fbeb8(_0x517db4) {
    const storyScriptMode = normalizeStoryScriptMode(_0x517db4);
    if (_0x57d133.scriptMode === storyScriptMode) {
      return false;
    }
    _0x57d133.scriptMode = storyScriptMode;
    _0x73d6cc();
    _0x31b651();
    return true;
  }
  async function _0x303d33(_0x235894) {
    if (!_0x235894) {
      return false;
    }
    if (typeof _0xfe5af4 !== "function") {
      _0x17e886("剧本文档解析服务尚未初始化。", "error");
      return false;
    }
    const data = _0x57d133.data;
    _0x57d133.isParsingDocument = true;
    _0x3e53a1();
    try {
      const _0x2df689 = await _0xfe5af4(_0x235894);
      if (_0x57d133.data !== data) {
        return false;
      }
      const _0x44db80 = String(_0x2df689?.text || "").slice(0, STORY_SCRIPT_MAX_CHARACTERS);
      if (!normalizeText(_0x44db80)) {
        throw new Error("文档解析结果没有可用文本。");
      }
      _0x57d133.scriptCharacterCount = Number.isFinite(_0x2df689?.characterCount) ? _0x2df689.characterCount : _0x44db80.length;
      _0x57d133.scriptText = _0x44db80;
      _0x57d133.uploadInputMode = "file";
      _0x57d133.scriptFileName = _0x235894.name;
      if (!_0x57d133.hasCreatedProject) {
        _0x57d133.data.project.sourceDocument = {
          fileName: _0x235894.name,
          text: _0x44db80,
          characterCount: _0x57d133.scriptCharacterCount
        };
      }
      _0x31b651({
        immediate: true
      });
      _0x372c60("剧本文档解析完成。", "success");
      return true;
    } catch (error_5591f2) {
      _0x372c60(error_5591f2?.message || "剧本文档解析失败。", "error", error_5591f2);
      return false;
    } finally {
      _0x57d133.isParsingDocument = false;
      _0x3e53a1();
    }
  }
  return {
    deleteProject: _0x3c9ee4,
    duplicateProject: _0x5c9fde,
    focusProjectTitle: _0x84c4a0,
    resetCreationState: _0x27684a,
    selectScriptFile: _0x303d33,
    selectScriptMode: _0x5fbeb8,
    setProjectArchived: _0x48fcdc,
    switchTab: _0x4717df,
    syncGenerateState: _0x73d6cc
  };
}
