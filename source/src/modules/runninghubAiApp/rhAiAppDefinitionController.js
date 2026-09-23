import { fetchRunningHubDefinition } from "../../../api/runningHubDefinitionApi.js";
import { isRunningHubSource, SOURCE_TYPES } from "./rhAiAppSources.js";
import { parseRunningHubAiAppInput } from "./rhAiAppImport.js";
import { createRunningHubWorkflowComponentDrafts } from "./rhWorkflowImport.js";
import { resolveRunningHubModelApiBaseUrl } from "../runningHubProviderProfiles.js";
export function createRhAiAppDefinitionController(_0x524f30, {
  fetchDefinition = fetchRunningHubDefinition
} = {}) {
  let _0x30b27f = null;
  let _0x32f4f2 = null;
  let element_19151a = null;
  let element_477cb1 = null;
  let element_533f95 = null;
  const _0x52a73c = _0x5c38bc => {
    const _0x3344f2 = _0x524f30.workflowInputFieldEl?.querySelector("[data-role=\"workflow-input-shell\"]");
    _0x3344f2?.setAttribute("aria-busy", String(_0x5c38bc));
    _0x3344f2?.classList.toggle("is-loading", _0x5c38bc);
  };
  const _0x46a9f3 = _0x11c717 => {
    if (!element_533f95) {
      return;
    }
    element_533f95.disabled = _0x11c717;
    element_533f95.setAttribute("aria-busy", String(_0x11c717));
    element_533f95.classList.toggle("is-loading", _0x11c717);
    element_533f95.querySelector("span").textContent = _0x11c717 ? "正在获取…" : "获取配置";
  };
  const _0x5d4dc2 = {
    syncInputSource() {
      if (!isRunningHubSource(_0x524f30.sourceType)) {
        return;
      }
      const _0x4de8a5 = _0x524f30._getInputText();
      let _0x1a9163;
      try {
        _0x1a9163 = JSON.parse(_0x4de8a5);
      } catch {}
      let _0x30a646;
      let _0x31ee20;
      let runningHubProfileId = _0x524f30.runningHubProfileId;
      if (_0x1a9163?.workflow) {
        _0x31ee20 = createRunningHubWorkflowComponentDrafts(_0x4de8a5).parsed.workflowId;
        _0x30a646 = SOURCE_TYPES.runninghubWorkflow;
      } else {
        const runningHubAiAppInput = parseRunningHubAiAppInput(_0x4de8a5);
        if (!runningHubAiAppInput.body.appId && !runningHubAiAppInput.body.aiAppId && runningHubAiAppInput.body.workflowId) {
          return;
        }
        _0x31ee20 = runningHubAiAppInput.appId;
        runningHubProfileId = runningHubAiAppInput.providerProfileId || runningHubProfileId;
        _0x30a646 = SOURCE_TYPES.runninghub;
      }
      if (_0x524f30.sourceType !== _0x30a646) {
        _0x524f30.savedAppId = "";
        _0x524f30.componentDrafts = [];
        _0x524f30.componentCandidates = [];
        _0x524f30.componentDraftKey = "";
        _0x524f30.promptHelpTooltip = "";
        _0x524f30.sourceType = _0x30a646;
        _0x524f30._syncSourceView();
      }
      _0x524f30.definitionReference = _0x5d4dc2.getSavedReference({
        sourceType: _0x30a646,
        runningHubProfileId: runningHubProfileId,
        input: JSON.stringify({
          appId: _0x31ee20
        })
      });
      _0x5d4dc2.sync();
    },
    beginFileRead() {
      _0x5d4dc2.cancel();
      window.clearTimeout(_0x524f30.parseTimer);
      const _0x151d3a = {};
      _0x32f4f2 = _0x151d3a;
      _0x524f30.workflowInputCollapsed = false;
      _0x524f30._syncWorkflowInputCollapsed();
      _0x52a73c(true);
      return {
        isCurrent: () => _0x32f4f2 === _0x151d3a,
        finish() {
          if (_0x32f4f2 === _0x151d3a) {
            _0x32f4f2 = null;
            _0x52a73c(false);
          }
        }
      };
    },
    getSavedReference(_0x241224) {
      if (!isRunningHubSource(_0x241224.sourceType)) {
        return "";
      }
      try {
        const _0x4ae731 = JSON.parse(_0x241224.input);
        const workflowId = _0x4ae731.workflowId || _0x4ae731.appId;
        if (!/^\d{1,30}$/.test(String(workflowId || ""))) {
          return "";
        }
        return resolveRunningHubModelApiBaseUrl(_0x241224.runningHubProfileId) + "/" + (_0x241224.sourceType === "runninghub-workflow" ? "workflow" : "ai-detail") + "/" + workflowId;
      } catch {
        return "";
      }
    },
    mount() {
      element_19151a = document.createElement("div");
      element_19151a.className = "rh-ai-app-definition";
      element_19151a.innerHTML = "<label class=\"rh-ai-app-label\" for=\"rh-definition-reference\">RunningHub 链接</label>\n        <div class=\"rh-ai-app-definition-row\">\n          <input id=\"rh-definition-reference\" data-role=\"definition-reference\" type=\"text\" autocomplete=\"off\" spellcheck=\"false\" />\n          <button type=\"button\" class=\"rh-ai-app-secondary\" data-action=\"fetch-definition\"><svg viewBox=\"0 0 24 24\" aria-hidden=\"true\"><path d=\"M20 7v5h-5M4 17v-5h5M6 7a7 7 0 0 1 12 0l2 5M4 12l2 5a7 7 0 0 0 12 0\"/></svg><span>获取配置</span></button>\n        </div>";
      _0x524f30.workflowInputFieldEl.prepend(element_19151a);
      element_477cb1 = element_19151a.querySelector("input");
      element_533f95 = element_19151a.querySelector("button");
      element_477cb1.addEventListener("input", () => {
        _0x5d4dc2.cancel();
        _0x524f30.definitionReference = element_477cb1.value;
        _0x524f30._saveKindState();
      });
      element_477cb1.addEventListener("keydown", event => {
        if (event.key !== "Enter" || event.isComposing) {
          return;
        }
        event.preventDefault();
        _0x5d4dc2.load();
      });
      _0x524f30.textarea.addEventListener("input", _0x5d4dc2.cancel);
      _0x524f30.panel.addEventListener("input", _0x5e92e3 => {
        if (_0x5e92e3.target !== element_477cb1) {
          _0x5d4dc2.cancel();
        }
      });
      _0x524f30.panel.addEventListener("click", () => {
        if (_0x32f4f2) {
          _0x5d4dc2.cancel();
        }
      }, true);
      element_533f95.addEventListener("click", () => void _0x5d4dc2.load());
      _0x5d4dc2.sync();
    },
    sync() {
      if (!element_19151a) {
        return;
      }
      element_19151a.hidden = !isRunningHubSource(_0x524f30.sourceType);
      element_477cb1.placeholder = "粘贴 AI 应用或工作流链接，自动识别类型";
      element_477cb1.value = _0x524f30.definitionReference || "";
    },
    cancel() {
      _0x32f4f2 = null;
      _0x52a73c(false);
      const _0x2b94ec = _0x30b27f;
      _0x30b27f = null;
      _0x2b94ec?.abort();
      _0x46a9f3(false);
    },
    async load() {
      if (_0x30b27f || !isRunningHubSource(_0x524f30.sourceType)) {
        return;
      }
      if (!_0x524f30._guardRunningHubAiAppAccess()) {
        return;
      }
      _0x5d4dc2.cancel();
      const abortController = new AbortController();
      _0x30b27f = abortController;
      const _0x37559d = {
        sourceType: _0x524f30.sourceType,
        kind: _0x524f30.kind,
        profileId: _0x524f30.runningHubProfileId,
        reference: element_477cb1.value.trim()
      };
      const _0x6af7e7 = _0x524f30._getInputText();
      _0x46a9f3(true);
      _0x524f30._setError("");
      try {
        const definition = await fetchDefinition({
          ..._0x37559d,
          sourceType: "auto",
          signal: abortController.signal
        });
        if (_0x30b27f !== abortController || _0x524f30.sourceType !== _0x37559d.sourceType || _0x524f30.kind !== _0x37559d.kind || _0x524f30._getInputText() !== _0x6af7e7) {
          return;
        }
        window.clearTimeout(_0x524f30.parseTimer);
        _0x524f30._clearCurrentDraftIdentity();
        _0x524f30.componentDrafts = [];
        _0x524f30.componentCandidates = [];
        _0x524f30.componentDraftKey = "";
        _0x524f30.sourceType = definition.sourceType;
        _0x524f30.runningHubProfileId = definition.providerProfileId;
        _0x524f30.definitionReference = _0x37559d.reference;
        _0x524f30.textarea.value = definition.input;
        _0x524f30.appName = definition.name;
        _0x524f30._syncSourceView();
        _0x524f30._parseNow();
      } catch (error_16dcb7) {
        if (_0x30b27f !== abortController || abortController.signal.aborted) {
          return;
        }
        _0x524f30._setError(error_16dcb7?.message || "获取配置失败，请重试");
        _0x524f30._saveKindState();
      } finally {
        if (_0x30b27f === abortController) {
          _0x30b27f = null;
          _0x46a9f3(false);
        }
      }
    }
  };
  return _0x5d4dc2;
}
