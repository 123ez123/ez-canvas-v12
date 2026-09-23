import { getDirectorPanoramaModels } from "./directorGenerationService.js";
import { restoreDirectorLayerVersion } from "./directorGeneratedLayers.js";
const escape = _0x4b8ec3 => String(_0x4b8ec3 ?? "").replaceAll("&", "&amp;").replaceAll("\"", "&quot;").replaceAll("<", "&lt;");
export class DirectorGenerationPanel {
  constructor(_0x218dad) {
    this.panel = _0x218dad;
    this.prompt = "";
    this.kind = "layer";
    this.layerId = "";
    this.model = "";
    this.files = [];
  }
  render() {
    const {
      project: project,
      scene: scene
    } = this.panel.context();
    const directorPanoramaModels = getDirectorPanoramaModels();
    if (!directorPanoramaModels.some(_0x456ad1 => _0x456ad1.modelId === this.model)) {
      this.model = directorPanoramaModels[0]?.modelId || "";
    }
    const _0x16d7fd = (project.generationJobs || []).filter(_0x24f951 => _0x24f951.sceneId === scene.id).slice(-8).reverse();
    const _0x24e215 = _0x16d7fd.some(response_f2d62c => response_f2d62c.status === "running");
    return "<fieldset data-director-generation><legend>AI 生成层与全景</legend><div class=\"storyboard-3d-director-fields\">\n      <label>任务<select data-director-generation=\"kind\"><option value=\"layer\" " + (this.kind === "layer" ? "selected" : "") + ">可编辑场景层</option><option value=\"panorama\" " + (this.kind === "panorama" ? "selected" : "") + ">球面全景图片</option></select></label>\n      " + (this.kind === "panorama" ? "<label>图像模型<select data-director-generation=\"model\">" + directorPanoramaModels.map(_0x331c3c => "<option value=\"" + escape(_0x331c3c.modelId) + "\" " + (this.model === _0x331c3c.modelId ? "selected" : "") + ">" + escape(_0x331c3c.providerLabel) + " · " + escape(_0x331c3c.label) + "</option>").join("") + "</select></label>" : "<label>结果位置<select data-director-generation=\"layerId\"><option value=\"\">插入新生成层</option>" + (scene.generatedLayers || []).map(_0x8a4317 => "<option value=\"" + escape(_0x8a4317.id) + "\" " + (_0x8a4317.id === this.layerId ? "selected" : "") + ">替换 " + escape(_0x8a4317.name) + "</option>").join("") + "</select></label>") + "\n      <label>参考图片（最多 6 张）<input type=\"file\" accept=\"image/*\" multiple data-director-generation-files></label><span>" + this.files.map(_0x39f582 => escape(_0x39f582.name)).join("、") + "</span>\n      <label>场景描述<textarea rows=\"3\" maxlength=\"5000\" data-director-generation=\"prompt\">" + escape(this.prompt) + "</textarea></label>\n      <button data-storyboard-3d-action=\"timeline-generation-start\" " + (_0x24e215 ? "disabled" : "") + ">" + (_0x24e215 ? "后台生成中…" : "开始生成") + "</button>\n    </div>" + (_0x24e215 ? "<progress aria-label=\"正在生成\"></progress>" : "") + "\n    " + _0x16d7fd.map(_0x360113 => "<p role=\"status\">" + escape(_0x360113.message) + " · " + escape(_0x360113.model) + "</p>").join("") + "\n    " + (scene.generatedLayers || []).map(_0x44f59a => "<details><summary>" + escape(_0x44f59a.name) + " · " + _0x44f59a.objectIds.length + " 个对象 · " + _0x44f59a.versions.length + " 个历史版本</summary>" + _0x44f59a.versions.map(_0x46d517 => "<button data-storyboard-3d-action=\"timeline-generation-restore\" data-layer-id=\"" + escape(_0x44f59a.id) + "\" data-version-id=\"" + escape(_0x46d517.id) + "\">恢复 " + escape(_0x46d517.name) + "</button>").join("") + "</details>").join("") + "</fieldset>";
  }
  change(_0x29f410) {
    const target = _0x29f410.target;
    if (target.matches?.("[data-director-generation-files]")) {
      const _0x1db39c = Array.from(target.files || []);
      target.value = "";
      if (_0x1db39c.length > 6 || _0x1db39c.some(_0x423e66 => !_0x423e66.type.startsWith("image/") || _0x423e66.size > 33554432)) {
        this.panel.timeline.setMessage?.("最多选择 6 张图片，每张不超过 32 MB。");
      } else {
        this.files = _0x1db39c;
        this.panel.timeline.requestRender?.();
      }
      return true;
    }
    if (!target.matches?.("[data-director-generation]")) {
      return false;
    }
    this[target.dataset.directorGeneration] = target.value;
    if (target.dataset.directorGeneration === "kind") {
      this.panel.timeline.requestRender?.();
    }
    return true;
  }
  click(_0xf5d6bf, _0x5ee87e) {
    if (!_0xf5d6bf.startsWith("timeline-generation-")) {
      return false;
    }
    const {
      project: project,
      scene: scene
    } = this.panel.context();
    const timeline = this.panel.timeline;
    if (_0xf5d6bf === "timeline-generation-start") {
      if (!this.prompt.trim()) {
        timeline.setMessage?.("请输入场景描述。");
        return true;
      }
      const _0x12b337 = timeline.getGenerationContext?.() || {};
      timeline.requestGeneration?.({
        projectId: project.id,
        sceneId: scene.id,
        prompt: this.prompt,
        kind: this.kind,
        layerId: this.layerId,
        model: this.kind === "panorama" ? this.model : _0x12b337.model,
        provider: _0x12b337.provider,
        assets: _0x12b337.assets,
        files: this.files
      });
    }
    if (_0xf5d6bf === "timeline-generation-restore") {
      this.panel.scenePanel.mutate("恢复生成层历史", _0x10ccc4 => restoreDirectorLayerVersion(_0x10ccc4, _0x5ee87e.dataset.layerId, _0x5ee87e.dataset.versionId));
    }
    return true;
  }
}
