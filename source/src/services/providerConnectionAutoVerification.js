import { getApiConfigSnapshot, getProviderConfig, saveApiConfigToServer } from "../../api/configApi.js";
import { testProviderConnection } from "../../api/providerConnectionTestApi.js";
import { mergeCurrentProviderConnectionResults, shouldPersistProviderConnectionResult } from "./providerConnectionVerification.js";
const AUTO_VERIFICATION_REQUESTS = new Map();
function normalizeText(_0x1185ce) {
  return String(_0x1185ce || "").trim();
}
function getVerificationRequestKey(_0x592d14 = {}) {
  const _0x20bbda = normalizeText(_0x592d14.configProviderId || _0x592d14.providerId).toLowerCase();
  const text = normalizeText(_0x592d14.authorizationCapability || _0x592d14.connectionCapability);
  if (text) {
    return _0x20bbda + ":" + text;
  } else {
    return _0x20bbda;
  }
}
function getProviderTestOptions(_0x3a7155 = {}) {
  const _0x27289c = normalizeText(_0x3a7155.connectionCapability).toLowerCase();
  if (normalizeText(_0x3a7155.configProviderId || _0x3a7155.providerId).toLowerCase() === "comfyui" && ["local", "cloud"].includes(_0x27289c)) {
    return {
      target: _0x27289c
    };
  }
  const text = normalizeText(_0x3a7155.authorizationCapability);
  if (!text) {
    return {};
  }
  return {
    probeCapabilities: [text],
    requiredCapabilities: [text]
  };
}
export function getProviderConnectionFailureDetail(_0x1c2d09 = {}) {
  return normalizeText(_0x1c2d09.suggestion || _0x1c2d09.summary || _0x1c2d09.error || _0x1c2d09.detail || "API 连接验证未通过");
}
export async function verifyProviderConnectionOnce(_0x495b05 = {}, _0x26a0e7 = {}) {
  const getProviderConfig2 = _0x26a0e7.getProviderConfig || getProviderConfig;
  const getApiConfigSnapshot2 = _0x26a0e7.getApiConfigSnapshot || getApiConfigSnapshot;
  const testProviderConnection2 = _0x26a0e7.testProviderConnection || testProviderConnection;
  const saveApiConfigToServer2 = _0x26a0e7.saveApiConfigToServer || saveApiConfigToServer;
  const _0x4e5d61 = normalizeText(_0x495b05.configProviderId || _0x495b05.providerId).toLowerCase();
  if (!_0x4e5d61) {
    return {
      ok: false,
      error: "无法确定需要验证的 API 服务"
    };
  }
  const providerConfig2 = getProviderConfig2(_0x4e5d61) || {};
  const _0x5db9a6 = await testProviderConnection2(_0x4e5d61, providerConfig2, getProviderTestOptions(_0x495b05));
  if (!shouldPersistProviderConnectionResult(_0x4e5d61, _0x5db9a6)) {
    return _0x5db9a6;
  }
  const apiConfigSnapshot2 = getApiConfigSnapshot2();
  const _0x2c3dc2 = mergeCurrentProviderConnectionResults(apiConfigSnapshot2, {
    providers: {
      [_0x4e5d61]: providerConfig2
    }
  }, [_0x4e5d61], new Map(), {
    connectionCapabilities: {
      [_0x4e5d61]: normalizeText(_0x495b05.connectionCapability).toLowerCase()
    },
    providerResults: {
      [_0x4e5d61]: _0x5db9a6
    }
  });
  if (_0x2c3dc2.staleProviderIds.length > 0) {
    return {
      ok: false,
      stale: true,
      label: _0x5db9a6?.label || _0x4e5d61,
      error: "连接配置已变更，请重新验证"
    };
  }
  await saveApiConfigToServer2(_0x2c3dc2.config);
  return _0x5db9a6;
}
export function autoVerifyProviderConnection(_0x38a05b = {}) {
  const verificationRequestKey = getVerificationRequestKey(_0x38a05b);
  if (!verificationRequestKey) {
    return Promise.resolve({
      ok: false,
      error: "无法确定需要验证的 API 服务"
    });
  }
  const _0x3596c7 = AUTO_VERIFICATION_REQUESTS.get(verificationRequestKey);
  if (_0x3596c7) {
    return _0x3596c7;
  }
  const _0x58ed89 = verifyProviderConnectionOnce(_0x38a05b).finally(() => {
    if (AUTO_VERIFICATION_REQUESTS.get(verificationRequestKey) === _0x58ed89) {
      AUTO_VERIFICATION_REQUESTS.delete(verificationRequestKey);
    }
  });
  AUTO_VERIFICATION_REQUESTS.set(verificationRequestKey, _0x58ed89);
  return _0x58ed89;
}
