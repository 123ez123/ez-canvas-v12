import { THUMBNAIL, IMAGE_COMPRESSION } from "../utils/constants.js";
import { fetchRemoteBlob } from "../../api/projectsV2Api.js";
export async function generateThumbnail(_0x488d2c, _0xe331c8 = THUMBNAIL.maxWidth, _0x54fab0 = THUMBNAIL.maxHeight) {
  if (!_0x488d2c) {
    return "";
  }
  return new Promise(_0x48ee0a => {
    const image = new Image();
    image.crossOrigin = "anonymous";
    image.onload = () => {
      const element = document.createElement("canvas");
      const context = element.getContext("2d");
      let naturalWidth = image.naturalWidth;
      let naturalHeight = image.naturalHeight;
      if (naturalWidth > naturalHeight) {
        if (naturalWidth > _0xe331c8) {
          naturalHeight *= _0xe331c8 / naturalWidth;
          naturalWidth = _0xe331c8;
        }
      } else if (naturalHeight > _0x54fab0) {
        naturalWidth *= _0x54fab0 / naturalHeight;
        naturalHeight = _0x54fab0;
      }
      element.width = naturalWidth;
      element.height = naturalHeight;
      context.drawImage(image, 0, 0, naturalWidth, naturalHeight);
      const _0x578380 = element.toDataURL(THUMBNAIL.format, THUMBNAIL.quality);
      element.width = 0;
      element.height = 0;
      _0x48ee0a(_0x578380);
    };
    image.onerror = () => {
      _0x48ee0a("");
    };
    image.src = _0x488d2c;
  });
}
export async function compressImage(_0x36efe9, _0x363d69 = IMAGE_COMPRESSION.maxDimension, _0x1b0dbe = IMAGE_COMPRESSION.quality) {
  return new Promise((_0x560bf8, _0x137536) => {
    const image = new Image();
    let _0x58fdb5 = "";
    let canvas_ef6d63;
    const _0x59fa60 = (_0x270176, _0x194d0d) => {
      image.onload = null;
      image.onerror = null;
      if (_0x58fdb5) {
        URL.revokeObjectURL(_0x58fdb5);
      }
      _0x58fdb5 = "";
      if (canvas_ef6d63) {
        canvas_ef6d63.width = 0;
        canvas_ef6d63.height = 0;
      }
      if (_0x270176) {
        _0x137536(_0x270176);
      } else {
        _0x560bf8(_0x194d0d);
      }
    };
    image.crossOrigin = "Anonymous";
    image.onload = () => {
      try {
        let {
          width: width,
          height: height
        } = image;
        if (width > _0x363d69 || height > _0x363d69) {
          if (width > height) {
            height = Math.round(height * _0x363d69 / width);
            width = _0x363d69;
          } else {
            width = Math.round(width * _0x363d69 / height);
            height = _0x363d69;
          }
        }
        canvas_ef6d63 = document.createElement("canvas");
        canvas_ef6d63.width = width;
        canvas_ef6d63.height = height;
        const context = canvas_ef6d63.getContext("2d");
        context.drawImage(image, 0, 0, width, height);
        canvas_ef6d63.toBlob(_0xdb58ca => {
          if (_0xdb58ca) {
            _0x59fa60(null, _0xdb58ca);
          } else {
            _0x59fa60(new Error("Canvas toBlob failed"));
          }
        }, IMAGE_COMPRESSION.format, _0x1b0dbe);
      } catch (error_3c31f0) {
        _0x59fa60(error_3c31f0);
      }
    };
    image.onerror = _0x46d02d => {
      console.warn("[imageUtils.js] 跨域或加载失败，跳过本地压缩", _0x46d02d);
      _0x59fa60(_0x46d02d);
    };
    fetchRemoteBlob(_0x36efe9).then(_0x37cd37 => {
      _0x58fdb5 = URL.createObjectURL(_0x37cd37);
      image.src = _0x58fdb5;
    }).catch(_0x3d5ff4 => {
      image.src = _0x36efe9;
    });
  });
}
