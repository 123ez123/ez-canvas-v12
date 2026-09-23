export const IMAGE_INPUT_UPLOAD_QUALITY_STORAGE_KEY = "v2-image-input-upload-quality";
export const IMAGE_INPUT_UPLOAD_QUALITY_MODES = Object.freeze({
  STANDARD: "standard",
  HIGH_FIDELITY: "high-fidelity",
  ORIGINAL_FIRST: "original-first"
});
export const DEFAULT_IMAGE_INPUT_UPLOAD_QUALITY_MODE = IMAGE_INPUT_UPLOAD_QUALITY_MODES.HIGH_FIDELITY;
const VALID_IMAGE_INPUT_UPLOAD_QUALITY_MODES = new Set(Object.values(IMAGE_INPUT_UPLOAD_QUALITY_MODES));
export function normalizeImageInputUploadQualityMode(_0x27d1fa) {
  const _0x4be7a1 = String(_0x27d1fa || "").trim();
  if (VALID_IMAGE_INPUT_UPLOAD_QUALITY_MODES.has(_0x4be7a1)) {
    return _0x4be7a1;
  } else {
    return DEFAULT_IMAGE_INPUT_UPLOAD_QUALITY_MODE;
  }
}
export function getImageInputUploadQualityMode() {
  try {
    return normalizeImageInputUploadQualityMode(globalThis.localStorage?.getItem(IMAGE_INPUT_UPLOAD_QUALITY_STORAGE_KEY));
  } catch {
    return DEFAULT_IMAGE_INPUT_UPLOAD_QUALITY_MODE;
  }
}
export function setImageInputUploadQualityMode(_0x579962) {
  const imageInputUploadQualityMode = normalizeImageInputUploadQualityMode(_0x579962);
  try {
    globalThis.localStorage?.setItem(IMAGE_INPUT_UPLOAD_QUALITY_STORAGE_KEY, imageInputUploadQualityMode);
  } catch {}
  return imageInputUploadQualityMode;
}
export function getImageInputUploadQualityOptions(_0x457a49) {
  const imageInputUploadQualityMode = normalizeImageInputUploadQualityMode(_0x457a49);
  if (imageInputUploadQualityMode === IMAGE_INPUT_UPLOAD_QUALITY_MODES.HIGH_FIDELITY) {
    return {
      imageInputUploadQualityMode: imageInputUploadQualityMode,
      compress: true,
      maxDim: 4096,
      quality: 0.95,
      fallbackCompressOnError: false
    };
  }
  if (imageInputUploadQualityMode === IMAGE_INPUT_UPLOAD_QUALITY_MODES.ORIGINAL_FIRST) {
    return {
      imageInputUploadQualityMode: imageInputUploadQualityMode,
      compress: false,
      maxDim: 0,
      quality: 1,
      fallbackCompressOnError: true,
      fallbackMaxDim: 2048,
      fallbackQuality: 0.9
    };
  }
  return {
    imageInputUploadQualityMode: IMAGE_INPUT_UPLOAD_QUALITY_MODES.STANDARD,
    compress: true,
    maxDim: 2048,
    quality: 0.9,
    fallbackCompressOnError: false
  };
}
export function resolveImageInputUploadQualityOptions(_0x21bd41 = {}) {
  const imageInputUploadQualityMode = normalizeImageInputUploadQualityMode(_0x21bd41.imageInputUploadQualityMode || getImageInputUploadQualityMode());
  return {
    ..._0x21bd41,
    ...getImageInputUploadQualityOptions(imageInputUploadQualityMode),
    applyInputQualityProfile: true
  };
}
