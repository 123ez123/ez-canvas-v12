import { getPersonReplacementCharacterBaseImageRef } from "./personReplacementProject.js";
import { resolvePersonReplacementVoiceInput } from "./personReplacementVoiceSeparationState.js";
import { PERSON_REPLACEMENT_EXPORT_MODES, exportPersonReplacementMedia } from "./personReplacementExport.js";
import { exportPersonReplacementTimeline, isPersonReplacementTimelineMode, getPersonReplacementTimelineExportNotice } from "./personReplacementTimelineExport.js";
import { PERSON_REPLACEMENT_CANVAS_SCOPES } from "./personReplacementOutputCanvas.js";
import { PERSON_REPLACEMENT_OUTPUT_TRANSITIONS, transitionPersonReplacementOutput } from "./personReplacementOutputLineage.js";
import { localPathToUrl, normalizeLocalPath, pickResultLocalPath } from "../../utils/localMediaPath.js";
import { saveWorkspaceImageDownload } from "../workspaceImageDownload.js";
import { saveWorkspaceVideoDownload } from "../workspaceVideoDownload.js";
import { createPersonReplacementTimelineExportPrompt } from "./personReplacementTimelineExportPrompt.js";
const PERSON_REPLACEMENT_COMPOSE_TASK_PURPOSE = "person-replacement-compose";
function normalizeText(_0x5004f9) {
  return String(_0x5004f9 ?? "").trim();
}
function cloneJson(_0x2c23f9) {
  if (_0x2c23f9 && typeof _0x2c23f9 === "object") {
    return JSON.parse(JSON.stringify(_0x2c23f9));
  } else {
    return _0x2c23f9;
  }
}
function createCoalescedAsyncAction(_0x542897) {
  let _0x4ad3f7 = null;
  return (..._0x59f4f0) => {
    if (_0x4ad3f7) {
      return _0x4ad3f7;
    }
    _0x4ad3f7 = Promise.resolve().then(() => _0x542897(..._0x59f4f0)).finally(() => {
      _0x4ad3f7 = null;
    });
    return _0x4ad3f7;
  };
}
function createKeyedCoalescedAsyncAction(_0x2b2bed, _0x2b77f6) {
  const map = new Map();
  return (..._0x357128) => {
    const text = normalizeText(_0x2b77f6?.(..._0x357128)) || "default";
    const _0x19781d = map.get(text);
    if (_0x19781d) {
      return _0x19781d;
    }
    const _0xd7d98c = Promise.resolve().then(() => _0x2b2bed(..._0x357128)).finally(() => {
      if (map.get(text) === _0xd7d98c) {
        map.delete(text);
      }
    });
    map.set(text, _0xd7d98c);
    return _0xd7d98c;
  };
}
function resolveMediaRef(_0x165afa) {
  if (typeof _0x165afa === "string") {
    return normalizeText(_0x165afa);
  }
  return normalizeText(pickResultLocalPath(_0x165afa) || _0x165afa?.displayUrl || _0x165afa?.videoUrl || _0x165afa?.imageUrl || _0x165afa?.url || _0x165afa?.originalUrl || _0x165afa?.path);
}
function resolveMediaUrl(_0x2d65a9) {
  const mediaRef = resolveMediaRef(_0x2d65a9);
  if (mediaRef) {
    return localPathToUrl(mediaRef) || mediaRef;
  } else {
    return "";
  }
}
function resolveDirectOriginalTimelineRef(_0x416120 = {}, _0x495510 = []) {
  if ((Array.isArray(_0x495510) ? _0x495510 : []).some(_0x4ed9b1 => _0x4ed9b1?.isReversed === true)) {
    return "";
  }
  const _0x366bf4 = Array.isArray(_0x416120.sources) ? _0x416120.sources : [];
  const map = new Map(_0x366bf4.map(_0x3bc50f => [normalizeText(_0x3bc50f.id), _0x3bc50f]));
  const _0x1e88fb = _0x366bf4.length === 1 ? normalizeLocalPath(_0x366bf4[0]?.videoRef) : "";
  const _0x1dd8a6 = (Array.isArray(_0x495510) ? _0x495510 : []).map(_0x14d0fd => normalizeLocalPath(_0x14d0fd?.sourceVideoRef || map.get(normalizeText(_0x14d0fd?.sourceId))?.videoRef || _0x1e88fb));
  if (!_0x1dd8a6.length || _0x1dd8a6.some(_0x42b3eb => !_0x42b3eb)) {
    return "";
  }
  const _0x153dcb = [...new Set(_0x1dd8a6)];
  if (_0x153dcb.length === 1) {
    return _0x153dcb[0];
  } else {
    return "";
  }
}
function createWorkspacePresentationAdapter(_0x4a396d) {
  const _0x36a7f2 = (_0x405ce8, _0xd0b96e) => {
    const _0x2f55c9 = _0x4a396d?.();
    return _0x2f55c9?.[_0x405ce8]?.(..._0xd0b96e);
  };
  return Object.freeze({
    prewarmCompositeOriginalVideo(..._0x5f8e9e) {
      return _0x36a7f2("prewarmCompositeOriginalVideo", _0x5f8e9e);
    },
    setComposeOutputState(..._0x4a2bad) {
      return _0x36a7f2("setComposeOutputState", _0x4a2bad);
    },
    setExportOutputState(..._0x1332f5) {
      return _0x36a7f2("setExportOutputState", _0x1332f5);
    },
    setOutputCanvasSyncState(..._0x79f5f) {
      return _0x36a7f2("setOutputCanvasSyncState", _0x79f5f);
    }
  });
}
export function createPersonReplacementOutputCoordinator({
  documentObject = globalThis.document,
  windowObject = globalThis.window,
  projectSession: _0x3d1eec,
  getWorkspace = () => null,
  prepareVideoReplacementShots = async () => ({
    ok: false
  }),
  createVoicePanel: _0x47e6dc,
  enqueueMediaTask: _0x5c04c7,
  playCompletion = () => {},
  showCompletionNotification = () => {},
  saveMedia: _0x100468,
  saveMediaFiles: _0x215b3a,
  createOutputCanvas = null,
  onRequestClose = () => {},
  showToast = () => {},
  exportMedia = exportPersonReplacementMedia,
  exportTimeline = exportPersonReplacementTimeline,
  openJianying: _0x1de563,
  saveWorkspaceImage = saveWorkspaceImageDownload,
  saveWorkspaceVideo = saveWorkspaceVideoDownload
} = {}) {
  if (typeof _0x3d1eec?.getProject !== "function" || typeof _0x3d1eec?.replace !== "function" || typeof _0x3d1eec?.subscribe !== "function") {
    throw new TypeError("Replacement Studio Output Coordinator requires a project session");
  }
  const personReplacementTimelineExportPrompt = createPersonReplacementTimelineExportPrompt({
    documentObject: documentObject,
    openJianying: _0x1de563
  });
  let project = _0x3d1eec.getProject();
  const _0x2c81f1 = _0x3d1eec.subscribe(_0x46fe73 => {
    if (_0x46fe73.project.id !== project.id || _0x46fe73.project.workspace?.view !== "project") {
      personReplacementTimelineExportPrompt.close();
    }
    project = _0x46fe73.project;
  });
  const workspacePresentationAdapter = createWorkspacePresentationAdapter(getWorkspace);
  const set = new Set();
  const _0x2a1c6c = (_0x4981d2, {
    persist = true,
    sync = true,
    renderWorkspace = true
  } = {}) => _0x3d1eec.replace(_0x4981d2, {
    persist: persist,
    presentation: !sync ? "none" : renderWorkspace ? "render" : "state"
  });
  async function _0x4e77d8(_0x2f0753) {
    const _0x4e59ed = await _0x5c04c7({
      kind: "audioVoiceCompose",
      src: _0x2f0753.src,
      args: {
        sourceKind: _0x2f0753.sourceKind,
        outputKind: "audio",
        durationSec: _0x2f0753.durationSec,
        clips: _0x2f0753.clips
      }
    }, {
      wait: true,
      timeout: 600000
    });
    const mediaRef = resolveMediaRef(_0x4e59ed);
    if (!_0x4e59ed?.success || !mediaRef) {
      throw new Error(_0x4e59ed?.error || _0x4e59ed?.message || "声音时间线合成失败");
    }
    return {
      localPath: mediaRef,
      data: _0x4e59ed
    };
  }
  function _0x42ee68(element_2cc208, {
    sourceId: _0xafca6b,
    onAudioPickStateChange = null
  } = {}) {
    const _0x1bcee2 = project.sources.filter(_0x2353ea => _0x2353ea?.videoRef);
    const _0x3d4132 = _0x1bcee2.find(_0x5ce860 => _0x5ce860.id === _0xafca6b) || _0x1bcee2[0];
    if (!_0x3d4132 || typeof _0x47e6dc !== "function") {
      element_2cc208.innerHTML = "<div class=\"person-replacement-inline-empty\">请先导入可用视频</div>";
      return null;
    }
    const map = new Map();
    const _0x3ed1e4 = Object.fromEntries(_0x1bcee2.map(_0x2cf1ff => {
      const _0x3fbac8 = "person-replacement-voice-" + _0x2cf1ff.id;
      const keyframeRef = project.shots.find(_0x22fd2d => _0x22fd2d?.sourceId === _0x2cf1ff.id && _0x22fd2d?.keyframeRef)?.keyframeRef || "";
      const thumbnailRef = _0x2cf1ff.thumbnailRef || keyframeRef;
      const personReplacementVoiceInput = resolvePersonReplacementVoiceInput(project, _0x2cf1ff.id);
      const _0x2d8632 = personReplacementVoiceInput.kind === "clean-vocals";
      const _0x258db3 = _0x2d8632 ? personReplacementVoiceInput.mediaRef : _0x2cf1ff.videoRef;
      map.set(_0x3fbac8, _0x2cf1ff.id);
      return [_0x3fbac8, {
        ...(project.audio.voiceStudioState?.[_0x2cf1ff.id] || {}),
        id: _0x3fbac8,
        type: _0x2d8632 ? "source-audio" : "source-video",
        name: _0x2d8632 ? _0x2cf1ff.fileName + " · 清晰人声" : _0x2cf1ff.fileName,
        fileName: _0x2d8632 ? "清晰人声 · " + _0x2cf1ff.fileName : _0x2cf1ff.fileName,
        localPath: normalizeLocalPath(_0x258db3) || _0x258db3,
        originalLocalPath: normalizeLocalPath(_0x258db3) || _0x258db3,
        audioUrl: _0x2d8632 ? personReplacementVoiceInput.audioUrl || resolveMediaUrl(_0x258db3) : "",
        videoUrl: resolveMediaUrl(_0x2cf1ff.videoRef),
        imageUrl: resolveMediaUrl(thumbnailRef),
        thumbUrl: resolveMediaUrl(thumbnailRef),
        videoDuration: _0x2cf1ff.durationSec || 0
      }];
    }));
    let _0x49edc3 = "person-replacement-voice-" + _0x3d4132.id;
    const _0x5e19e6 = {
      getState: () => ({
        nodes: _0x3ed1e4,
        selectedNodeIds: [_0x49edc3]
      }),
      updateNodeData: (_0x5bfde2, _0x2ab2a3 = {}) => {
        const _0x36e0f1 = map.get(_0x5bfde2);
        if (!_0x36e0f1 || !_0x3ed1e4[_0x5bfde2]) {
          return;
        }
        _0x3ed1e4[_0x5bfde2] = {
          ..._0x3ed1e4[_0x5bfde2],
          ..._0x2ab2a3
        };
        _0x3d1eec.replace({
          ...project,
          audio: {
            ...project.audio,
            selectedSourceId: _0x36e0f1,
            voiceStudioState: {
              ...project.audio.voiceStudioState,
              [_0x36e0f1]: _0x3ed1e4[_0x5bfde2]
            }
          }
        }, {
          presentation: "none",
          reason: "voice-studio-state"
        });
      },
      addNode() {},
      setSelectedNodes() {}
    };
    const element = documentObject.createElement("button");
    element.type = "button";
    element.hidden = true;
    element_2cc208.appendChild(element);
    const id = project.id;
    const _0x31f3d3 = _0x47e6dc({
      store: _0x5e19e6,
      fabBtnEl: element,
      root: element_2cc208,
      windowObject: windowObject,
      embedded: true,
      showCompletionNotification: _0x4903e3 => showCompletionNotification({
        ..._0x4903e3,
        navigation: {
          source: "replacement-studio",
          projectId: id,
          step: 4
        }
      }),
      composeTimeline: _0x4e77d8,
      onAudioPickStateChange: onAudioPickStateChange,
      resolveStartAnalyzeConfirmation: ({
        sourceNodeId: _0x2859f5
      } = {}) => {
        const id2 = map.get(normalizeText(_0x2859f5)) || _0x3d4132.id;
        if (resolvePersonReplacementVoiceInput(project, id2).kind === "clean-vocals") {
          return null;
        }
        return {
          title: "未提取清晰人声",
          message: "当前音频未提取清晰人声，是否开始分析？",
          cancelLabel: "否",
          confirmLabel: "跳过，开始分析"
        };
      },
      onComposeResult: _0x301d42 => {
        const mediaRef = resolveMediaRef(_0x301d42);
        if (!mediaRef) {
          return;
        }
        _0x2a1c6c({
          ...project,
          audio: {
            ...project.audio,
            replacementAudioRef: mediaRef,
            composeStatus: "succeeded"
          }
        }, {
          renderWorkspace: false
        });
        showToast("声音时间线已合成并加入预览。", "success");
      }
    });
    _0x31f3d3?.open?.({
      sourceNodeId: _0x49edc3
    });
    return {
      selectSource(_0x364128) {
        const text = normalizeText(_0x364128);
        const _0x414f20 = "person-replacement-voice-" + text;
        if (!map.has(_0x414f20)) {
          return {
            selected: false,
            reason: "invalid-source",
            sourceId: text
          };
        }
        _0x49edc3 = _0x414f20;
        _0x31f3d3?.open?.({
          sourceNodeId: _0x49edc3,
          skipSubscriptionGate: true
        });
        return {
          selected: true,
          reason: "",
          sourceId: text
        };
      },
      canSelectVoiceAsset({
        segmentId = ""
      } = {}) {
        return _0x31f3d3?.canSelectAudioReference?.({
          segmentId: segmentId
        }) === true;
      },
      selectVoiceAsset(_0x1d52b0, {
        segmentId = ""
      } = {}) {
        const _0x11d463 = project.characters.find(_0x26024a => _0x26024a.id === normalizeText(_0x1d52b0));
        const voiceReference = _0x11d463?.voiceReference || {};
        const localPath = normalizeLocalPath(voiceReference.localPath || _0x11d463?.voiceRef);
        const mediaUrl = resolveMediaUrl(localPath || voiceReference.audioUrl || _0x11d463?.voiceRef);
        if (!_0x11d463 || !mediaUrl) {
          return {
            applied: false,
            reason: "invalid",
            appliedIds: []
          };
        }
        return _0x31f3d3?.selectAudioReference?.({
          id: "person-replacement-character-voice-" + _0x11d463.id,
          type: "source-audio",
          name: _0x11d463.name,
          fileName: voiceReference.fileName || _0x11d463.name + "音频",
          localPath: localPath,
          audioUrl: mediaUrl,
          imageUrl: resolveMediaUrl(getPersonReplacementCharacterBaseImageRef(_0x11d463))
        }, {
          segmentId: segmentId
        }) || {
          applied: false,
          reason: "unsupported",
          appliedIds: []
        };
      },
      destroy() {
        _0x31f3d3?.destroy?.();
      }
    };
  }
  async function _0x3db929() {
    let _0x513625 = [...project.shots];
    const _0x45dc79 = _0x513625.some(_0x5ce45e => normalizeLocalPath(_0x5ce45e.resultVideoRef));
    if (!_0x45dc79) {
      showToast("请先生成至少一个替换视频片段。", "warn");
      return null;
    }
    try {
      let directOriginalTimelineRef = resolveDirectOriginalTimelineRef(project, _0x513625);
      workspacePresentationAdapter?.prewarmCompositeOriginalVideo?.(directOriginalTimelineRef);
      workspacePresentationAdapter?.setComposeOutputState?.({
        pending: true
      });
      const _0x63a64d = _0x513625.filter(_0x494524 => !normalizeLocalPath(_0x494524.videoRef) && (!normalizeLocalPath(_0x494524.resultVideoRef) || !directOriginalTimelineRef)).map(_0x5e9e02 => normalizeText(_0x5e9e02.id)).filter(Boolean);
      if (_0x63a64d.length) {
        const videoReplacementShots = await prepareVideoReplacementShots({
          shotIds: _0x63a64d,
          notify: false
        });
        if (!videoReplacementShots?.ok) {
          throw new Error("部分原视频片段尚未准备完成");
        }
        const map = new Map(project.shots.map(_0x2fd848 => [normalizeText(_0x2fd848.id), _0x2fd848]));
        _0x513625 = _0x513625.map(_0x3a34d1 => map.get(normalizeText(_0x3a34d1.id)) || _0x3a34d1);
        directOriginalTimelineRef = resolveDirectOriginalTimelineRef(project, _0x513625);
        workspacePresentationAdapter?.prewarmCompositeOriginalVideo?.(directOriginalTimelineRef);
      }
      const _0x107899 = _0x513625.map(_0x26323f => normalizeText(_0x26323f.id));
      const _0x43b77 = _0x513625.map(_0x40246d => normalizeLocalPath(_0x40246d.videoRef));
      if (!directOriginalTimelineRef && _0x43b77.some(_0x38ea33 => !_0x38ea33)) {
        throw new Error("合成所需的原视频片段不完整");
      }
      const _0x535bd5 = _0x513625.map((_0x462fa1, _0x27b309) => normalizeLocalPath(_0x462fa1.resultVideoRef) || _0x43b77[_0x27b309]);
      if (_0x535bd5.some(_0x3c1c8b => !_0x3c1c8b)) {
        throw new Error("合成所需的替换视频片段不完整");
      }
      const _0x488e27 = (_0x38ec74, {
        includeAudio = true
      } = {}) => _0x38ec74.length === 1 && includeAudio ? Promise.resolve({
        success: true,
        path: _0x38ec74[0]
      }) : _0x5c04c7({
        kind: "videoCompose",
        purpose: PERSON_REPLACEMENT_COMPOSE_TASK_PURPOSE,
        srcs: _0x38ec74,
        args: {
          includeAudio: includeAudio
        }
      }, {
        wait: true,
        timeout: 600000
      });
      const [_0x5d2fe6, _0x5998dc] = await Promise.all([_0x488e27(_0x535bd5, {
        includeAudio: false
      }), directOriginalTimelineRef ? Promise.resolve({
        success: true,
        path: directOriginalTimelineRef
      }) : _0x488e27(_0x43b77)]);
      const mediaRef = resolveMediaRef(_0x5d2fe6);
      const mediaRef2 = resolveMediaRef(_0x5998dc);
      if (!mediaRef) {
        throw new Error("合成结果缺少可用视频");
      }
      if (!mediaRef2) {
        throw new Error("原视频对照合成结果不可用");
      }
      const _0x35e1e8 = _0x2a1c6c(transitionPersonReplacementOutput(project, {
        type: PERSON_REPLACEMENT_OUTPUT_TRANSITIONS.COMPOSITION_SUCCEEDED,
        originalMasterRef: mediaRef2,
        visualMasterRef: mediaRef,
        composedShotIds: _0x107899
      }));
      Promise.allSettled([Promise.resolve().then(() => playCompletion?.("person-replacement-video-compose")), Promise.resolve().then(() => showCompletionNotification?.({
        body: "人物替换视频合成完成。",
        navigation: {
          source: "replacement-studio",
          projectId: project.id,
          step: 5
        }
      }))]).then(_0x220edf => {
        _0x220edf.forEach(response_489f47 => {
          if (response_489f47.status !== "rejected") {
            return;
          }
          console.warn("[replacementStudio] completion feedback failed", response_489f47.reason);
        });
      });
      return {
        project: _0x35e1e8
      };
    } catch (error_59b7af) {
      showToast(error_59b7af?.message || "视频合成失败", "error");
      return null;
    } finally {
      workspacePresentationAdapter?.setComposeOutputState?.({
        pending: false
      });
    }
  }
  async function _0x24828c(_0x5957ab = {}) {
    try {
      const _0x282b3d = await saveWorkspaceImage({
        imageRef: _0x5957ab.imageRef,
        filenameBase: _0x5957ab.filenameBase,
        title: _0x5957ab.title,
        saveMedia: _0x100468
      });
      if (_0x282b3d?.canceled) {
        return false;
      }
      if (_0x282b3d?.success === false) {
        throw new Error(_0x282b3d?.error || _0x282b3d?.message || "图片下载失败");
      }
      showToast("图片已保存。", "success");
      return _0x282b3d;
    } catch (error_9aa150) {
      showToast(error_9aa150?.message || "图片下载失败，请稍后重试。", "error");
      return false;
    }
  }
  async function _0x5bbc17(_0x1117ba = {}) {
    try {
      const _0x596327 = await saveWorkspaceVideo({
        videoRef: _0x1117ba.videoRef,
        filenameBase: _0x1117ba.filenameBase,
        title: _0x1117ba.title,
        saveMedia: _0x100468
      });
      if (_0x596327?.canceled) {
        return false;
      }
      if (_0x596327?.success === false) {
        throw new Error(_0x596327?.error || _0x596327?.message || "视频下载失败");
      }
      showToast("视频已保存。", "success");
      return _0x596327;
    } catch (error_212bcf) {
      showToast(error_212bcf?.message || "视频下载失败，请稍后重试。", "error");
      return false;
    }
  }
  async function _0x409932(_0x2633cb = {}) {
    const project2 = _0x2633cb?.project || project;
    const text = normalizeText(_0x2633cb?.mode) || PERSON_REPLACEMENT_EXPORT_MODES.CURRENT_CLIP;
    if (!isPersonReplacementTimelineMode(text) && (typeof _0x100468 !== "function" || typeof _0x215b3a !== "function")) {
      showToast("当前环境无法导出素材。", "error");
      return false;
    }
    workspacePresentationAdapter?.setExportOutputState?.({
      pending: true
    });
    try {
      if (isPersonReplacementTimelineMode(text)) {
        let _0x592c90 = await exportTimeline({
          project: cloneJson(project2),
          mode: text
        });
        if (_0x592c90?.canceled) {
          return false;
        }
        if (!_0x592c90?.success) {
          throw new Error(_0x592c90?.error || "剪辑工程导出失败");
        }
        if (!_0x1c2bbe && project.id === project2.id && text === "jianying-draft" && _0x592c90.autoDetected) {
          _0x592c90 = await personReplacementTimelineExportPrompt.show(_0x592c90, project2.title);
        }
        if (!_0x1c2bbe) {
          const personReplacementTimelineExportNotice = getPersonReplacementTimelineExportNotice(text, _0x592c90);
          showToast(personReplacementTimelineExportNotice.message, personReplacementTimelineExportNotice.type);
        }
        return _0x592c90;
      }
      let _0x5cb77c = project2;
      if (text === PERSON_REPLACEMENT_EXPORT_MODES.FINAL_VIDEO) {
        const localPath = normalizeLocalPath(project2.output?.visualMasterRef);
        if (!localPath) {
          throw new Error("请先合成完整视频画面。");
        }
        const _0x40874c = project2.audio?.exportTrack === "original" ? "original" : "replacement";
        const localPath2 = normalizeLocalPath(_0x40874c === "original" ? project2.audio?.originalAudioRef || project2.output?.originalMasterRef : project2.audio?.replacementAudioRef);
        if (!localPath2) {
          throw new Error(_0x40874c === "original" ? "原视频音轨不可用。" : "请先在声音克隆页面合成替换音轨。");
        }
        const _0x4bebb9 = await _0x5c04c7({
          kind: "videoAudioMux",
          purpose: PERSON_REPLACEMENT_COMPOSE_TASK_PURPOSE,
          src: localPath,
          args: {
            audioSrc: localPath2
          }
        }, {
          wait: true,
          timeout: 600000
        });
        const mediaRef = resolveMediaRef(_0x4bebb9);
        if (!_0x4bebb9?.success || !mediaRef) {
          throw new Error(_0x4bebb9?.error || _0x4bebb9?.message || "完整视频封装失败。");
        }
        _0x5cb77c = _0x2a1c6c(transitionPersonReplacementOutput(project, {
          type: PERSON_REPLACEMENT_OUTPUT_TRANSITIONS.FINAL_MUX_SUCCEEDED,
          finalVideoRef: mediaRef,
          finalAudioTrack: _0x40874c
        }));
      }
      const _0x580278 = await exportMedia({
        project: _0x5cb77c,
        mode: text,
        saveMedia: _0x100468,
        saveMediaFiles: _0x215b3a
      });
      if (_0x580278?.canceled) {
        return false;
      }
      if (_0x580278?.success === false) {
        throw new Error(_0x580278?.error || _0x580278?.message || "素材导出失败");
      }
      const _0x14044d = Math.max(0, Number(_0x580278?.exportedCount) || 0);
      const _0x3dce38 = Math.max(0, Number(_0x580278?.skippedCount) || 0);
      showToast(text === PERSON_REPLACEMENT_EXPORT_MODES.FINAL_VIDEO ? "完整视频已导出。" : text === PERSON_REPLACEMENT_EXPORT_MODES.CURRENT_CLIP ? "当前片段已导出。" : _0x3dce38 ? "已导出 " + _0x14044d + " 个素材，跳过 " + _0x3dce38 + " 个缺失项。" : "已导出 " + _0x14044d + " 个素材。", "success");
      return _0x580278;
    } catch (error_503774) {
      if (!_0x1c2bbe) {
        showToast(error_503774?.message || "素材导出失败", "error");
      }
      return false;
    } finally {
      if (!_0x1c2bbe) {
        workspacePresentationAdapter?.setExportOutputState?.({
          pending: false
        });
      }
    }
  }
  async function _0x562bbd(_0x3dbe24 = {}) {
    const project2 = _0x3dbe24?.project || project;
    const _0x2ed5e0 = normalizeText(_0x3dbe24?.scope) === PERSON_REPLACEMENT_CANVAS_SCOPES.PROJECT ? PERSON_REPLACEMENT_CANVAS_SCOPES.PROJECT : PERSON_REPLACEMENT_CANVAS_SCOPES.CLIPS;
    const _0x2219db = Math.max(1, Math.min(5, Math.trunc(Number(project2.workspace?.step) || 1)));
    const _0x344edd = ["", "素材设定", "图像替换", "视频替换", "声音克隆", "替换片段"][_0x2219db];
    if (typeof createOutputCanvas !== "function") {
      showToast("当前环境无法加入画布。", "error");
      return false;
    }
    set.add(_0x2ed5e0);
    workspacePresentationAdapter?.setOutputCanvasSyncState?.({
      pending: true,
      scope: _0x2ed5e0
    });
    try {
      const outputCanvas = await createOutputCanvas({
        project: cloneJson(project2),
        scope: _0x2ed5e0
      });
      const nodes = outputCanvas?.binding?.nodes;
      if (!normalizeText(outputCanvas?.canvasId) || !nodes || typeof nodes !== "object" || Array.isArray(nodes) || !Object.keys(nodes).length) {
        throw new Error("加入画布后未返回有效的项目节点");
      }
      if (normalizeText(project.id) !== normalizeText(project2.id)) {
        return outputCanvas;
      }
      _0x2a1c6c({
        ...project,
        output: {
          ...project.output,
          canvasBinding: {
            ...outputCanvas.binding,
            canvasId: normalizeText(outputCanvas.binding.canvasId || outputCanvas.canvasId),
            nodes: {
              ...nodes
            }
          }
        }
      });
      onRequestClose();
      showToast(_0x2ed5e0 === PERSON_REPLACEMENT_CANVAS_SCOPES.PROJECT ? outputCanvas.reused ? "已更新画布中的整个人物替换项目。" : "已同步整个人物替换项目到画布。" : outputCanvas.reused ? "已更新画布中的" + _0x344edd + "内容。" : "已同步" + _0x344edd + "到画布。", "success");
      return outputCanvas;
    } catch (error_296de6) {
      showToast(error_296de6?.message || "人物替换项目加入画布失败", "error");
      return false;
    } finally {
      set.delete(_0x2ed5e0);
      workspacePresentationAdapter?.setOutputCanvasSyncState?.({
        pending: set.size > 0,
        scope: [...set][0] || ""
      });
    }
  }
  const coalescedAsyncAction = createCoalescedAsyncAction(_0x3db929);
  const coalescedAsyncAction2 = createCoalescedAsyncAction(_0x409932);
  const keyedCoalescedAsyncAction = createKeyedCoalescedAsyncAction(_0x562bbd, _0x1ba44f => _0x1ba44f?.scope);
  let _0x1c2bbe = false;
  return Object.freeze({
    mountVoiceStudio: _0x42ee68,
    composeOutput: coalescedAsyncAction,
    downloadImage: _0x24828c,
    downloadVideo: _0x5bbc17,
    exportOutput: coalescedAsyncAction2,
    addOutputToCanvas: keyedCoalescedAsyncAction,
    destroy() {
      if (_0x1c2bbe) {
        return;
      }
      _0x1c2bbe = true;
      personReplacementTimelineExportPrompt.destroy();
      _0x2c81f1?.();
    }
  });
}
