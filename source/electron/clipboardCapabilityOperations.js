const MAX_CLIPBOARD_IMAGE_BYTES = 67108864;
export function createClipboardCapabilityOperations({
  clipboardApi: _0x12f24f,
  fileReferencesFormat: _0x2b6e53,
  createClipboardNativeImage: _0x50585e,
  normalizeClipboardFileReferences: _0x28fb91,
  parseClipboardFileReferencesFromText: _0x1e5c32
} = {}) {
  function _0x309f85() {
    try {
      const buffer = _0x12f24f.readBuffer(_0x2b6e53);
      if (!buffer || buffer.length === 0) {
        return [];
      }
      const _0x384628 = JSON.parse(buffer.toString("utf8"));
      return _0x28fb91(_0x384628?.files || []);
    } catch {
      return [];
    }
  }
  return {
    writeImage(_0x3fc20e = {}) {
      try {
        const _0x57485a = _0x50585e(_0x3fc20e || {});
        if (!_0x57485a || _0x57485a.isEmpty()) {
          return {
            ok: false,
            reason: "no-image"
          };
        }
        const _0x14290 = String(_0x3fc20e?.text || _0x3fc20e?.absolutePath || _0x3fc20e?.localPath || "").trim();
        if (_0x14290) {
          _0x12f24f.write({
            image: _0x57485a,
            text: _0x14290
          });
        } else {
          _0x12f24f.writeImage(_0x57485a);
        }
        return {
          ok: true,
          mimeType: "image/png"
        };
      } catch (error_58f42b) {
        return {
          ok: false,
          reason: "write-failed",
          error: String(error_58f42b?.message || error_58f42b)
        };
      }
    },
    readImage() {
      try {
        const image = _0x12f24f.readImage();
        if (!image || image.isEmpty()) {
          return {
            ok: false,
            reason: "no-image"
          };
        }
        const _0x238001 = image.toPNG();
        if (_0x238001.length > MAX_CLIPBOARD_IMAGE_BYTES) {
          return {
            ok: false,
            reason: "image-too-large"
          };
        }
        return {
          ok: true,
          mimeType: "image/png",
          dataBase64: _0x238001.toString("base64")
        };
      } catch (error_361021) {
        return {
          ok: false,
          reason: "read-failed",
          error: String(error_361021?.message || error_361021)
        };
      }
    },
    writeFileReferences(_0x4885e6 = {}) {
      try {
        const _0x3e76f1 = _0x28fb91(_0x4885e6?.paths || _0x4885e6?.files || []);
        if (_0x3e76f1.length === 0) {
          return {
            ok: false,
            reason: "no-files",
            files: []
          };
        }
        const _0x45325c = _0x3e76f1.map(_0x49548b => _0x49548b.path);
        try {
          _0x12f24f.writeBuffer(_0x2b6e53, Buffer.from(JSON.stringify({
            version: 1,
            files: _0x45325c
          }), "utf8"));
        } catch {}
        _0x12f24f.writeText(_0x45325c.join("\n"));
        return {
          ok: true,
          files: _0x3e76f1
        };
      } catch (error_12ca45) {
        return {
          ok: false,
          reason: "write-failed",
          error: String(error_12ca45?.message || error_12ca45),
          files: []
        };
      }
    },
    readFileReferences() {
      try {
        let _0x3ee80c = _0x309f85();
        if (_0x3ee80c.length === 0) {
          _0x3ee80c = _0x1e5c32(_0x12f24f.readText());
        }
        return {
          ok: _0x3ee80c.length > 0,
          files: _0x3ee80c
        };
      } catch (error_1e5095) {
        return {
          ok: false,
          reason: "read-failed",
          error: String(error_1e5095?.message || error_1e5095),
          files: []
        };
      }
    },
    writeText(_0x46233d = {}) {
      try {
        _0x12f24f.writeText(String(_0x46233d?.text || ""));
        return {
          ok: true
        };
      } catch (error_5c2817) {
        return {
          ok: false,
          reason: "write-failed",
          error: String(error_5c2817?.message || error_5c2817)
        };
      }
    },
    readText() {
      try {
        return {
          ok: true,
          text: _0x12f24f.readText()
        };
      } catch (error_2dc0b8) {
        return {
          ok: false,
          reason: "read-failed",
          error: String(error_2dc0b8?.message || error_2dc0b8),
          text: ""
        };
      }
    }
  };
}
