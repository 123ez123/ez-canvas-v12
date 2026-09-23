import { COLLABORATION_CHUNK_BYTES, COLLABORATION_MAX_ASSET_BYTES, isCollaborationMediaType, normalizeCollaborationMediaSource, readCollaborationMedia } from "../../../api/canvasCollaborationApi.js";
import { projectGraph } from "./collaborationDocument.js";
import { createCollaborationPreviews } from "./collaborationPreviews.js";
function toBase64(_0x4d9eaa) {
  let _0x3887cc = "";
  for (let _0x4e362a = 0; _0x4e362a < _0x4d9eaa.length; _0x4e362a += 8192) {
    _0x3887cc += String.fromCharCode(..._0x4d9eaa.subarray(_0x4e362a, _0x4e362a + 8192));
  }
  return btoa(_0x3887cc);
}
async function hashBytes(_0x36860a) {
  return [...new Uint8Array(await crypto.subtle.digest("SHA-256", _0x36860a))].map(_0x75e792 => _0x75e792.toString(16).padStart(2, "0")).join("");
}
export function createCollaborationMedia({
  rpc: _0x4f8051,
  readMedia = readCollaborationMedia,
  registerMedia = async () => null,
  uploadMedia: _0x48bd32,
  bindMedia: _0x21ff91,
  imagePreviews: _0x139f7e,
  onProgress = () => {},
  signal: _0x29e8fd
}) {
  const map = new Map();
  const map2 = new Map();
  const collaborationPreviews = createCollaborationPreviews(_0x139f7e);
  const _0x5ec209 = () => {
    if (_0x29e8fd?.aborted) {
      throw new DOMException("Aborted", "AbortError");
    }
  };
  const _0xa2903a = _0x1b1cd3 => map.get(normalizeCollaborationMediaSource(_0x1b1cd3)) || _0x1b1cd3;
  return {
    resolveSource: _0xa2903a,
    snapshotBindings(_0x585487) {
      const map3 = new Map();
      projectGraph(_0x585487, _0x92e017 => {
        const _0x1bc289 = _0xa2903a(_0x92e017);
        if (_0x1bc289 !== _0x92e017) {
          map3.set(normalizeCollaborationMediaSource(_0x92e017), _0x1bc289);
        }
        return _0x1bc289;
      });
      return [...map3];
    },
    restoreBindings(_0x1d585f = []) {
      for (const _0x264d3c of _0x1d585f) {
        if (!Array.isArray(_0x264d3c) || typeof _0x264d3c[0] !== "string" || !/^aic-asset:[a-f0-9]{64}$/.test(_0x264d3c[1])) {
          continue;
        }
        map.set(normalizeCollaborationMediaSource(_0x264d3c[0]), _0x264d3c[1]);
      }
    },
    project: _0x118936 => projectGraph(_0x118936, _0xa2903a),
    async prepare(_0x10b16c) {
      _0x10b16c = await collaborationPreviews(_0x10b16c);
      const set = new Set();
      projectGraph(_0x10b16c, _0x2bbb7e => {
        const collaborationMediaSource = normalizeCollaborationMediaSource(_0x2bbb7e);
        if (!map.has(collaborationMediaSource)) {
          set.add(collaborationMediaSource);
        }
        return _0x2bbb7e;
      });
      let _0x2aca54 = 0;
      for (const _0x2d8e9d of set) {
        _0x5ec209();
        onProgress("正在准备素材地址 " + ++_0x2aca54 + "/" + set.size);
        const _0x1eef48 = await registerMedia(_0x2d8e9d);
        _0x5ec209();
        if (_0x1eef48) {
          if (!/^[a-f0-9]{64}$/.test(_0x1eef48.hash)) {
            throw new Error("本机素材登记响应无效");
          }
          const _0x125385 = "aic-asset:" + _0x1eef48.hash;
          map.set(_0x2d8e9d, _0x125385);
          map2.set(_0x125385, _0x2d8e9d);
          continue;
        }
        onProgress("正在传送素材给房主 " + _0x2aca54 + "/" + set.size);
        const media = await readMedia(_0x2d8e9d, _0x29e8fd);
        if (!media.size) {
          throw Object.assign(new Error("素材文件为空，请等待文件写入完成后重试"), {
            code: "ASSET_EMPTY"
          });
        }
        if (media.size > COLLABORATION_MAX_ASSET_BYTES) {
          throw Object.assign(new Error("临时或远程协作素材单文件不能超过 256 MiB"), {
            code: "ASSET_LIMIT"
          });
        }
        if (!isCollaborationMediaType(media.type.split(";")[0])) {
          throw Object.assign(new Error("无法识别协作素材类型，请使用支持的图片、视频或音频"), {
            code: "ASSET_TYPE"
          });
        }
        if (_0x48bd32) {
          const _0xcb25ca = await _0x48bd32(media, onProgress);
          _0x5ec209();
          if (!/^[a-f0-9]{64}$/.test(_0xcb25ca?.hash)) {
            throw new Error("素材传输响应无效");
          }
          const _0x545370 = "aic-asset:" + _0xcb25ca.hash;
          map.set(_0x2d8e9d, _0x545370);
          map2.set(_0x545370, _0x2d8e9d);
          continue;
        }
        const uint8Array = new Uint8Array(await media.arrayBuffer());
        const _0x556a9f = await hashBytes(uint8Array);
        const _0x395278 = "aic-asset:" + _0x556a9f;
        let _0x58bce9 = 0;
        while (!map2.has(_0x395278) && _0x58bce9 < uint8Array.length) {
          _0x5ec209();
          const _0x500046 = await _0x4f8051({
            action: "assetPut",
            hash: _0x556a9f,
            size: uint8Array.length,
            mime: media.type.split(";")[0],
            offset: _0x58bce9,
            data: toBase64(uint8Array.subarray(_0x58bce9, _0x58bce9 + COLLABORATION_CHUNK_BYTES))
          });
          if (!Number.isSafeInteger(_0x500046.offset) || _0x500046.offset <= _0x58bce9 || _0x500046.offset > uint8Array.length || _0x500046.complete !== (_0x500046.offset === uint8Array.length)) {
            throw new Error("素材上传响应无效");
          }
          _0x58bce9 = _0x500046.offset;
          onProgress("正在传送素材给房主 " + _0x2aca54 + "/" + set.size + " · " + Math.round(_0x58bce9 / uint8Array.length * 100) + "%");
        }
        _0x5ec209();
        map.set(_0x2d8e9d, _0x395278);
        map2.set(_0x395278, _0x2d8e9d);
      }
      return this.project(_0x10b16c);
    },
    async materialize(_0x37d513) {
      const set = new Set();
      function _0x4434bc(_0x422b81, _0x37d515) {
        if (typeof _0x422b81 === "string" && /^aic-asset:[a-f0-9]{64}$/.test(_0x422b81)) {
          if (!map2.has(_0x422b81)) {
            set.add(_0x422b81);
          }
          if (_0x37d515) {
            return map2.get(_0x422b81);
          } else {
            return _0x422b81;
          }
        }
        if (Array.isArray(_0x422b81)) {
          return _0x422b81.map(_0x579303 => _0x4434bc(_0x579303, _0x37d515));
        }
        if (_0x422b81 && typeof _0x422b81 === "object") {
          return Object.fromEntries(Object.entries(_0x422b81).map(([_0x173d35, _0x692c89]) => [_0x173d35, _0x4434bc(_0x692c89, _0x37d515)]));
        }
        return _0x422b81;
      }
      _0x5ec209();
      _0x4434bc(_0x37d513, false);
      const _0x5ecd2e = [...set];
      for (let _0x1aa391 = 0; _0x1aa391 < _0x5ecd2e.length; _0x1aa391 += 1000) {
        const _0x3b4a06 = _0x5ecd2e.slice(_0x1aa391, _0x1aa391 + 1000);
        const _0x1cbd5c = await _0x21ff91(_0x3b4a06.map(_0x489faf => _0x489faf.slice(10)));
        _0x5ec209();
        for (const _0x347152 of _0x3b4a06) {
          const _0x11bea4 = _0x1cbd5c?.[_0x347152.slice(10)];
          if (typeof _0x11bea4 !== "string" || !new RegExp("^data/assets/(?:_deferred/[\\w-]+|_hosted)/[\\w-]+/" + _0x347152.slice(10) + "\\.[a-z0-9]+$").test(_0x11bea4)) {
            throw new Error("共享素材地址无效");
          }
          map2.set(_0x347152, _0x11bea4);
          map.set(normalizeCollaborationMediaSource(_0x11bea4), _0x347152);
        }
      }
      return _0x4434bc(_0x37d513, true);
    },
    dispose() {
      map.clear();
      map2.clear();
    }
  };
}
