import { exportDirectorProjectPackage, importDirectorProjectPackage, downloadDirectorProjectPackage } from "./directorProjectPackage.js";
import { restoreDirectorRecycleEntry } from "./directorRecovery.js";
import { captureDirectorShotFrame } from "./shotFrameCapture.js";
import { createTrackedMediaObjectUrl, revokeTrackedMediaObjectUrl } from "../../services/mediaObjectUrlRegistry.js";
const escape = _0x3e679c => String(_0x3e679c ?? "").replaceAll("&", "&amp;").replaceAll("\"", "&quot;").replaceAll("<", "&lt;");
export class DirectorDeliveryPanel {
  constructor(_0x324712) {
    this.panel = _0x324712;
    this.busy = "";
    this.selected = new Set();
    this.disposed = false;
  }
  render() {
    const {
      project: project,
      scene: scene
    } = this.panel.context();
    const screenshots = scene.directorSettings?.screenshots || [];
    this.selected = new Set([...this.selected].filter(_0x5f07a4 => screenshots.some(_0x31c5dd => _0x31c5dd.assetId === _0x5f07a4)));
    if (this.preview && !screenshots.some(_0x6a5a18 => _0x6a5a18.assetId === this.preview.assetId)) {
      this.clearPreview();
    }
    return "<fieldset data-director-delivery aria-busy=\"" + Boolean(this.busy) + "\"><legend>截图、项目迁移与恢复</legend><div class=\"storyboard-3d-director-fields\">\n      <button data-storyboard-3d-action=\"timeline-delivery-capture\" " + (this.busy ? "disabled" : "") + ">保存播放头截图</button><button data-storyboard-3d-action=\"timeline-delivery-send\" " + (this.busy || !this.selected.size ? "disabled" : "") + ">选中截图发送到画布</button>\n      <button data-storyboard-3d-action=\"timeline-delivery-clear-screenshots\" " + (this.busy || !screenshots.length ? "disabled" : "") + ">清空截图历史</button>\n      <button data-storyboard-3d-action=\"timeline-delivery-package\" " + (this.busy ? "disabled" : "") + ">导出项目与素材</button><label>导入项目包<input type=\"file\" accept=\".aic3d\" data-director-package-file " + (this.busy ? "disabled" : "") + "></label>\n    </div>" + (this.busy ? "<p role=\"status\">" + escape(this.busy) + "</p><progress aria-label=\"正在处理\"></progress>" : "") + "\n    <div class=\"storyboard-3d-director-fields\">" + (screenshots.map(_0x29bfd4 => "<label><input type=\"checkbox\" data-director-screenshot=\"" + escape(_0x29bfd4.assetId) + "\" " + (this.selected.has(_0x29bfd4.assetId) ? "checked" : "") + ">" + escape(_0x29bfd4.name) + " · " + _0x29bfd4.time.toFixed(2) + "s</label><button data-storyboard-3d-action=\"timeline-delivery-preview\" data-asset-id=\"" + escape(_0x29bfd4.assetId) + "\" " + (this.busy ? "disabled" : "") + ">查看截图</button>").join("") || "尚未保存截图") + "</div>\n    " + (this.preview ? "<figure class=\"storyboard-3d-director-screenshot\"><img src=\"" + escape(this.preview.url) + "\" alt=\"" + escape(this.preview.name) + "\"><button data-storyboard-3d-action=\"timeline-delivery-close-preview\">收起截图</button></figure>" : "") + "\n    <details><summary>回收站 · " + (project.recycleBin || []).length + " 项（保留最近 20 次）</summary>" + (project.recycleBin || []).slice().reverse().map(_0xed0986 => "<div class=\"storyboard-3d-director-fields\"><span>" + escape(_0xed0986.label) + " · " + new Date(_0xed0986.deletedAt).toLocaleString() + "</span><button data-storyboard-3d-action=\"timeline-delivery-restore\" data-entry-id=\"" + escape(_0xed0986.id) + "\">恢复</button><button data-storyboard-3d-action=\"timeline-delivery-forget\" data-entry-id=\"" + escape(_0xed0986.id) + "\">永久移除记录</button></div>").join("") + "</details></fieldset>";
  }
  change(_0x4a52da) {
    const target = _0x4a52da.target;
    if (target.matches?.("[data-director-package-file]")) {
      const _0x1eb6bd = target.files?.[0];
      target.value = "";
      if (_0x1eb6bd) {
        this.run("正在导入项目与素材…", async () => {
          const _0x36c0c3 = await importDirectorProjectPackage(_0x1eb6bd, this.panel.timeline.getBinaryAssetRepository());
          if (!this.disposed) {
            this.panel.timeline.importProject(_0x36c0c3);
          }
        });
      }
      return true;
    }
    if (target.matches?.("[data-director-screenshot]")) {
      if (target.checked) {
        this.selected.add(target.dataset.directorScreenshot);
      } else {
        this.selected.delete(target.dataset.directorScreenshot);
      }
      this.panel.timeline.requestRender?.();
      return true;
    }
    return false;
  }
  async run(_0xabca6, _0x188449) {
    if (this.busy || this.disposed) {
      return;
    }
    this.busy = _0xabca6;
    this.panel.timeline.requestRender?.();
    try {
      await _0x188449();
    } catch (error_5933b9) {
      if (!this.disposed) {
        this.panel.timeline.setMessage?.(error_5933b9.message);
      }
    } finally {
      this.busy = "";
      if (!this.disposed) {
        this.panel.timeline.requestRender?.();
      }
    }
  }
  click(_0x5a7594, _0x13847b) {
    if (!_0x5a7594.startsWith("timeline-delivery-")) {
      return false;
    }
    const timeline = this.panel.timeline;
    const {
      project: project,
      scene: scene,
      shot: shot
    } = this.panel.context();
    if (_0x5a7594 === "timeline-delivery-close-preview") {
      this.clearPreview();
      timeline.requestRender?.();
    }
    if (_0x5a7594 === "timeline-delivery-clear-screenshots") {
      timeline.commitMutation({
        type: "director-screenshots",
        label: "清空截图历史",
        mutate: _0x5a8e0a => {
          _0x5a8e0a.scenes.find(_0x16b818 => _0x16b818.id === scene.id).directorSettings.screenshots = [];
          return _0x5a8e0a;
        }
      });
    }
    if (_0x5a7594 === "timeline-delivery-preview") {
      this.run("正在读取截图…", async () => {
        const _0x5928b4 = scene.directorSettings.screenshots.find(_0x4a8646 => _0x4a8646.assetId === _0x13847b.dataset.assetId);
        if (!_0x5928b4) {
          return;
        }
        const _0x2f89de = await timeline.getBinaryAssetRepository().get(_0x5928b4.assetId);
        if (!_0x2f89de) {
          throw new Error("截图素材已缺失，请重新截图。");
        }
        if (this.disposed || timeline._context().project.id !== project.id || timeline._context().scene.id !== scene.id) {
          return;
        }
        this.clearPreview();
        this.preview = {
          ..._0x5928b4,
          url: createTrackedMediaObjectUrl(_0x2f89de.primaryFile.blob, {
            kind: "image",
            ownerId: "director-screenshot:" + project.id + ":" + _0x5928b4.assetId
          })
        };
      });
    }
    if (_0x5a7594 === "timeline-delivery-restore" || _0x5a7594 === "timeline-delivery-forget") {
      timeline.commitMutation({
        type: "director-recovery",
        label: "编辑回收站",
        mutate: _0x2e8228 => _0x5a7594.endsWith("restore") ? restoreDirectorRecycleEntry(_0x2e8228, _0x13847b.dataset.entryId) : {
          ..._0x2e8228,
          recycleBin: _0x2e8228.recycleBin.filter(_0x5002f9 => _0x5002f9.id !== _0x13847b.dataset.entryId)
        }
      });
    }
    if (_0x5a7594 === "timeline-delivery-package") {
      this.run("正在打包项目与素材…", async () => {
        const _0xad3c82 = await exportDirectorProjectPackage(project, timeline.getBinaryAssetRepository());
        if (!this.disposed) {
          downloadDirectorProjectPackage(_0xad3c82, project.name, timeline.window);
        }
      });
    }
    if (_0x5a7594 === "timeline-delivery-capture") {
      const _0x58bfc0 = timeline._timeForShot(shot);
      this.run("正在保存播放头截图…", async () => {
        const response_13bab3 = await captureDirectorShotFrame({
          project: project,
          sceneId: scene.id,
          shotId: shot.id,
          time: _0x58bfc0,
          importedModelResolver: timeline.getImportedModel,
          windowObject: timeline.window
        });
        if (this.disposed) {
          return;
        }
        const _0x1a9151 = "screenshot-" + globalThis.crypto.randomUUID();
        await timeline.getBinaryAssetRepository().put({
          assetId: _0x1a9151,
          kind: "background",
          descriptor: {
            projectId: project.id,
            sceneId: scene.id,
            shotId: shot.id,
            time: _0x58bfc0
          },
          primaryFile: {
            name: shot.name + ".png",
            blob: response_13bab3.blob
          },
          relatedFiles: []
        });
        if (this.disposed || timeline._context().project.id !== project.id) {
          return;
        }
        timeline.commitMutation({
          type: "director-screenshot",
          label: "保存镜头截图",
          mutate: _0x4cacba => {
            const _0x200f6b = _0x4cacba.scenes.find(_0x4e2af5 => _0x4e2af5.id === scene.id);
            if (!_0x200f6b) {
              return _0x4cacba;
            }
            (_0x200f6b.directorSettings.screenshots ||= []).push({
              assetId: _0x1a9151,
              name: shot.name,
              shotId: shot.id,
              time: _0x58bfc0,
              width: response_13bab3.width,
              height: response_13bab3.height
            });
            return _0x4cacba;
          }
        });
        this.selected.add(_0x1a9151);
      });
    }
    if (_0x5a7594 === "timeline-delivery-send") {
      this.run("正在读取截图并发送到画布…", async () => {
        const _0x34eeea = (scene.directorSettings?.screenshots || []).filter(_0x21b13b => this.selected.has(_0x21b13b.assetId));
        const many = await timeline.getBinaryAssetRepository().getMany(_0x34eeea.map(_0x3ab379 => _0x3ab379.assetId));
        if (many.some(_0x2e9c31 => !_0x2e9c31)) {
          throw new Error("部分截图素材已缺失，请重新截图。");
        }
        if (!this.disposed) {
          timeline.sendResults({
            project: project,
            options: {
              mode: "sequence-png",
              returnToCanvas: true,
              destination: "canvas"
            },
            results: many.map((_0x18308d, _0x18fbb6) => ({
              blob: _0x18308d.primaryFile.blob,
              width: _0x34eeea[_0x18fbb6].width,
              height: _0x34eeea[_0x18fbb6].height
            }))
          });
        }
      });
    }
    return true;
  }
  clearPreview() {
    if (this.preview) {
      revokeTrackedMediaObjectUrl(this.preview.url);
    }
    this.preview = null;
  }
  destroy() {
    this.disposed = true;
    this.clearPreview();
  }
}
