import { cancelRunningHubAudioTask, resumeAudioSeparationTask, runAudioSeparation } from "../../../api/aiAudioApi.js";
import { resolveRunningHubWorkflowAccess } from "../../../api/configApi.js";
import { localPathToUrl, normalizeLocalPath, pickResultLocalPath } from "../../utils/localMediaPath.js";
import { saveRemoteAudioLocallyDetailed } from "../../services/projectService.js";
import { createPersonReplacementVoiceSeparationRevision, isPersonReplacementVoiceSeparationActive, normalizePersonReplacementVoiceSeparationState, resolvePersonReplacementVoiceSeparationState, updatePersonReplacementVoiceSeparationState } from "./personReplacementVoiceSeparationState.js";
function normalizeText(_0x5d63aa) {
  return String(_0x5d63aa ?? "").trim();
}
function cloneJson(_0x48d898) {
  if (_0x48d898 && typeof _0x48d898 === "object") {
    return JSON.parse(JSON.stringify(_0x48d898));
  } else {
    return _0x48d898;
  }
}
function createRequestId() {
  const _0x51117a = globalThis.crypto?.randomUUID?.();
  return "replacement-voice-separation-" + (_0x51117a || Date.now() + "-" + Math.round(Math.random() * 100000));
}
function resolveSeparationResultUrls(_0x547937 = {}) {
  const _0x1dbf53 = Array.isArray(_0x547937?.audios) ? _0x547937.audios : [];
  const text = normalizeText(_0x547937.vocalsAudioUrl || _0x1dbf53.find(_0x263b61 => normalizeText(_0x263b61?.role).toLowerCase() === "vocals")?.audioUrl || _0x1dbf53[0]?.audioUrl);
  const text2 = normalizeText(_0x547937.backgroundAudioUrl || _0x1dbf53.find(_0x5f43ce => normalizeText(_0x5f43ce?.role).toLowerCase() === "background")?.audioUrl || _0x1dbf53[1]?.audioUrl);
  if (!text || !text2) {
    throw new Error("人声分离完成，但返回结果缺少人声或背景声音频");
  }
  return {
    vocalsAudioUrl: text,
    backgroundAudioUrl: text2
  };
}
async function persistSeparatedAudio(_0x3f3cee, _0x2f02a8, _0x1070d3 = {}) {
  const _0x2c101f = await _0x2f02a8(_0x3f3cee, _0x1070d3);
  const localPath = normalizeLocalPath(pickResultLocalPath(_0x2c101f));
  const text = normalizeText(_0x2c101f?.localUrl || _0x2c101f?.audioUrl || localPathToUrl(localPath));
  if (!localPath || !text) {
    throw new Error("清晰人声已生成，但保存到本地失败");
  }
  return {
    localPath: localPath,
    localUrl: text
  };
}
async function cancelRemoteSeparationTask({
  taskId: _0x485365,
  providerProfileId = ""
} = {}) {
  const runningHubWorkflowAccess = await resolveRunningHubWorkflowAccess(providerProfileId);
  if (!runningHubWorkflowAccess?.apiKey) {
    throw new Error("未配置 RunningHub API Key，无法取消远端任务");
  }
  return cancelRunningHubAudioTask({
    apiKey: runningHubWorkflowAccess.apiKey,
    taskId: _0x485365,
    providerProfileId: providerProfileId || runningHubWorkflowAccess.providerProfileId
  });
}
export function createPersonReplacementVoiceSeparationRuntime({
  getProject: _0x24b976,
  setProject: _0x3659fd,
  runSeparation = runAudioSeparation,
  resumeSeparation = resumeAudioSeparationTask,
  cancelSeparation = cancelRemoteSeparationTask,
  saveAudio = saveRemoteAudioLocallyDetailed,
  persistNow = async () => {},
  onStateChange = () => {},
  showToast = () => {},
  now = () => new Date().toISOString(),
  createId = createRequestId
} = {}) {
  if (typeof _0x24b976 !== "function" || typeof _0x3659fd !== "function") {
    throw new TypeError("Voice separation runtime requires project access");
  }
  let _0x1a2f49 = false;
  const map = new Map();
  const _0x3f9382 = (_0x16d943, _0x30719b) => normalizeText(_0x16d943) + ":" + normalizeText(_0x30719b);
  const _0x23aa5e = (_0x111887, _0x564651) => (Array.isArray(_0x111887?.sources) ? _0x111887.sources : []).find(_0x1f92d4 => normalizeText(_0x1f92d4?.id) === normalizeText(_0x564651));
  const _0x286116 = ({
    projectId: _0x39465f,
    sourceId: _0x1a86c5,
    requestId: _0x1457b7,
    inputRevision: _0x1c2236
  }) => {
    const _0x53f09a = _0x24b976();
    const _0x30c85e = _0x23aa5e(_0x53f09a, _0x1a86c5);
    const personReplacementVoiceSeparationState = resolvePersonReplacementVoiceSeparationState(_0x53f09a, _0x1a86c5);
    return !_0x1a2f49 && normalizeText(_0x53f09a?.id) === normalizeText(_0x39465f) && normalizeText(personReplacementVoiceSeparationState.requestId) === normalizeText(_0x1457b7) && createPersonReplacementVoiceSeparationRevision({
      project: _0x53f09a,
      source: _0x30c85e
    }) === _0x1c2236;
  };
  const _0x557c48 = (_0x8f125c, _0x5cc0d1 = {}, {
    persistIdentity = false
  } = {}) => {
    if (!_0x286116(_0x8f125c)) {
      return null;
    }
    const _0x1f0fd8 = _0x24b976();
    const personReplacementVoiceSeparationState = resolvePersonReplacementVoiceSeparationState(_0x1f0fd8, _0x8f125c.sourceId);
    const personReplacementVoiceSeparationState2 = normalizePersonReplacementVoiceSeparationState({
      ...personReplacementVoiceSeparationState,
      ..._0x5cc0d1,
      sourceId: _0x8f125c.sourceId,
      requestId: _0x8f125c.requestId,
      inputRevision: _0x8f125c.inputRevision
    });
    const _0x9a15cd = _0x3659fd({
      ..._0x1f0fd8,
      audio: updatePersonReplacementVoiceSeparationState(_0x1f0fd8.audio, personReplacementVoiceSeparationState2)
    }, {
      renderWorkspace: false
    });
    onStateChange({
      sourceId: _0x8f125c.sourceId,
      state: cloneJson(personReplacementVoiceSeparationState2),
      project: cloneJson(_0x9a15cd || _0x24b976())
    });
    if (persistIdentity && personReplacementVoiceSeparationState2.taskId !== personReplacementVoiceSeparationState.taskId) {
      Promise.resolve(persistNow()).catch(() => {});
    }
    return personReplacementVoiceSeparationState2;
  };
  const _0x1b8998 = ({
    project: _0x1d445d,
    source: _0x1f5dbb,
    requestId: _0x579cf5,
    inputRevision: _0x1979a1
  }) => {
    const personReplacementVoiceSeparationState = resolvePersonReplacementVoiceSeparationState(_0x1d445d, _0x1f5dbb.id);
    const personReplacementVoiceSeparationState2 = normalizePersonReplacementVoiceSeparationState({
      ...personReplacementVoiceSeparationState,
      sourceId: _0x1f5dbb.id,
      status: "submitting",
      requestId: _0x579cf5,
      inputRevision: _0x1979a1,
      taskId: "",
      providerProfileId: "",
      startedAt: now(),
      completedAt: "",
      error: ""
    });
    const _0x25c523 = _0x3659fd({
      ..._0x1d445d,
      audio: updatePersonReplacementVoiceSeparationState(_0x1d445d.audio, personReplacementVoiceSeparationState2)
    }, {
      renderWorkspace: false
    });
    onStateChange({
      sourceId: _0x1f5dbb.id,
      state: cloneJson(personReplacementVoiceSeparationState2),
      project: cloneJson(_0x25c523 || _0x24b976())
    });
    return personReplacementVoiceSeparationState2;
  };
  const _0x4a12ad = async ({
    projectId: _0x863924,
    sourceId: _0x4a1540,
    sourceVideoRef: _0x9e4e0c,
    requestId: _0x29f893,
    inputRevision: _0x3c3675,
    taskId = "",
    providerProfileId = "",
    resume = false,
    runtime: _0x4f827f
  }) => {
    const _0x3174d = {
      projectId: _0x863924,
      sourceId: _0x4a1540,
      requestId: _0x29f893,
      inputRevision: _0x3c3675
    };
    try {
      const _0x3bde8f = resume ? await resumeSeparation(taskId, {
        providerProfileId: providerProfileId
      }, {
        signal: _0x4f827f.abortController.signal,
        pollImmediately: true
      }) : await runSeparation({
        audioUrl: localPathToUrl(_0x9e4e0c) || _0x9e4e0c
      }, {
        signal: _0x4f827f.abortController.signal,
        onTaskMeta: (_0x480d8f = {}) => {
          _0x4f827f.taskId = normalizeText(_0x480d8f.taskId);
          _0x4f827f.providerProfileId = normalizeText(_0x480d8f.providerProfileId);
          _0x557c48(_0x3174d, {
            status: "running",
            taskId: _0x4f827f.taskId,
            providerProfileId: _0x4f827f.providerProfileId
          }, {
            persistIdentity: true
          });
        },
        onTaskId: _0x1fdcfc => {
          _0x4f827f.taskId = normalizeText(_0x1fdcfc);
          _0x557c48(_0x3174d, {
            status: "running",
            taskId: _0x4f827f.taskId
          }, {
            persistIdentity: true
          });
        }
      });
      const separationResultUrls = resolveSeparationResultUrls(_0x3bde8f);
      if (!_0x286116(_0x3174d)) {
        return null;
      }
      const [_0x2a166f, _0x292ca7] = await Promise.all([persistSeparatedAudio(separationResultUrls.vocalsAudioUrl, saveAudio, {
        signal: _0x4f827f.abortController.signal
      }), persistSeparatedAudio(separationResultUrls.backgroundAudioUrl, saveAudio, {
        signal: _0x4f827f.abortController.signal
      })]);
      if (!_0x286116(_0x3174d)) {
        return null;
      }
      const _0x2b0754 = _0x557c48(_0x3174d, {
        status: "succeeded",
        taskId: normalizeText(_0x3bde8f?.taskId || _0x4f827f.taskId),
        providerProfileId: _0x4f827f.providerProfileId || providerProfileId,
        completedAt: now(),
        vocalsAudioRef: _0x2a166f.localPath,
        vocalsAudioUrl: _0x2a166f.localUrl,
        backgroundAudioRef: _0x292ca7.localPath,
        backgroundAudioUrl: _0x292ca7.localUrl,
        error: ""
      });
      try {
        await persistNow();
      } catch {}
      showToast("清晰人声提取完成，已自动用于声音克隆。", "success");
      return _0x2b0754;
    } catch (error_459101) {
      if (_0x4f827f.abortController.signal.aborted || _0x1a2f49) {
        return null;
      }
      const text = normalizeText(error_459101?.message || error_459101) || "清晰人声提取失败";
      const _0x54e1a1 = _0x557c48(_0x3174d, {
        status: "failed",
        completedAt: now(),
        error: text
      });
      showToast("清晰人声提取失败：" + text, "error");
      return _0x54e1a1;
    } finally {
      const _0x4f581e = _0x3f9382(_0x863924, _0x4a1540);
      if (map.get(_0x4f581e) === _0x4f827f) {
        map.delete(_0x4f581e);
      }
    }
  };
  const _0x1a16c4 = ({
    project: _0x3fc9e6,
    source: _0x2cfe0d,
    state: _0x2b6c56,
    resume = false
  }) => {
    const text = normalizeText(_0x3fc9e6.id);
    const text2 = normalizeText(_0x2cfe0d.id);
    const _0x489311 = _0x3f9382(text, text2);
    const _0x633e69 = map.get(_0x489311);
    if (_0x633e69?.promise) {
      return _0x633e69.promise;
    }
    const _0x323e72 = {
      abortController: new AbortController(),
      taskId: normalizeText(_0x2b6c56.taskId),
      providerProfileId: normalizeText(_0x2b6c56.providerProfileId),
      promise: null
    };
    _0x323e72.promise = _0x4a12ad({
      projectId: text,
      sourceId: text2,
      sourceVideoRef: _0x2cfe0d.videoRef,
      requestId: _0x2b6c56.requestId,
      inputRevision: _0x2b6c56.inputRevision,
      taskId: _0x2b6c56.taskId,
      providerProfileId: _0x2b6c56.providerProfileId,
      resume: resume,
      runtime: _0x323e72
    });
    map.set(_0x489311, _0x323e72);
    return _0x323e72.promise;
  };
  const _0x2eed14 = (_0xead9f = "") => {
    if (_0x1a2f49) {
      return Promise.resolve(null);
    }
    const _0x104d10 = _0x24b976();
    const _0x49b7ff = _0x23aa5e(_0x104d10, _0xead9f);
    if (!_0x49b7ff?.videoRef) {
      showToast("原始视频不可用，无法提取清晰人声。", "warn");
      return Promise.resolve(null);
    }
    const personReplacementVoiceSeparationState = resolvePersonReplacementVoiceSeparationState(_0x104d10, _0x49b7ff.id);
    if (isPersonReplacementVoiceSeparationActive(personReplacementVoiceSeparationState)) {
      return _0x73f76d(_0x49b7ff.id);
    }
    const text = normalizeText(createId());
    const personReplacementVoiceSeparationRevision = createPersonReplacementVoiceSeparationRevision({
      project: _0x104d10,
      source: _0x49b7ff
    });
    const _0x3c28fd = _0x1b8998({
      project: _0x104d10,
      source: _0x49b7ff,
      requestId: text,
      inputRevision: personReplacementVoiceSeparationRevision
    });
    showToast("正在从原始视频中提取清晰人声…", "info");
    return _0x1a16c4({
      project: _0x24b976(),
      source: _0x49b7ff,
      state: _0x3c28fd
    });
  };
  const _0x73f76d = (_0x43430f = "") => {
    if (_0x1a2f49) {
      return Promise.resolve(null);
    }
    const _0x2701c1 = _0x24b976();
    const _0x1dc2ee = _0x23aa5e(_0x2701c1, _0x43430f);
    const personReplacementVoiceSeparationState = resolvePersonReplacementVoiceSeparationState(_0x2701c1, _0x43430f);
    if (!_0x1dc2ee?.videoRef || !isPersonReplacementVoiceSeparationActive(personReplacementVoiceSeparationState)) {
      return Promise.resolve(null);
    }
    const personReplacementVoiceSeparationRevision = createPersonReplacementVoiceSeparationRevision({
      project: _0x2701c1,
      source: _0x1dc2ee
    });
    if (!personReplacementVoiceSeparationState.taskId || personReplacementVoiceSeparationState.inputRevision !== personReplacementVoiceSeparationRevision) {
      const _0x24570e = Boolean(personReplacementVoiceSeparationState.inputRevision && personReplacementVoiceSeparationState.inputRevision !== personReplacementVoiceSeparationRevision);
      const personReplacementVoiceSeparationState2 = normalizePersonReplacementVoiceSeparationState({
        ...personReplacementVoiceSeparationState,
        status: "failed",
        inputRevision: personReplacementVoiceSeparationRevision,
        taskId: "",
        providerProfileId: "",
        completedAt: now(),
        error: "人声提取任务已中断，请重新提取。",
        ...(_0x24570e ? {
          vocalsAudioRef: "",
          vocalsAudioUrl: "",
          backgroundAudioRef: "",
          backgroundAudioUrl: ""
        } : {})
      });
      const _0x55990b = _0x3659fd({
        ..._0x2701c1,
        audio: updatePersonReplacementVoiceSeparationState(_0x2701c1.audio, personReplacementVoiceSeparationState2)
      }, {
        renderWorkspace: false
      });
      onStateChange({
        sourceId: _0x1dc2ee.id,
        state: cloneJson(personReplacementVoiceSeparationState2),
        project: cloneJson(_0x55990b || _0x24b976())
      });
      return Promise.resolve(null);
    }
    return _0x1a16c4({
      project: _0x2701c1,
      source: _0x1dc2ee,
      state: personReplacementVoiceSeparationState,
      resume: true
    });
  };
  const _0x5f07c8 = async (_0xf1b0df = "") => {
    if (_0x1a2f49) {
      return false;
    }
    const _0x1fe3ff = _0x24b976();
    const _0x2f5d44 = _0x23aa5e(_0x1fe3ff, _0xf1b0df);
    const personReplacementVoiceSeparationState = resolvePersonReplacementVoiceSeparationState(_0x1fe3ff, _0xf1b0df);
    if (!_0x2f5d44 || !isPersonReplacementVoiceSeparationActive(personReplacementVoiceSeparationState)) {
      return false;
    }
    const _0x237ee8 = {
      projectId: _0x1fe3ff.id,
      sourceId: _0x2f5d44.id,
      requestId: personReplacementVoiceSeparationState.requestId,
      inputRevision: personReplacementVoiceSeparationState.inputRevision
    };
    const _0x30ea82 = _0x3f9382(_0x1fe3ff.id, _0x2f5d44.id);
    const _0x20b775 = map.get(_0x30ea82);
    _0x20b775?.abortController?.abort?.();
    map.delete(_0x30ea82);
    _0x557c48(_0x237ee8, {
      status: "cancelled",
      completedAt: now(),
      error: ""
    });
    const text = normalizeText(personReplacementVoiceSeparationState.taskId || _0x20b775?.taskId);
    if (text) {
      try {
        await cancelSeparation({
          taskId: text,
          providerProfileId: personReplacementVoiceSeparationState.providerProfileId || _0x20b775?.providerProfileId || ""
        });
      } catch (error_2ca341) {
        console.warn("[replacementStudio] voice separation cancel failed", error_2ca341);
        const _0x2d8371 = "已停止本地等待，但云端任务取消失败，可能仍在运行。请到任务平台确认状态。";
        _0x557c48(_0x237ee8, {
          error: _0x2d8371
        });
        showToast(_0x2d8371, "warn");
        return true;
      }
    }
    showToast("已取消清晰人声提取。", "info");
    return true;
  };
  return Object.freeze({
    extract: _0x2eed14,
    resume: _0x73f76d,
    cancel: _0x5f07c8,
    destroy() {
      if (_0x1a2f49) {
        return;
      }
      _0x1a2f49 = true;
      map.forEach(_0x4a0774 => _0x4a0774.abortController?.abort?.());
      map.clear();
    }
  });
}
