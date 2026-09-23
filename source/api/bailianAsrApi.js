export const BAILIAN_ASR_MODEL = "qwen-audio-3.0-asr-flash-filetrans";
export const BAILIAN_ASR_BASE_URL = "https://dashscope.aliyuncs.com";
export function normalizeBailianAsrSegments(_0x215105 = {}, _0x48591b = 0) {
  if (!Array.isArray(_0x215105.transcripts)) {
    throw new Error("百炼未返回有效的语音识别结果");
  }
  const _0x5dd545 = _0x48591b > 0 ? Math.round(_0x48591b * 1000) : Infinity;
  return _0x215105.transcripts.flatMap(_0x11df63 => (_0x11df63.sentences || []).flatMap(_0x422130 => {
    const _0x22fd4b = Number(_0x422130.begin_time);
    const _0x38f6f8 = Number(_0x422130.end_time);
    if (!Number.isFinite(_0x22fd4b) || !Number.isFinite(_0x38f6f8) || _0x22fd4b < 0 || _0x38f6f8 <= _0x22fd4b) {
      return [];
    }
    const _0x3e9b56 = Math.min(_0x5dd545, Math.round(_0x22fd4b));
    const _0xe2da65 = Math.min(_0x5dd545, Math.round(_0x38f6f8));
    if (_0xe2da65 <= _0x3e9b56) {
      return [];
    }
    return [{
      startMs: _0x3e9b56,
      endMs: _0xe2da65,
      sourceText: String(_0x422130.text || "").trim(),
      ...(_0x422130.speaker_id != null ? {
        speaker: String(_0x422130.speaker_id)
      } : {})
    }];
  })).sort((_0x1eabc2, _0x1516bd) => _0x1eabc2.startMs - _0x1516bd.startMs);
}
function requireHttps(_0x35f644) {
  const uRL = new URL(_0x35f644);
  if (uRL.protocol !== "https:" || uRL.username || uRL.password) {
    throw new Error("百炼接口需要有效的 HTTPS 地址");
  }
  return uRL;
}
export async function transcribeBailianAudio({
  audio: _0x256371,
  filename = "speech.mp3",
  credentials = {},
  durationSec = 0,
  fetchImpl = globalThis.fetch,
  throwIfCancelled = () => {},
  onProgress = () => {},
  timeoutMs = 2400000,
  pollIntervalMs = 2000,
  sleep = _0x347c22 => new Promise(_0xf487b5 => setTimeout(_0xf487b5, _0x347c22)),
  now = Date.now
} = {}) {
  const _0x5ee35f = String(credentials.apiKey || "").trim();
  if (!_0x5ee35f) {
    throw new Error("请在设置 > API Key > 阿里云百炼填写 API Key");
  }
  if (!(_0x256371?.size > 0)) {
    throw new Error("待识别音频为空");
  }
  if (durationSec > 43200 || _0x256371.size > 2147483648) {
    throw new Error("百炼录音识别最多支持 12 小时、2 GB 文件");
  }
  const origin = requireHttps(credentials.baseUrl || credentials.apiUrl || BAILIAN_ASR_BASE_URL).origin;
  const _0x20cb3f = {
    Authorization: "Bearer " + _0x5ee35f
  };
  const _0x24f126 = now() + timeoutMs;
  const _0x54261f = () => {
    throwIfCancelled();
    if (now() >= _0x24f126) {
      throw new Error("百炼语音识别超时，请重试");
    }
  };
  const _0x390950 = async (_0x1cb06c, _0x22c343 = {}, _0x3b8c4e = true) => {
    _0x54261f();
    requireHttps(_0x1cb06c);
    const abortController = new AbortController();
    const _0x5daf7e = setTimeout(() => abortController.abort(), Math.min(120000, _0x24f126 - now()));
    const _0x85494f = setInterval(() => {
      try {
        _0x54261f();
      } catch {
        abortController.abort();
      }
    }, 200);
    try {
      const impl = await fetchImpl(_0x1cb06c, {
        ..._0x22c343,
        signal: abortController.signal,
        redirect: "error"
      });
      _0x54261f();
      if (!impl.ok) {
        if ([401, 403].includes(impl.status)) {
          throw new Error("阿里云百炼 API Key 无效或没有模型访问权限");
        }
        const _0x25efd1 = typeof impl.json === "function" ? await impl.json().catch(() => ({})) : {};
        throw new Error(String(_0x25efd1?.message || _0x25efd1?.code || "百炼语音请求失败（HTTP " + impl.status + "）"));
      }
      const _0x452f0a = _0x3b8c4e ? await impl.json() : null;
      _0x54261f();
      if (_0x452f0a?.code) {
        throw new Error(String(_0x452f0a.message || _0x452f0a.code));
      }
      return _0x452f0a;
    } catch (error_496600) {
      _0x54261f();
      const _0x2b39d6 = error_496600?.name === "AbortError" ? "百炼语音请求超时，请重试" : String(error_496600?.message || error_496600);
      throw new Error(_0x2b39d6.split(_0x5ee35f).join("***"));
    } finally {
      clearTimeout(_0x5daf7e);
      clearInterval(_0x85494f);
    }
  };
  onProgress(0.1, "Uploading audio to Bailian");
  const {
    data: data
  } = await _0x390950(origin + "/api/v1/uploads?action=getPolicy&model=" + BAILIAN_ASR_MODEL, {
    headers: _0x20cb3f
  });
  const _0x123351 = {
    OSSAccessKeyId: "oss_access_key_id",
    Signature: "signature",
    policy: "policy",
    "x-oss-object-acl": "x_oss_object_acl",
    "x-oss-forbid-overwrite": "x_oss_forbid_overwrite"
  };
  if (!data?.upload_dir || !data.upload_host || Object.values(_0x123351).some(_0xce2d9d => data[_0xce2d9d] == null)) {
    throw new Error("百炼未返回有效的上传凭证");
  }
  if (!(Number(data.max_file_size_mb) > 0) || _0x256371.size > Number(data.max_file_size_mb) * 1048576) {
    throw new Error("音频超过百炼临时上传大小限制（" + (Number(data.max_file_size_mb) || 0) + " MB）");
  }
  const _0xcdad34 = data.upload_dir + "/" + filename;
  const formData = new FormData();
  for (const [_0x2b6eb0, _0x415a05] of Object.entries(_0x123351)) {
    formData.append(_0x2b6eb0, String(data[_0x415a05]));
  }
  formData.append("key", _0xcdad34);
  formData.append("success_action_status", "200");
  formData.append("file", _0x256371, filename);
  await _0x390950(data.upload_host, {
    method: "POST",
    body: formData
  }, false);
  onProgress(0.16, "Submitting Bailian subtitle recognition");
  let _0x15b038 = await _0x390950(origin + "/api/v1/services/audio/asr/transcription", {
    method: "POST",
    headers: {
      ..._0x20cb3f,
      "Content-Type": "application/json",
      "X-DashScope-Async": "enable",
      "X-DashScope-OssResourceResolve": "enable"
    },
    body: JSON.stringify({
      model: BAILIAN_ASR_MODEL,
      input: {
        file_urls: ["oss://" + _0xcdad34]
      },
      parameters: {
        channel_id: [0],
        diarization_enabled: true
      }
    })
  });
  const task_id = _0x15b038?.output?.task_id;
  if (!task_id) {
    throw new Error("百炼未返回语音识别任务 ID");
  }
  let _0x4c938d = 0.22;
  while (true) {
    _0x54261f();
    const output = _0x15b038?.output || {};
    if (output.task_status === "SUCCEEDED") {
      const _0x1516a0 = output.results?.[0];
      if (_0x1516a0?.subtask_status !== "SUCCEEDED" || !_0x1516a0.transcription_url) {
        throw new Error(String(_0x1516a0?.message || _0x1516a0?.code || "百炼音频转写子任务失败").split(_0x5ee35f).join("***"));
      }
      const _0x2a44b4 = await _0x390950(_0x1516a0.transcription_url);
      return {
        segments: normalizeBailianAsrSegments(_0x2a44b4, durationSec)
      };
    }
    if (!["PENDING", "RUNNING"].includes(output.task_status)) {
      throw new Error(String(output.message || output.code || "百炼语音任务失败：" + (output.task_status || "UNKNOWN")).split(_0x5ee35f).join("***"));
    }
    for (let _0x2a94c1 = pollIntervalMs; _0x2a94c1 > 0; _0x2a94c1 -= 200) {
      await sleep(Math.min(_0x2a94c1, 200));
      _0x54261f();
    }
    _0x4c938d = Math.min(0.52, _0x4c938d + 0.025);
    onProgress(_0x4c938d, "Recognizing subtitles with Bailian");
    _0x15b038 = await _0x390950(origin + "/api/v1/tasks/" + encodeURIComponent(task_id), {
      headers: _0x20cb3f
    });
  }
}
