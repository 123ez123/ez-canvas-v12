import { createDirectorCameraPairing, readDirectorCameraPose, closeDirectorCameraPairing } from "../../../api/directorCameraApi.js";
import { applyRelativeCameraPose } from "../../core/math.js";
import { normalizeStoryboard3DShotAnimation, sampleStoryboard3DShotAnimation, upsertStoryboard3DCameraKeyframe } from "./shotAnimation.js";
import { syncStoryboard3DCameraObjectFromShot } from "./projectModel.js";
const escape = _0x3b2833 => String(_0x3b2833).replaceAll("&", "&amp;").replaceAll("\"", "&quot;").replaceAll("<", "&lt;");
export class DirectorMobileCamera {
  constructor(_0x3b6ba0, _0x4f3888 = {
    create: createDirectorCameraPairing,
    read: readDirectorCameraPose,
    close: closeDirectorCameraPairing
  }) {
    this.panel = _0x3b6ba0;
    this.timeline = _0x3b6ba0.timeline;
    this.api = _0x4f3888;
    this.epoch = 0;
    this.sequence = -1;
  }
  render() {
    return "<fieldset><legend>手机虚拟摄像机</legend><div class=\"storyboard-3d-director-fields\"><button data-storyboard-3d-action=\"timeline-mobile-connect\" " + (this.pending || this.pairing ? "disabled" : "") + ">开启局域网配对</button>" + (this.pending ? "<progress aria-label=\"正在连接手机摄像机\"></progress>" : "") + (this.pairing ? "<button data-storyboard-3d-action=\"timeline-mobile-disconnect\">断开</button><button data-storyboard-3d-action=\"timeline-mobile-save\" " + (this.camera ? "" : "disabled") + ">保存当前机位</button><button data-storyboard-3d-action=\"timeline-mobile-record\" " + (this.camera ? "" : "disabled") + ">" + (this.recording ? "结束并保存运镜" : "录制运镜") + "</button>" : "") + "</div>" + (this.pairing ? "<p>手机与电脑连接同一局域网，在手机浏览器打开下方地址。配对 15 分钟后失效。</p>" + this.pairing.urls.map(_0x44d22b => "<input aria-label=\"手机连接地址\" readonly value=\"" + escape(_0x44d22b) + "\">").join("") + (this.pairing.secure ? "" : "<p>当前为触控模式；陀螺仪需要可信 HTTPS 连接。</p>") : "") + "<output data-mobile-status role=\"status\">" + escape(this.message || "") + "</output></fieldset>";
  }
  identity() {
    const {
      project: project,
      scene: scene,
      shot: shot
    } = this.panel.context();
    return project?.id + ":" + scene?.id + ":" + shot?.id;
  }
  click(_0x53a10f) {
    if (!_0x53a10f.startsWith("timeline-mobile-")) {
      return false;
    }
    if (_0x53a10f === "timeline-mobile-connect") {
      this.connect();
    }
    if (_0x53a10f === "timeline-mobile-disconnect") {
      this.disconnect();
    }
    if (_0x53a10f === "timeline-mobile-save" && this.camera) {
      this.panel.mutate("保存手机机位", _0x34e62c => upsertStoryboard3DCameraKeyframe(_0x34e62c, {
        time: this.timeline._timeForShot(this.panel.context().shot),
        camera: this.camera
      }));
    }
    if (_0x53a10f === "timeline-mobile-record" && this.camera) {
      if (this.recording) {
        this.finishRecording();
      } else {
        const {
          project: project,
          scene: scene,
          shot: shot
        } = this.panel.context();
        this.recording = {
          projectId: project.id,
          sceneId: scene.id,
          shotId: shot.id,
          start: this.timeline._timeForShot(shot),
          clock: performance.now(),
          frames: [{
            time: this.timeline._timeForShot(shot),
            camera: structuredClone(this.camera)
          }]
        };
        this.message = "正在录制，结束后一次保存为摄像机关键帧。";
      }
      this.timeline.requestRender?.();
    }
    return true;
  }
  async connect() {
    if (this.pending || this.pairing) {
      return;
    }
    const _0x2f401c = ++this.epoch;
    this.pending = true;
    this.message = "正在开启配对…";
    this.timeline.requestRender?.();
    try {
      const _0x3fcca6 = await this.api.create();
      if (_0x2f401c !== this.epoch) {
        await this.api.close(_0x3fcca6.readToken);
        return;
      }
      this.timeline.stopPlayback({
        render: false
      });
      this.timeline.cameraPath.stop();
      this.timeline.multiView.destroy();
      this.pairing = _0x3fcca6;
      this.origin = this.identity();
      this.base = structuredClone(this.timeline.readCurrentCamera?.() || this.panel.context().shot.camera);
      this.message = "等待手机连接…";
      this.sequence = -1;
      this.poll(_0x2f401c);
    } catch (error_5ae7de) {
      if (_0x2f401c === this.epoch) {
        this.message = error_5ae7de.message;
      }
    } finally {
      if (_0x2f401c === this.epoch) {
        this.pending = false;
        this.timeline.requestRender?.();
      }
    }
  }
  async poll(_0x4ece48) {
    if (_0x4ece48 !== this.epoch || !this.pairing) {
      return;
    }
    if (this.identity() !== this.origin) {
      this.disconnect();
      return;
    }
    try {
      const _0x5cc17c = await this.api.read(this.pairing.readToken);
      if (_0x4ece48 !== this.epoch) {
        return;
      }
      if (_0x5cc17c.pose && _0x5cc17c.sequence > this.sequence) {
        const _0x56f094 = !this.camera;
        this.sequence = _0x5cc17c.sequence;
        this.camera = applyRelativeCameraPose(this.base, _0x5cc17c.pose);
        const recording = this.recording;
        if (recording) {
          const _0x4f468b = Math.min(3600, recording.start + (performance.now() - recording.clock) / 1000);
          recording.frames.push({
            time: _0x4f468b,
            camera: structuredClone(this.camera)
          });
          if (recording.frames.length >= 3600 || _0x4f468b >= 3600) {
            this.finishRecording();
          }
        }
        this.message = this.recording ? "录制中 · " + this.recording.frames.length + " 帧" : "手机已连接，正在预览机位。";
        this.preview();
        if (_0x56f094) {
          this.timeline.requestRender?.();
        }
      } else if (_0x5cc17c.pose && Date.now() / 1000 - _0x5cc17c.receivedAt > 10) {
        this.message = "等待手机操作；如已离线，请重新连接。";
      }
      const _0x5d103a = this.timeline.getRoot?.()?.querySelector("[data-mobile-status]");
      if (_0x5d103a) {
        _0x5d103a.textContent = this.message;
      }
    } catch (error_3195bd) {
      if (_0x4ece48 === this.epoch) {
        this.message = error_3195bd.message;
        this.disconnect();
      }
      return;
    }
    if (_0x4ece48 === this.epoch) {
      this.timer = this.timeline.window.setTimeout(() => void this.poll(_0x4ece48), 100);
    }
  }
  preview() {
    if (!this.camera || !this.pairing) {
      return;
    }
    const {
      scene: scene,
      shot: shot
    } = this.panel.context();
    const _0x163f31 = sampleStoryboard3DShotAnimation(shot.animation, this.timeline._timeForShot(shot), {
      camera: shot.camera,
      objectTransforms: Object.fromEntries(scene.objects.map(_0x5b20ec => [_0x5b20ec.id, _0x5b20ec.transform])),
      objects: scene.objects
    });
    this.timeline.previewSample?.({
      ..._0x163f31,
      camera: this.camera
    });
  }
  finishRecording() {
    const recording = this.recording;
    this.recording = null;
    if (!recording?.frames.length) {
      return;
    }
    const _0x2a5948 = Math.min(3600, recording.start + (performance.now() - recording.clock) / 1000);
    if (_0x2a5948 - recording.frames.at(-1).time > 0.04) {
      recording.frames.push({
        time: _0x2a5948,
        camera: structuredClone(this.camera || recording.frames.at(-1).camera)
      });
    }
    this.timeline.commitMutation?.({
      type: "director-mobile-record",
      label: "录制手机摄像机运镜",
      mutate: _0x36187f => {
        if (_0x36187f.id !== recording.projectId) {
          return _0x36187f;
        }
        const _0x14faad = _0x36187f.scenes.find(_0x1faa99 => _0x1faa99.id === recording.sceneId);
        const _0x204b1b = _0x14faad?.shots.find(_0x144899 => _0x144899.id === recording.shotId);
        if (!_0x204b1b) {
          return _0x36187f;
        }
        const time = recording.frames.at(-1).time;
        let storyboard3DShotAnimation = normalizeStoryboard3DShotAnimation(_0x204b1b.animation, {
          camera: _0x204b1b.camera
        });
        storyboard3DShotAnimation.cameraKeyframes = storyboard3DShotAnimation.cameraKeyframes.filter(_0x121d6e => _0x121d6e.time < recording.start || _0x121d6e.time > time);
        storyboard3DShotAnimation.duration = Math.max(storyboard3DShotAnimation.duration, time);
        for (const _0xb2906b of recording.frames) {
          storyboard3DShotAnimation = upsertStoryboard3DCameraKeyframe(storyboard3DShotAnimation, {
            ..._0xb2906b,
            easing: "linear"
          });
        }
        storyboard3DShotAnimation.cameraConstraintClips.push({
          id: "mobile-" + globalThis.crypto.randomUUID(),
          start: recording.start,
          end: Math.max(recording.start + 0.001, time),
          followObjectId: "",
          lookAtObjectId: ""
        });
        _0x204b1b.animation = normalizeStoryboard3DShotAnimation(storyboard3DShotAnimation);
        _0x204b1b.camera = structuredClone(_0x204b1b.animation.cameraKeyframes[0].camera);
        syncStoryboard3DCameraObjectFromShot(_0x14faad, _0x204b1b);
        return _0x36187f;
      }
    });
    this.message = "已保存 " + recording.frames.length + " 个运镜采样。";
  }
  sync() {
    if (this.pairing && this.identity() !== this.origin) {
      this.disconnect();
    } else {
      this.preview();
    }
  }
  disconnect({
    render = true
  } = {}) {
    ++this.epoch;
    if (!this.pairing && !this.pending && !this.recording) {
      return;
    }
    (this.timeline.window || globalThis).clearTimeout(this.timer);
    this.finishRecording();
    const pairing = this.pairing;
    this.pairing = null;
    this.pending = false;
    this.camera = null;
    if (pairing) {
      this.api.close(pairing.readToken).catch(() => {});
    }
    this.timeline.clearPreview?.();
    if (render) {
      this.timeline.requestRender?.();
    }
  }
  destroy() {
    this.disconnect({
      render: false
    });
  }
}
