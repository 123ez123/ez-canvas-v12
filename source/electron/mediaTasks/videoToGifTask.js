import { mkdirSync, statSync } from "node:fs";
import NodePathDefault from "node:path";
const PRESET_WECHAT = "wechat";
const PRESET_HD = "hd";
function clampNumber(_0x171755, _0x3b34da, _0xb70581, _0x3829ee) {
  const _0x5c8c2e = Number(_0x171755);
  if (!Number.isFinite(_0x5c8c2e)) {
    return _0x3829ee;
  }
  return Math.max(_0x3b34da, Math.min(_0xb70581, _0x5c8c2e));
}
function normalizeInteger(_0x5b6e6b, _0x11b843, _0x1548c5, _0x3af48a) {
  return Math.round(clampNumber(_0x5b6e6b, _0x11b843, _0x1548c5, _0x3af48a));
}
function normalizePreset(_0x18cea9) {
  if (String(_0x18cea9 || "").trim().toLowerCase() === PRESET_HD) {
    return PRESET_HD;
  } else {
    return PRESET_WECHAT;
  }
}
function normalizeQuality(_0x93affc, _0x420987 = "balanced") {
  const _0x3daf41 = String(_0x93affc || "").trim().toLowerCase();
  if (["compact", "balanced", "high"].includes(_0x3daf41)) {
    return _0x3daf41;
  } else {
    return _0x420987;
  }
}
function getQualityMaxColors(_0x20a14e) {
  if (_0x20a14e === "compact") {
    return 64;
  }
  if (_0x20a14e === "high") {
    return 256;
  }
  return 128;
}
function getQualityBayerScale(_0x3598a9) {
  if (_0x3598a9 === "compact") {
    return 5;
  }
  if (_0x3598a9 === "high") {
    return 2;
  }
  return 3;
}
export function normalizeVideoToGifOptions(node = {}, node2 = {}) {
  const preset = normalizePreset(node.preset);
  const _0x710f44 = Math.max(0, Number(node2.duration) || 0);
  const _0x2d7865 = _0x710f44 > 0 ? Math.min(0.1, _0x710f44) : 0.1;
  const _0x20eb76 = _0x710f44 > 0 ? Math.max(0, _0x710f44 - _0x2d7865) : Number.MAX_SAFE_INTEGER;
  const _0x1de4df = clampNumber(node.start, 0, _0x20eb76, 0);
  const _0x5906a4 = Number(node.end);
  const _0x142cfd = _0x710f44 > _0x1de4df ? _0x710f44 : _0x1de4df + 3;
  const _0x54b3f4 = clampNumber(Number.isFinite(_0x5906a4) ? _0x5906a4 : _0x142cfd, _0x1de4df + _0x2d7865, _0x710f44 > _0x1de4df ? _0x710f44 : Number.MAX_SAFE_INTEGER, _0x142cfd);
  const _0x4a04b1 = Math.max(0, Number(node.sourceWidth) || Number(node2.width) || 0);
  const _0x230cd4 = Math.max(0, Number(node.sourceHeight) || Number(node2.height) || 0);
  const _0x4d8bac = 720;
  const _0x742e00 = Number(node.size) || Math.max(Number(node.width) || 0, Number(node.height) || 0) || _0x4d8bac;
  const integer = normalizeInteger(_0x742e00, 64, 1920, _0x4d8bac);
  let integer2 = normalizeInteger(node.width, 1, 1920, integer);
  let integer3 = normalizeInteger(node.height, 1, 1920, integer);
  if (_0x4a04b1 > 0 && _0x230cd4 > 0) {
    const _0x422a6c = _0x4a04b1 / _0x230cd4;
    if (_0x422a6c >= 1) {
      integer2 = integer;
      integer3 = Math.max(1, Math.round(integer / _0x422a6c));
    } else {
      integer2 = Math.max(1, Math.round(integer * _0x422a6c));
      integer3 = integer;
    }
  }
  const quality = normalizeQuality(node.quality, preset === PRESET_WECHAT ? "high" : "balanced");
  return {
    preset: preset,
    quality: quality,
    start: _0x1de4df,
    end: _0x54b3f4,
    duration: _0x54b3f4 - _0x1de4df,
    fps: normalizeInteger(node.fps, 4, 30, preset === PRESET_WECHAT ? 15 : 20),
    width: integer2,
    height: integer3,
    maxColors: normalizeInteger(node.maxColors, 16, 256, getQualityMaxColors(quality)),
    bayerScale: normalizeInteger(node.bayerScale, 0, 5, getQualityBayerScale(quality)),
    targetBytes: normalizeInteger(node.targetBytes, 0, 52428800, preset === PRESET_WECHAT ? 1048576 : 0)
  };
}
function buildScaleFilter({
  width: _0x23f179,
  height: _0x5cdfdb
}) {
  return "scale=" + _0x23f179 + ":" + _0x5cdfdb + ":flags=lanczos,setsar=1";
}
export function buildVideoToGifFfmpegArgs({
  sourceAbs: _0xfde3b,
  outAbs: _0x5394f2,
  options = {}
} = {}) {
  if (!_0xfde3b || !_0x5394f2) {
    throw new Error("Invalid video to GIF source");
  }
  const videoToGifOptions = normalizeVideoToGifOptions(options);
  const scaleFilter = buildScaleFilter(videoToGifOptions);
  const _0x5bedb0 = ["[0:v]fps=" + videoToGifOptions.fps + "," + scaleFilter + ",format=rgba,split[palette_source][gif_source]", "[palette_source]palettegen=max_colors=" + videoToGifOptions.maxColors + ":reserve_transparent=1:stats_mode=diff[palette]", "[gif_source][palette]paletteuse=dither=bayer:bayer_scale=" + videoToGifOptions.bayerScale + ":diff_mode=rectangle[out]"].join(";");
  return ["-y", "-ss", String(videoToGifOptions.start), "-t", String(videoToGifOptions.duration), "-i", _0xfde3b, "-filter_complex", _0x5bedb0, "-map", "[out]", "-an", "-loop", "0", "-gifflags", "+transdiff", _0x5394f2];
}
export function resolveNextVideoGifAdaptiveProfile({
  profile = {},
  fileSize = 0,
  targetBytes = 0,
  attempt = 0
} = {}) {
  if (!(fileSize > targetBytes) || !(targetBytes > 0)) {
    return null;
  }
  const _0x28a002 = attempt >= 2;
  const _0x56948d = {
    fps: _0x28a002 ? Math.max(6, Math.round((Number(profile.fps) || 6) * 0.85)) : Number(profile.fps) || 6,
    maxColors: Math.max(32, Math.round((Number(profile.maxColors) || 32) * 0.75)),
    width: Math.max(1, Math.round(Number(profile.width) || 1)),
    height: Math.max(1, Math.round(Number(profile.height) || 1))
  };
  if (_0x56948d.width === profile.width && _0x56948d.height === profile.height && _0x56948d.fps === profile.fps && _0x56948d.maxColors === profile.maxColors) {
    return null;
  }
  return _0x56948d;
}
export function createVideoToGifMediaTaskHandler({
  createOutputFilename: _0x3519f7,
  ffprobeVideoMeta: _0xc2548c,
  getOutputDir: _0x144f2a,
  getRuntimeToolOrFallback: _0x12fba8,
  resolveMediaTaskSource: _0x532c70,
  runFfmpegTask: _0x473acc,
  statFile = statSync,
  toOutputLocalPath: _0x84a73c
}) {
  return async (_0x33ad54, _0xc16dc8) => {
    const payload = _0x33ad54.payload || {};
    const _0x2a9bdd = _0x532c70(payload.src);
    const _0x424fb2 = await _0xc2548c(_0xc16dc8, _0x33ad54, _0x2a9bdd);
    if (!_0x424fb2.width || !_0x424fb2.height) {
      throw new Error("Source video has no video stream");
    }
    const videoToGifOptions = normalizeVideoToGifOptions(payload.args || payload, _0x424fb2);
    const _0x5c37fa = NodePathDefault.join(_0x144f2a(), "Gif");
    mkdirSync(_0x5c37fa, {
      recursive: true
    });
    const _0x3c438d = _0x3519f7(videoToGifOptions.preset === PRESET_WECHAT ? "wechat-gif" : "hd-gif", "gif");
    const _0x2d115d = NodePathDefault.join(_0x5c37fa, _0x3c438d);
    const _0x17fa90 = _0x84a73c("Gif", _0x3c438d);
    const _0x43f19d = typeof _0x473acc === "function" ? _0x473acc : (_0x3a7047, _0x454855, _0x4c0c63, _0xb14eb6) => _0x454855.runProcess(_0x3a7047, _0x12fba8("ffmpeg"), _0x4c0c63, _0xb14eb6);
    const _0x475472 = videoToGifOptions.targetBytes > 0 ? 6 : 1;
    let _0x51e032 = 0;
    let _0x279b9f = {
      fps: videoToGifOptions.fps,
      maxColors: videoToGifOptions.maxColors,
      width: videoToGifOptions.width,
      height: videoToGifOptions.height
    };
    for (let _0x30e910 = 0; _0x30e910 < _0x475472; _0x30e910 += 1) {
      _0xc16dc8.throwIfCancelled?.(_0x33ad54);
      _0xc16dc8.emitProgress?.(_0x33ad54, _0x33ad54.progress || 0.01, _0x30e910 === 0 ? "Encoding GIF" : "Optimizing GIF (" + (_0x30e910 + 1) + "/" + _0x475472 + ")", {
        stage: _0x30e910 === 0 ? "encode" : "optimize"
      });
      const videoToGifFfmpegArgs = buildVideoToGifFfmpegArgs({
        sourceAbs: _0x2a9bdd,
        outAbs: _0x2d115d,
        options: {
          ...videoToGifOptions,
          ..._0x279b9f
        }
      });
      await _0x43f19d(_0x33ad54, _0xc16dc8, videoToGifFfmpegArgs, {
        durationSec: 0,
        progressMessage: "Encoding GIF"
      });
      _0x51e032 = Number(statFile(_0x2d115d)?.size || 0);
      if (!(videoToGifOptions.targetBytes > 0) || _0x51e032 <= videoToGifOptions.targetBytes) {
        break;
      }
      if (_0x30e910 + 1 >= _0x475472) {
        break;
      }
      const nextVideoGifAdaptiveProfile = resolveNextVideoGifAdaptiveProfile({
        profile: _0x279b9f,
        fileSize: _0x51e032,
        targetBytes: videoToGifOptions.targetBytes,
        attempt: _0x30e910 + 1
      });
      if (!nextVideoGifAdaptiveProfile) {
        break;
      }
      _0x279b9f = nextVideoGifAdaptiveProfile;
    }
    return {
      success: true,
      filename: _0x3c438d,
      path: _0x17fa90,
      localPath: _0x17fa90,
      url: "/" + _0x17fa90,
      mimeType: "image/gif",
      imageWidth: _0x279b9f.width,
      imageHeight: _0x279b9f.height,
      duration: videoToGifOptions.duration,
      fps: _0x279b9f.fps,
      maxColors: _0x279b9f.maxColors,
      fileSize: _0x51e032,
      targetBytes: videoToGifOptions.targetBytes,
      targetExceeded: videoToGifOptions.targetBytes > 0 && _0x51e032 > videoToGifOptions.targetBytes,
      preset: videoToGifOptions.preset
    };
  };
}
