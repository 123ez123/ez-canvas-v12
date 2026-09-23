export const RUNNINGHUB_MEDIA_UPLOAD_API_KEY_MISSING = "RUNNINGHUB_MEDIA_UPLOAD_API_KEY_MISSING";
export const RUNNINGHUB_MEDIA_UPLOAD_API_KEY_MISSING_MESSAGE = "需要配置 RunningHub API Key 用于上传视频/音频";
export function createRunningHubMediaUploadApiKeyMissingError(_0x57b4d7 = "") {
  const error = new Error(RUNNINGHUB_MEDIA_UPLOAD_API_KEY_MISSING_MESSAGE);
  error.name = "RunningHubMediaUploadApiKeyMissingError";
  error.code = RUNNINGHUB_MEDIA_UPLOAD_API_KEY_MISSING;
  error.provider = "runninghub";
  error.kind = _0x57b4d7;
  error.retryable = false;
  return error;
}
export function isRunningHubMediaUploadApiKeyMissingError(_0x148270) {
  return String(_0x148270?.code || "") === RUNNINGHUB_MEDIA_UPLOAD_API_KEY_MISSING;
}
