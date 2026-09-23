import * as PpioErrorParser from "./parsers/PpioErrorParser.js";
import * as ApimartErrorParser from "./parsers/ApimartErrorParser.js";
import * as RunningHubErrorParser from "./parsers/RunningHubErrorParser.js";
import * as RunningHubModelErrorParser from "./parsers/RunningHubModelErrorParser.js";
import * as GrsaiErrorParser from "./parsers/GrsaiErrorParser.js";
import * as AgnesErrorParser from "./parsers/AgnesErrorParser.js";
import * as ComfyUiErrorParser from "./parsers/ComfyUiErrorParser.js";
import * as VolcengineSpeechErrorParser from "./parsers/VolcengineSpeechErrorParser.js";
import * as VolcengineErrorParser from "./parsers/VolcengineErrorParser.js";
import { ApiError, ErrorType } from "./ApiError.js";
const PARSERS = {
  ppio: PpioErrorParser,
  apimart: ApimartErrorParser,
  runninghub: RunningHubModelErrorParser,
  runninghubwf: RunningHubErrorParser,
  grsai: GrsaiErrorParser,
  agnes: AgnesErrorParser,
  comfyui: ComfyUiErrorParser,
  "volcengine-speech": VolcengineSpeechErrorParser,
  volcengine: VolcengineErrorParser,
  "ppio/gemini": PpioErrorParser,
  "runninghub-model": RunningHubModelErrorParser
};
function getParser(_0x1019f3) {
  if (!_0x1019f3) {
    return null;
  }
  const _0x2d862e = _0x1019f3.toLowerCase().trim();
  return PARSERS[_0x2d862e] || null;
}
function isPlainObject(_0x162756) {
  return !!_0x162756 && typeof _0x162756 === "object" && !Array.isArray(_0x162756);
}
function stringifyErrorValue(_0x572a27) {
  if (_0x572a27 === undefined || _0x572a27 === null) {
    return "";
  }
  if (typeof _0x572a27 === "string") {
    return _0x572a27;
  }
  if (typeof _0x572a27 === "number" || typeof _0x572a27 === "boolean") {
    return String(_0x572a27);
  }
  if (isPlainObject(_0x572a27)) {
    const message = _0x572a27.message || _0x572a27.errorMessage || _0x572a27.error_message || _0x572a27.reason || _0x572a27.detail || _0x572a27.details || _0x572a27.msg;
    if (message !== undefined && message !== null && message !== _0x572a27) {
      const _0x41b25b = stringifyErrorValue(message);
      if (_0x41b25b) {
        return _0x41b25b;
      }
    }
    try {
      return JSON.stringify(_0x572a27);
    } catch {
      return "";
    }
  }
  return String(_0x572a27 || "");
}
function firstErrorText(..._0x46198a) {
  for (const _0x523818 of _0x46198a) {
    const _0xe26fef = stringifyErrorValue(_0x523818).trim();
    if (_0xe26fef) {
      return _0xe26fef;
    }
  }
  return "";
}
function preserveRawErrorContext(response_4bfbc4, _0x5f0375, _0x445a96) {
  if (!response_4bfbc4) {
    return response_4bfbc4;
  }
  if (response_4bfbc4.raw === undefined) {
    response_4bfbc4.raw = _0x5f0375;
  }
  const _0x40a672 = Number(_0x445a96);
  if (response_4bfbc4.status == null && _0x445a96 !== null && _0x445a96 !== undefined && _0x445a96 !== "" && Number.isFinite(_0x40a672)) {
    response_4bfbc4.status = _0x40a672;
  }
  return response_4bfbc4;
}
export function parseError(_0x3ec270, _0x40c856, _0xcc9f03) {
  const parser = getParser(_0x3ec270);
  if (parser?.parseError) {
    const error = parser.parseError(_0x40c856, _0xcc9f03);
    if (error) {
      return preserveRawErrorContext(error, _0x40c856, _0xcc9f03);
    }
    if (Number(_0xcc9f03) < 400) {
      return null;
    }
  }
  return preserveRawErrorContext(parseGenericError(_0x3ec270, _0x40c856, _0xcc9f03), _0x40c856, _0xcc9f03);
}
export function parseTaskError(_0x334e21, response_16115c) {
  const parser = getParser(_0x334e21);
  if (parser?.parseTaskError) {
    return parser.parseTaskError(response_16115c);
  }
  if (response_16115c) {
    const _0x12fd7c = (response_16115c.status || "").toLowerCase();
    if (_0x12fd7c === "failed" || _0x12fd7c === "error") {
      const _0x52f666 = firstErrorText(response_16115c.error, response_16115c.errorMessage, response_16115c.message, response_16115c.failure_reason, "未知错误");
      return ApiError.taskFailed(_0x334e21, _0x52f666);
    }
  }
  return null;
}
export function parseNetworkError(_0x435ad3, _0x50bd8d, _0x2eafaa) {
  const message = _0x50bd8d?.message || "";
  if (_0x50bd8d?.name === "AbortError" || message.includes("timeout") || message.includes("TIMEOUT")) {
    if (_0x435ad3 === "local") {
      return new ApiError({
        type: ErrorType.TIMEOUT,
        provider: _0x435ad3,
        message: "本地服务响应超时（" + (_0x2eafaa ? Math.round(_0x2eafaa / 1000) + "秒" : "未知") + "），请稍后重试；若持续超时，请重启应用后再试",
        raw: _0x50bd8d,
        retryable: true
      });
    }
    return ApiError.timeout(_0x435ad3, _0x2eafaa);
  }
  if (message.includes("DNS") || message.includes("ENOTFOUND") || message.includes("getaddrinfo")) {
    return new ApiError({
      type: ErrorType.DNS_ERROR,
      provider: _0x435ad3,
      message: "无法解析服务器地址，请检查网络配置",
      raw: _0x50bd8d,
      retryable: true
    });
  }
  if (message.includes("Failed to fetch") || message.includes("NETWORK") || message.includes("ECONNREFUSED") || message.includes("ECONNRESET")) {
    return new ApiError({
      type: ErrorType.NETWORK_ERROR,
      provider: _0x435ad3,
      message: _0x435ad3 === "local" ? "无法连接本地服务，请稍后重试；若持续失败，请重启应用后再试" : "网络连接失败，请检查网络或代理设置",
      raw: _0x50bd8d,
      retryable: true
    });
  }
  return ApiError.networkError(_0x435ad3, _0x50bd8d);
}
export function applyManifestErrorRules(response_458cf2, _0x5e1a5b, _0x53779c = {}) {
  if (!response_458cf2 || !Array.isArray(_0x5e1a5b) || _0x5e1a5b.length === 0) {
    return response_458cf2;
  }
  const _0x305bf2 = String(_0x53779c.phase || "any").trim().toLowerCase();
  const _0x5b9c13 = String(_0x53779c.provider || response_458cf2.provider || "unknown").trim();
  const _0x9007ab = Number(response_458cf2.status ?? response_458cf2.code);
  const _0x3dec4c = Number.isInteger(_0x9007ab) ? _0x9007ab : null;
  const _0x294c3c = firstErrorText(response_458cf2.message, response_458cf2.raw?.error?.message, response_458cf2.raw?.error, response_458cf2.raw?.message, response_458cf2.raw);
  const _0x21502a = _0x294c3c.toLocaleLowerCase();
  for (const _0x2e3dc8 of _0x5e1a5b) {
    if (!_0x2e3dc8 || typeof _0x2e3dc8 !== "object" || Array.isArray(_0x2e3dc8)) {
      continue;
    }
    const _0x5d1987 = String(_0x2e3dc8.phase || "any").trim().toLowerCase();
    if (_0x5d1987 !== "any" && _0x5d1987 !== _0x305bf2) {
      continue;
    }
    const _0x4ba856 = Array.isArray(_0x2e3dc8.httpStatuses) ? _0x2e3dc8.httpStatuses.map(Number).filter(Number.isInteger) : [];
    if (_0x4ba856.length > 0 && (_0x3dec4c === null || !_0x4ba856.includes(_0x3dec4c))) {
      continue;
    }
    const _0x9dcefc = Array.isArray(_0x2e3dc8.messageIncludesAny) ? _0x2e3dc8.messageIncludesAny.map(_0x3af0fd => String(_0x3af0fd || "").trim().toLocaleLowerCase()).filter(Boolean) : [];
    if (_0x9dcefc.length > 0 && !_0x9dcefc.some(_0x597ff3 => _0x21502a.includes(_0x597ff3))) {
      continue;
    }
    if (_0x4ba856.length === 0 && _0x9dcefc.length === 0) {
      continue;
    }
    const _0x4dca5a = String(_0x2e3dc8.userMessage || "").trim();
    const _0x242c3d = String(_0x2e3dc8.hint || "").trim();
    const message = _0x4dca5a || _0x294c3c || response_458cf2.message || "请求失败";
    const _0x2cab26 = _0x242c3d && !message.includes(_0x242c3d) ? message + "；" + _0x242c3d : message;
    const apiError = new ApiError({
      type: String(_0x2e3dc8.type || ErrorType.UNKNOWN).trim().toUpperCase(),
      provider: _0x5b9c13,
      code: response_458cf2.code,
      status: _0x3dec4c ?? response_458cf2.status,
      message: _0x2cab26,
      retryable: _0x2e3dc8.retryable === true,
      raw: response_458cf2.raw ?? response_458cf2
    });
    apiError.hint = _0x242c3d;
    apiError.manifestRuleMatched = true;
    return apiError;
  }
  return response_458cf2;
}
function parseGenericError(_0x5820af, _0x4bb2ce, _0x4fc567) {
  let _0xb99c8e = "";
  let _0x5d5661 = _0x4fc567 >= 400 ? _0x4fc567 : undefined;
  if (typeof _0x4bb2ce === "string") {
    _0xb99c8e = _0x4bb2ce;
  } else if (_0x4bb2ce && typeof _0x4bb2ce === "object") {
    _0xb99c8e = firstErrorText(_0x4bb2ce.error?.message, _0x4bb2ce.error, _0x4bb2ce.message, _0x4bb2ce.errorMessage, _0x4bb2ce.error_message, _0x4bb2ce.failure_reason, _0x4bb2ce.reason, _0x4bb2ce.detail, _0x4bb2ce.details, _0x4bb2ce.msg);
    _0x5d5661 = _0x4bb2ce.code || _0x4bb2ce.error?.code || _0x4bb2ce.errorCode || _0x4bb2ce.error_code || _0x5d5661;
  }
  const _0x3487e0 = String(_0xb99c8e).toUpperCase();
  if (_0x3487e0.includes("BALANCE") || _0x3487e0.includes("余额") || _0x3487e0.includes("QUOTA")) {
    return ApiError.insufficientBalance(_0x5820af, _0x5d5661);
  }
  if (_0x4fc567 === 429 || /\b(?:RATE[\s_-]*(?:LIMIT\w*|EXCEEDED)|TOO[\s_-]+MANY[\s_-]+REQUESTS|THROTTL(?:E|ED|ING))\b|请求过于频繁|限流/i.test(_0xb99c8e)) {
    return ApiError.rateLimit(_0x5820af, _0x5d5661);
  }
  if (_0x3487e0.includes("AUTH") || _0x3487e0.includes("KEY") || _0x4fc567 === 401) {
    return ApiError.authError(_0x5820af, _0x5d5661, _0xb99c8e);
  }
  if (_0x3487e0.includes("CONTENT") || _0x3487e0.includes("FILTER") || _0x3487e0.includes("SAFETY")) {
    return ApiError.contentFiltered(_0x5820af, _0xb99c8e);
  }
  if (_0x4fc567 >= 400) {
    return ApiError.fromHttpStatus(_0x4fc567, _0x5820af, _0xb99c8e);
  }
  return new ApiError({
    type: ErrorType.UNKNOWN,
    provider: _0x5820af,
    code: _0x5d5661,
    message: _0xb99c8e || "未知错误",
    status: _0x4fc567
  });
}
export function parseBatchErrors(_0x16d0e2, _0x3ba90a) {
  return _0x3ba90a.map((response_31981d, _0x28fb81) => {
    if (response_31981d.success) {
      return null;
    }
    const error = parseError(_0x16d0e2, response_31981d.error, response_31981d.status);
    error.batchIndex = _0x28fb81;
    return error;
  }).filter(Boolean);
}
export default {
  parseError: parseError,
  parseTaskError: parseTaskError,
  parseNetworkError: parseNetworkError,
  applyManifestErrorRules: applyManifestErrorRules,
  parseBatchErrors: parseBatchErrors
};
