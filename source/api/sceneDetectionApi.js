import { requester } from "./requester.js";
import { ensureConfig, getProviderConfig } from "./configApi.js";
import { ApiError, ErrorType, parseError, parseTaskError, parseNetworkError } from "./errors/index.js";
import { hasRunningHubWorkflowPollingTimedOut, resolveRunningHubWorkflowPollingPolicy } from "./runningHubWorkflowPollingPolicy.js";
const DETECTION_TIMEOUT = 300000;
export async function buildSceneDetectionRequest(_0x51778b) {
  await ensureConfig();
  const provider = _0x51778b.provider || "grsai";
  const providerConfig = getProviderConfig(provider);
  const _0x535016 = providerConfig.apiUrl.replace(/\/+$/, "");
  const apiKey = _0x51778b.apiKey || providerConfig.apiKey;
  if (!apiKey) {
    throw ApiError.authError(provider, null, "API Key 未配置（厂商：" + provider + "），无法发起场景检测请求");
  }
  if (provider === "grsai") {
    return {
      url: "/api/v2/proxy/image",
      headers: {
        "Content-Type": "application/json"
      },
      body: {
        apiUrl: _0x535016 + "/v1/video/scene-detection",
        apiKey: apiKey,
        videoUrl: _0x51778b.videoUrl,
        sensitivity: _0x51778b.sensitivity || 0.5
      }
    };
  }
  if (provider === "runninghubwf") {
    return {
      url: "/api/v2/runninghubwf/scene-detection",
      headers: {
        "Content-Type": "application/json"
      },
      body: {
        apiKey: apiKey,
        videoUrl: _0x51778b.videoUrl,
        sensitivity: _0x51778b.sensitivity || 0.5
      }
    };
  }
  throw new ApiError({
    type: "UNSUPPORTED_PROVIDER",
    provider: provider,
    message: "暂不支持厂商 " + provider + " 的场景检测",
    retryable: false
  });
}
async function pollSceneDetectionTask(_0x264280, _0x3913f6, _0x2875eb, _0x24a771 = {}) {
  const providerConfig = getProviderConfig(_0x3913f6);
  const _0x24ca17 = _0x3913f6 === "runninghubwf" ? resolveRunningHubWorkflowPollingPolicy(_0x24a771) : null;
  const pollIntervalMs = _0x24ca17?.pollIntervalMs ?? 2000;
  const pollTimeoutMs = _0x24ca17?.pollTimeoutMs ?? null;
  const maxPolls = _0x24ca17?.maxPolls ?? 300;
  const _0x3fc276 = Date.now();
  for (let _0x55bd40 = 0; _0x55bd40 < maxPolls; _0x55bd40++) {
    if (pollTimeoutMs !== null && hasRunningHubWorkflowPollingTimedOut(_0x3fc276, pollTimeoutMs)) {
      break;
    }
    if (pollIntervalMs > 0) {
      await new Promise(_0x48e9d1 => setTimeout(_0x48e9d1, pollIntervalMs));
    }
    if (pollTimeoutMs !== null && hasRunningHubWorkflowPollingTimedOut(_0x3fc276, pollTimeoutMs)) {
      break;
    }
    const _0x53f100 = _0x3913f6 === "runninghubwf" ? "/api/v2/runninghubwf/query" : providerConfig.apiUrl + "/v1/tasks/" + _0x264280;
    try {
      const _0x2698ba = await requester({
        url: _0x53f100,
        method: "POST",
        provider: _0x3913f6,
        timeout: 30000,
        headers: {
          "Content-Type": "application/json"
        },
        body: _0x3913f6 === "runninghubwf" ? JSON.stringify({
          apiKey: _0x2875eb,
          taskId: _0x264280
        }) : JSON.stringify({
          apiUrl: _0x53f100,
          apiKey: _0x2875eb
        })
      });
      const data = _0x2698ba.data || _0x2698ba;
      const error = parseError(_0x3913f6, data, 200);
      if (error) {
        throw error;
      }
      const _0x471dc5 = (data.status || "").toUpperCase();
      if (["COMPLETED", "SUCCEEDED", "SUCCESS"].includes(_0x471dc5)) {
        return data;
      }
    } catch (error_355fd4) {
      if (error_355fd4 instanceof ApiError) {
        if (error_355fd4.type === ErrorType.TASK_FAILED || error_355fd4.type === ErrorType.TASK_TIMEOUT || error_355fd4.type === ErrorType.AUTH_ERROR || error_355fd4.type === ErrorType.FORBIDDEN || error_355fd4.type === ErrorType.INVALID_PARAMS || error_355fd4.type === ErrorType.INSUFFICIENT_BALANCE) {
          throw error_355fd4;
        }
      }
    }
  }
  throw ApiError.taskTimeout(_0x3913f6);
}
function extractSceneChanges(_0x58b0b6) {
  if (_0x58b0b6.result?.sceneChanges) {
    return _0x58b0b6.result.sceneChanges;
  } else if (_0x58b0b6.data?.sceneChanges) {
    return _0x58b0b6.data.sceneChanges;
  } else if (_0x58b0b6.sceneChanges) {
    return _0x58b0b6.sceneChanges;
  }
  return [];
}
function processSceneDetectionResult(_0x58d525, _0x4240f9) {
  const sceneChanges = extractSceneChanges(_0x58d525);
  if (!Array.isArray(sceneChanges)) {
    const error = parseError(_0x4240f9, _0x58d525, 200);
    if (error) {
      throw error;
    }
    const taskError = parseTaskError(_0x4240f9, _0x58d525);
    if (taskError) {
      throw new ApiError({
        type: "TASK_FAILED",
        provider: _0x4240f9,
        message: taskError.getUserMessage(),
        retryable: false
      });
    }
    const error2 = _0x58d525.error || _0x58d525.errorMessage || _0x58d525.message || _0x58d525.failure_reason;
    if (error2) {
      throw new ApiError({
        type: "TASK_FAILED",
        provider: _0x4240f9,
        message: error2,
        retryable: false
      });
    }
    throw new ApiError({
      type: "PARSE_ERROR",
      provider: _0x4240f9,
      message: "无法从服务器响应中提取场景检测结果",
      raw: _0x58d525,
      retryable: false
    });
  }
  return {
    sceneChanges: sceneChanges,
    sceneCount: sceneChanges.length + 1
  };
}
export async function detectScenes(_0x5ba499, _0x1f6023) {
  const provider = _0x5ba499.provider || "grsai";
  const sceneDetectionRequest = await buildSceneDetectionRequest(_0x5ba499);
  let _0x1b1ab3;
  try {
    _0x1b1ab3 = await requester({
      url: sceneDetectionRequest.url,
      method: "POST",
      provider: provider,
      timeout: DETECTION_TIMEOUT,
      headers: sceneDetectionRequest.headers,
      body: JSON.stringify(sceneDetectionRequest.body)
    });
  } catch (error_1aff7a) {
    if (error_1aff7a instanceof ApiError) {
      throw error_1aff7a;
    }
    throw parseNetworkError(provider, error_1aff7a, DETECTION_TIMEOUT);
  }
  let _0x433dd3 = _0x1b1ab3;
  let _0xf5f5 = null;
  if (_0x433dd3.task_id || _0x433dd3.taskId) {
    const task_id = _0x433dd3.task_id || _0x433dd3.taskId;
    _0x1f6023?.onTaskId?.(String(task_id));
    const providerConfig = getProviderConfig(provider);
    const apiKey = _0x5ba499.apiKey || providerConfig.apiKey;
    const _0x12216c = await pollSceneDetectionTask(task_id, provider, apiKey, _0x1f6023);
    _0xf5f5 = processSceneDetectionResult(_0x12216c, provider);
  } else {
    _0xf5f5 = processSceneDetectionResult(_0x433dd3, provider);
  }
  return _0xf5f5;
}
