import { ApiError, ErrorType } from "../ApiError.js";
const GRSAI_OFFICIAL_CODES = {
  0: null,
  "-22": {
    type: ErrorType.TASK_FAILED,
    message: "任务不存在",
    retryable: false
  }
};
const GRSAI_HTTP_STATUS_MAP = {
  400: {
    type: ErrorType.INVALID_PARAMS,
    message: "请求参数错误",
    retryable: false
  },
  401: {
    type: ErrorType.AUTH_ERROR,
    message: "API Key 无效或已过期",
    retryable: false
  },
  403: {
    type: ErrorType.FORBIDDEN,
    message: "没有访问权限",
    retryable: false
  },
  404: {
    type: ErrorType.MODEL_UNAVAILABLE,
    message: "模型或任务不存在",
    retryable: false
  },
  429: {
    type: ErrorType.RATE_LIMIT,
    message: "请求过于频繁，请稍后重试",
    retryable: true
  },
  500: {
    type: ErrorType.SERVER_ERROR,
    message: "服务器内部错误，请稍后重试",
    retryable: true
  },
  502: {
    type: ErrorType.SERVICE_UNAVAILABLE,
    message: "网关错误，请稍后重试",
    retryable: true
  },
  503: {
    type: ErrorType.SERVICE_UNAVAILABLE,
    message: "服务暂时不可用，请稍后重试",
    retryable: true
  }
};
function extractErrorCode(_0x1ee832, _0x44f624) {
  if (_0x1ee832?.code !== undefined && _0x1ee832?.code !== 0) {
    return _0x1ee832.code;
  }
  if (_0x44f624 >= 400) {
    return _0x44f624;
  }
  return null;
}
function extractErrorMessage(_0x267e17) {
  return _0x267e17?.msg || _0x267e17?.message || _0x267e17?.error || _0x267e17?.errorMessage || "";
}
export function parseError(_0x3099fa, _0x14222e) {
  if (!_0x3099fa) {
    return null;
  }
  const errorCode = extractErrorCode(_0x3099fa, _0x14222e);
  const errorMessage = extractErrorMessage(_0x3099fa);
  const _0x3206db = String(errorMessage).toUpperCase();
  if (errorCode === 0 || errorCode === "0") {
    return null;
  }
  if (GRSAI_OFFICIAL_CODES[errorCode]) {
    const _0x1202a4 = GRSAI_OFFICIAL_CODES[errorCode];
    return new ApiError({
      type: _0x1202a4.type,
      provider: "grsai",
      code: errorCode,
      message: errorMessage || _0x1202a4.message,
      status: _0x14222e,
      retryable: _0x1202a4.retryable
    });
  }
  if (GRSAI_HTTP_STATUS_MAP[_0x14222e]) {
    const _0x5845af = GRSAI_HTTP_STATUS_MAP[_0x14222e];
    return new ApiError({
      type: _0x5845af.type,
      provider: "grsai",
      code: errorCode || _0x14222e,
      message: errorMessage || _0x5845af.message,
      status: _0x14222e,
      retryable: _0x5845af.retryable
    });
  }
  if (_0x3206db.includes("BALANCE") || _0x3206db.includes("余额")) {
    return ApiError.insufficientBalance("grsai", errorCode);
  }
  if (_0x3206db.includes("AUTH") || _0x3206db.includes("API_KEY") || _0x3206db.includes("KEY")) {
    return ApiError.authError("grsai", errorCode, errorMessage);
  }
  if (_0x3206db.includes("RATE") || _0x3206db.includes("LIMIT") || _0x3206db.includes("频繁")) {
    return ApiError.rateLimit("grsai", errorCode);
  }
  if (_0x3206db.includes("CONTENT") || _0x3206db.includes("FILTER") || _0x3206db.includes("审核")) {
    return ApiError.contentFiltered("grsai", errorMessage);
  }
  if (_0x3206db.includes("NOT_FOUND") || _0x3206db.includes("不存在") || errorCode === -22) {
    return new ApiError({
      type: ErrorType.TASK_FAILED,
      provider: "grsai",
      code: errorCode,
      message: errorMessage || "任务不存在",
      status: _0x14222e,
      retryable: false
    });
  }
  if (_0x14222e >= 400) {
    return ApiError.fromHttpStatus(_0x14222e, "grsai", errorMessage);
  }
  if (errorCode !== null && errorCode !== undefined) {
    return new ApiError({
      type: ErrorType.UNKNOWN,
      provider: "grsai",
      code: errorCode,
      message: errorMessage || "未知错误 (code: " + errorCode + ")",
      status: _0x14222e,
      retryable: false
    });
  }
  return null;
}
export function parseTaskError(response_1abe7d) {
  if (!response_1abe7d) {
    return null;
  }
  const _0x4802d5 = String(response_1abe7d.status || response_1abe7d?.data?.status || "").toLowerCase();
  const _0x54b751 = Array.isArray(response_1abe7d?.results) && response_1abe7d.results.length > 0 ? response_1abe7d.results[0] : null;
  const error = response_1abe7d.error || response_1abe7d.errorMessage || response_1abe7d.message || response_1abe7d.failure_reason || response_1abe7d?.data?.error || response_1abe7d?.data?.errorMessage || response_1abe7d?.data?.message || response_1abe7d?.data?.failure_reason || _0x54b751?.error || _0x54b751?.errorMessage || _0x54b751?.message || "";
  const _0x4d0a06 = String(error || "");
  const _0x2e5972 = _0x4d0a06.toUpperCase();
  const _0x10ad8b = _0x2e5972.includes("SENSITIVE") || _0x2e5972.includes("FLAGGED") || _0x2e5972.includes("CONTENT") || _0x2e5972.includes("FILTER") || _0x2e5972.includes("VIOLATION") || _0x4d0a06.includes("违规") || _0x4d0a06.includes("敏感") || _0x4d0a06.includes("审核");
  if (_0x10ad8b) {
    return ApiError.contentFiltered("grsai", _0x4d0a06 || "输入或输出触发内容风控");
  }
  if (_0x4802d5 === "failed" || _0x4802d5 === "error") {
    return ApiError.taskFailed("grsai", _0x4d0a06 || "未知错误");
  }
  const code = response_1abe7d?.code ?? response_1abe7d?.data?.code;
  if (String(code) === "-22") {
    return ApiError.taskFailed("grsai", _0x4d0a06 || "任务不存在");
  }
  return null;
}
export default {
  parseError: parseError,
  parseTaskError: parseTaskError
};
