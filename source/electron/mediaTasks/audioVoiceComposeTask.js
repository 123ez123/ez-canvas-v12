import { mkdirSync } from "node:fs";
import NodePathDefault from "node:path";
function toNumber(_0x389631, _0x3e22e6 = 0) {
  const _0x19781e = Number(_0x389631);
  if (Number.isFinite(_0x19781e)) {
    return _0x19781e;
  } else {
    return _0x3e22e6;
  }
}
function normalizeNonNegative(_0x4648b9, _0x4106fe = 0) {
  return Math.max(0, toNumber(_0x4648b9, _0x4106fe));
}
function normalizeSourceKind(_0x5defb9 = "") {
  if (String(_0x5defb9 || "").trim() === "audio") {
    return "audio";
  } else {
    return "video";
  }
}
function normalizeOutputKind(_0x40265d = "", _0x204096 = "video") {
  if (String(_0x40265d || "").trim() === "audio") {
    return "audio";
  }
  return normalizeSourceKind(_0x204096);
}
function normalizeExplicitClipDurationMs(_0x206c0b = {}) {
  return Math.max(0, Math.round(Number(_0x206c0b.durationMs) || 0)) || Math.max(0, Math.round(Number(_0x206c0b.durationSec) * 1000 || 0));
}
function normalizeAudioVoiceClips(_0x3579d8 = []) {
  if (!Array.isArray(_0x3579d8)) {
    return [];
  }
  return _0x3579d8.map(_0x24c00d => {
    if (!_0x24c00d || typeof _0x24c00d !== "object") {
      return null;
    }
    const _0x231df0 = String(_0x24c00d.src ?? _0x24c00d.localPath ?? _0x24c00d.path ?? _0x24c00d.audioUrl ?? "").trim();
    if (!_0x231df0) {
      return null;
    }
    const _0x4fa6c6 = Math.max(0, Math.round(Number(_0x24c00d.startMs ?? _0x24c00d.timelineStartMs ?? 0) || 0));
    const _0x48ae57 = Math.max(_0x4fa6c6, Math.round(Number(_0x24c00d.endMs ?? _0x24c00d.timelineEndMs ?? _0x4fa6c6) || _0x4fa6c6));
    const explicitClipDurationMs = normalizeExplicitClipDurationMs(_0x24c00d);
    const _0x537483 = _0x48ae57 > _0x4fa6c6 ? _0x48ae57 - _0x4fa6c6 : 0;
    const _0x12c9f3 = explicitClipDurationMs || _0x537483;
    if (_0x12c9f3 <= 0) {
      return null;
    }
    return {
      src: _0x231df0,
      startSec: _0x4fa6c6 / 1000,
      durationSec: _0x12c9f3 / 1000,
      hasExplicitDuration: explicitClipDurationMs > 0
    };
  }).filter(Boolean);
}
async function readFfprobeJson(_0x549a6a, _0x76a161, _0x4d4c3a, _0x192549) {
  const _0x55ce11 = await _0x549a6a.runProcess(_0x76a161, _0x4d4c3a("ffprobe"), _0x192549);
  const _0x2e525b = _0x55ce11.stdout.toString("utf8").trim();
  if (_0x2e525b) {
    return JSON.parse(_0x2e525b);
  } else {
    return {};
  }
}
async function ffprobeMediaDuration(_0x426465, _0x4f08de, _0x13261e, _0x4be5ff) {
  try {
    const ffprobeJson = await readFfprobeJson(_0x426465, _0x4f08de, _0x13261e, ["-v", "error", "-show_entries", "format=duration", "-of", "json", _0x4be5ff]);
    return Number(ffprobeJson?.format?.duration || 0) || 0;
  } catch {
    return 0;
  }
}
async function resolveAudioVoiceClipDurations(_0x253c39, _0x1a0fb3, _0x180f3c, _0x86b266, _0x28f588) {
  const _0xca41d2 = [];
  for (let _0x19716b = 0; _0x19716b < _0x253c39.length; _0x19716b += 1) {
    const _0x1d848e = _0x253c39[_0x19716b];
    if (_0x1d848e.hasExplicitDuration) {
      _0xca41d2.push(_0x1d848e);
      continue;
    }
    const _0x85b51c = await ffprobeMediaDuration(_0x180f3c, _0x86b266, _0x28f588, _0x1a0fb3[_0x19716b]);
    _0xca41d2.push(_0x85b51c > 0 ? {
      ..._0x1d848e,
      durationSec: _0x85b51c
    } : _0x1d848e);
  }
  return _0xca41d2;
}
function buildTimelineAudioFilterParts(_0x39f3db = [], _0x4e208e = 0, _0x3641d2 = 0) {
  const _0x1692c2 = _0x39f3db.map((_0x290647, _0x22ad6a) => {
    const _0x1d9dc5 = _0x4e208e + _0x22ad6a;
    const _0x22544e = Math.max(0, Math.round(_0x290647.startSec * 1000));
    return "[" + _0x1d9dc5 + ":a]aformat=sample_rates=44100:channel_layouts=stereo,atrim=0:" + _0x290647.durationSec + ",asetpts=PTS-STARTPTS,adelay=" + _0x22544e + "|" + _0x22544e + "[av" + _0x22ad6a + "]";
  });
  const _0x326018 = _0x39f3db.map((_0x5a3d6f, _0x463be0) => "[av" + _0x463be0 + "]").join("");
  const _0x3bcaf7 = _0x39f3db.length === 1 ? "[av0]apad" : _0x326018 + "amix=inputs=" + _0x39f3db.length + ":duration=longest:normalize=0,apad";
  _0x1692c2.push(_0x3bcaf7 + ",atrim=0:" + _0x3641d2 + "[a]");
  return _0x1692c2;
}
function buildAudioVoiceComposeFfmpegArgs({
  sourceKind = "video",
  outputKind = "",
  sourceAbs = "",
  clipAbs = [],
  clips = [],
  durationSec = 0,
  outAbs = ""
} = {}) {
  if (!outAbs || !durationSec || clips.length <= 0) {
    throw new Error("Invalid audio voice compose payload");
  }
  const sourceKind2 = normalizeSourceKind(sourceKind);
  const outputKind2 = normalizeOutputKind(outputKind, sourceKind2);
  const _0x5182de = sourceKind2 === "video" && outputKind2 === "video";
  const _0x238c48 = ["-y"];
  if (_0x5182de) {
    _0x238c48.push("-i", sourceAbs);
  }
  clipAbs.forEach(_0x48702a => _0x238c48.push("-i", _0x48702a));
  _0x238c48.push("-filter_complex", buildTimelineAudioFilterParts(clips, _0x5182de ? 1 : 0, durationSec).join(";"));
  if (_0x5182de) {
    _0x238c48.push("-map", "0:v:0", "-map", "[a]", "-t", String(durationSec), "-c:v", "libx264", "-pix_fmt", "yuv420p", "-profile:v", "high", "-preset", "fast", "-c:a", "aac", "-movflags", "+faststart", outAbs);
    return _0x238c48;
  }
  _0x238c48.push("-map", "[a]", "-t", String(durationSec), "-vn", "-c:a", sourceKind2 === "video" ? "aac" : "libmp3lame", "-b:a", "192k", outAbs);
  return _0x238c48;
}
async function createAudioVoiceVideoPosterFields({
  queue: _0x3d5256,
  task: _0x3e3e85,
  getOutputDir: _0x5409f0,
  getRuntimeToolOrFallback: _0x3ac1c8,
  createOutputFilename: _0xbc3b76,
  toOutputLocalPath: _0x21ebcf,
  outAbs: _0x1272b7
}) {
  const _0x2d71f6 = NodePathDefault.join(_0x5409f0(), "VideoThumbs");
  mkdirSync(_0x2d71f6, {
    recursive: true
  });
  const _0x170e86 = _0xbc3b76("voice_compose_poster", "jpg");
  const _0x96689 = NodePathDefault.join(_0x2d71f6, _0x170e86);
  const _0x7d7ee1 = _0x21ebcf("VideoThumbs", _0x170e86);
  await _0x3d5256.runProcess(_0x3e3e85, _0x3ac1c8("ffmpeg"), ["-y", "-ss", "0", "-i", _0x1272b7, "-frames:v", "1", "-vf", "scale=240:-2", "-q:v", "8", "-an", _0x96689], {
    progressMessage: "Creating voice video poster"
  });
  return {
    posterLocalPath: _0x7d7ee1,
    thumbLocalPath: _0x7d7ee1,
    posterUrl: "/" + _0x7d7ee1,
    thumbUrl: "/" + _0x7d7ee1
  };
}
export function createAudioVoiceComposeMediaTaskHandler({
  createOutputFilename: _0x420e74,
  ffprobeVideoMeta: _0x513711,
  getOutputDir: _0x2de0a9,
  getRuntimeToolOrFallback: _0x5c8c62,
  runFfmpegTask: _0x27dfd2,
  resolveMediaTaskSource: _0x36d786,
  toOutputLocalPath: _0x17d261
}) {
  return async (_0x505168, _0x234407) => {
    const payload = _0x505168.payload || {};
    const args = payload.args || {};
    const sourceKind = normalizeSourceKind(args.sourceKind ?? payload.sourceKind);
    const outputKind = normalizeOutputKind(args.outputKind ?? payload.outputKind, sourceKind);
    const _0x478d12 = _0x36d786(payload.src || args.src);
    const audioVoiceClips = normalizeAudioVoiceClips(args.clips || payload.clips);
    if (audioVoiceClips.length <= 0) {
      throw new Error("Invalid audio voice compose clips");
    }
    const _0x4ddc44 = audioVoiceClips.map(_0xa83088 => _0x36d786(_0xa83088.src));
    const audioVoiceClipDurations = await resolveAudioVoiceClipDurations(audioVoiceClips, _0x4ddc44, _0x234407, _0x505168, _0x5c8c62);
    const _0x5c8c3c = Math.max(...audioVoiceClipDurations.map(_0x4062cc => _0x4062cc.startSec + _0x4062cc.durationSec), 0);
    const _0x16fde6 = sourceKind === "video" ? await _0x513711(_0x234407, _0x505168, _0x478d12) : null;
    if (sourceKind === "video" && (!_0x16fde6?.width || !_0x16fde6?.height)) {
      throw new Error("Source video has no video stream");
    }
    const _0x5e943b = sourceKind === "video" ? Number(_0x16fde6?.duration || 0) || 0 : await ffprobeMediaDuration(_0x234407, _0x505168, _0x5c8c62, _0x478d12);
    const nonNegative = normalizeNonNegative(args.durationSec ?? payload.durationSec, 0) || normalizeNonNegative((args.durationMs ?? payload.durationMs) / 1000, 0) || _0x5e943b || _0x5c8c3c;
    if (!(nonNegative > 0)) {
      throw new Error("Invalid audio voice compose duration");
    }
    const _0x437c2b = outputKind === "video";
    const _0x23ce2d = _0x437c2b ? "AudioVoiceVideo" : "AudioVoiceAudio";
    const _0x580e1d = NodePathDefault.join(_0x2de0a9(), _0x23ce2d);
    mkdirSync(_0x580e1d, {
      recursive: true
    });
    const _0x3c37f6 = _0x437c2b ? "mp4" : sourceKind === "video" ? "m4a" : "mp3";
    const _0x4185f9 = _0x420e74("voice_compose", _0x3c37f6);
    const _0x39a30d = NodePathDefault.join(_0x580e1d, _0x4185f9);
    const _0x4ddcd1 = _0x17d261(_0x23ce2d, _0x4185f9);
    const audioVoiceComposeFfmpegArgs = buildAudioVoiceComposeFfmpegArgs({
      sourceKind: sourceKind,
      outputKind: outputKind,
      sourceAbs: _0x478d12,
      clipAbs: _0x4ddc44,
      clips: audioVoiceClipDurations,
      durationSec: nonNegative,
      outAbs: _0x39a30d
    });
    const _0x1dad72 = typeof _0x27dfd2 === "function" ? _0x27dfd2 : (_0x274408, _0x19cfbe, _0x4e2f11, _0x2d6d4a) => _0x19cfbe.runProcess(_0x274408, _0x5c8c62("ffmpeg"), _0x4e2f11, _0x2d6d4a);
    await _0x1dad72(_0x505168, _0x234407, audioVoiceComposeFfmpegArgs, {
      durationSec: nonNegative,
      progressMessage: _0x437c2b ? "Composing voice video" : "Composing voice audio"
    });
    const _0x30d136 = _0x437c2b ? await createAudioVoiceVideoPosterFields({
      queue: _0x234407,
      task: _0x505168,
      getOutputDir: _0x2de0a9,
      getRuntimeToolOrFallback: _0x5c8c62,
      createOutputFilename: _0x420e74,
      toOutputLocalPath: _0x17d261,
      outAbs: _0x39a30d
    }).catch(() => ({})) : {};
    return {
      success: true,
      filename: _0x4185f9,
      path: _0x4ddcd1,
      localPath: _0x4ddcd1,
      url: "/" + _0x4ddcd1,
      audioDuration: nonNegative,
      ...(_0x437c2b ? {
        videoDuration: nonNegative,
        videoWidth: _0x16fde6?.width || 0,
        videoHeight: _0x16fde6?.height || 0,
        fps: _0x16fde6?.fps || 0,
        ..._0x30d136
      } : {})
    };
  };
}
