import { compactAgentExternalInformationForPrompt, createAgentExternalInformationRequests } from "./agentExternalInformation.js";
export function createAgentExternalInformationRuntime({
  toolRegistry: _0x9131ac,
  sessionStore: _0x1c2f3e
} = {}) {
  function _0x4f2f94(response_5a6aa0 = {}) {
    _0x1c2f3e?.recordTrace?.(response_5a6aa0);
    _0x1c2f3e?.recordRunEvent?.({
      runId: _0x1c2f3e?.getCurrentRun?.()?.id || "",
      type: response_5a6aa0.type,
      status: response_5a6aa0.status,
      commandId: response_5a6aa0.toolId,
      ok: response_5a6aa0.ok,
      errorCode: response_5a6aa0.errorCode,
      message: response_5a6aa0.message
    });
  }
  async function _0x4a70a7({
    message: _0x12c88a,
    documentFiles = [],
    signal = null
  } = {}) {
    const agentExternalInformationRequests = createAgentExternalInformationRequests({
      message: _0x12c88a,
      documentFiles: documentFiles
    });
    if (!agentExternalInformationRequests) {
      return null;
    }
    const _0x23c418 = [...new Set(agentExternalInformationRequests.requests.map(_0x43c555 => _0x43c555.toolId))];
    const _0x266e06 = _0x23c418.length === 1 ? _0x23c418[0] : "external-information.batch";
    _0x4f2f94({
      type: "external_tool.selected",
      status: "running",
      toolId: _0x266e06,
      toolIds: _0x23c418,
      sourceCount: agentExternalInformationRequests.requests.length
    });
    const _0x409fe0 = _0x23c418.find(_0x8e89e5 => !_0x9131ac?.has?.(_0x8e89e5));
    if (_0x409fe0) {
      const error = new Error("当前运行环境不支持读取该外部信息。");
      error.code = "EXTERNAL_TOOL_UNAVAILABLE";
      _0x4f2f94({
        type: "external_tool.completed",
        status: "failed",
        toolId: _0x409fe0,
        ok: false,
        errorCode: error.code,
        message: error.message
      });
      throw error;
    }
    const _0x1c582e = await Promise.all(agentExternalInformationRequests.requests.map(_0x19f88d => _0x9131ac.execute({
      toolId: _0x19f88d.toolId,
      args: _0x19f88d.args,
      signal: signal
    })));
    const response_e401b1 = _0x1c582e.find(response_5d45f0 => response_5d45f0.ok !== true);
    if (response_e401b1) {
      const error = new Error(response_e401b1.message || "外部信息读取失败。");
      error.code = response_e401b1.errorCode || "EXTERNAL_INFORMATION_READ_FAILED";
      _0x4f2f94({
        type: "external_tool.completed",
        status: response_e401b1.status || "failed",
        toolId: response_e401b1.toolId || _0x266e06,
        ok: false,
        errorCode: error.code,
        message: error.message
      });
      throw error;
    }
    const _0x370c65 = _0x1c582e.map((_0x3616c2, _0x34900e) => {
      const result = _0x3616c2.result || {};
      const source = result.source || result;
      return {
        ...source,
        sourceId: agentExternalInformationRequests.requests[_0x34900e].sourceKind + "-" + (_0x34900e + 1),
        toolId: agentExternalInformationRequests.requests[_0x34900e].toolId,
        ...(agentExternalInformationRequests.requests[_0x34900e].sourceKind === "url" ? {
          requestedUrl: agentExternalInformationRequests.requests[_0x34900e].args.url
        } : {})
      };
    });
    const _0x23f08d = {
      reason: agentExternalInformationRequests.reason,
      sources: compactAgentExternalInformationForPrompt({
        sources: _0x370c65
      })
    };
    _0x4f2f94({
      type: "external_tool.completed",
      status: "success",
      toolId: _0x266e06,
      toolIds: _0x23c418,
      ok: true,
      sourceCount: _0x23f08d.sources.length
    });
    return _0x23f08d;
  }
  return {
    prepare: _0x4a70a7
  };
}
