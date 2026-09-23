import { buildCanvasMcpTools, canExposeCanvasCommand, describeCanvasMcpModels, sanitizeMcpResult } from "./canvasMcpTools.js";
export function createCanvasMcpSession({
  request: _0x165eec,
  registry: _0x12b311,
  execute: _0x3e0701,
  getBinding: _0x1f61ee,
  listModels: _0x51116e,
  onChange = () => {},
  owner = crypto.randomUUID()
}) {
  let _0x56c9b7 = null;
  let _0x3985ac = null;
  let _0xa700a6 = 0;
  let _0x57d4da = false;
  let _0xe2696 = Promise.resolve();
  const _0x424a19 = _0x3c8264 => !_0x57d4da && _0x56c9b7 === _0x3c8264 && _0x3c8264.binding === _0x1f61ee();
  async function _0x58a754(_0x32f198 = "") {
    _0xa700a6 += 1;
    const _0x21c519 = _0x56c9b7;
    _0x56c9b7 = null;
    _0x3985ac = null;
    _0x21c519?.controller.abort();
    onChange({
      enabled: false,
      reason: _0x32f198
    });
    if (_0x21c519) {
      try {
        await _0x165eec({
          action: "disable",
          owner: owner,
          sessionId: _0x21c519.id
        });
      } catch {}
    }
  }
  async function _0x5771ad(_0x51c2fe, _0x5d5ca9) {
    let _0x44ad07;
    if (!_0x424a19(_0x51c2fe)) {
      return;
    }
    try {
      if (_0x5d5ca9.name === "canvas_models") {
        _0x44ad07 = {
          ok: true,
          result: describeCanvasMcpModels(_0x51116e(), _0x5d5ca9.arguments)
        };
      } else {
        const _0x3c52dc = _0x51c2fe.commandIds.get(_0x5d5ca9.name);
        const _0x718bef = _0x12b311.list().find(_0x234108 => _0x234108.id === _0x3c52dc);
        if (!_0x718bef || !canExposeCanvasCommand(_0x718bef, _0x51c2fe)) {
          throw new Error("Unauthorized canvas command");
        }
        _0x44ad07 = await _0x3e0701(_0x3c52dc, _0x5d5ca9.arguments);
      }
      _0x44ad07 = sanitizeMcpResult(_0x44ad07);
      if (JSON.stringify(_0x44ad07).length > 250000) {
        _0x44ad07 = {
          ok: false,
          errorCode: "RESULT_TOO_LARGE",
          message: "Operation may have succeeded. Inspect individual node summaries instead of resubmitting."
        };
      }
    } catch (error_30077b) {
      _0x44ad07 = {
        ok: false,
        errorCode: "CANVAS_COMMAND_FAILED",
        message: error_30077b.message || String(error_30077b)
      };
    }
    if (!_0x424a19(_0x51c2fe)) {
      return;
    }
    for (let _0x3fbd07 = 0; _0x3fbd07 < 2; _0x3fbd07 += 1) {
      try {
        await _0x165eec({
          action: "complete",
          owner: owner,
          sessionId: _0x51c2fe.id,
          requestId: _0x5d5ca9.requestId,
          result: _0x44ad07
        }, _0x51c2fe.controller.signal);
        return;
      } catch (error_36951e) {
        if (!_0x424a19(_0x51c2fe)) {
          return;
        }
        if (_0x3fbd07 === 1) {
          await _0x58a754(error_36951e.message);
        }
      }
    }
  }
  async function _0x12f3f9(_0x4c4cbb) {
    while (_0x424a19(_0x4c4cbb)) {
      try {
        const _0x1aedec = await _0x165eec({
          action: "poll",
          owner: owner,
          sessionId: _0x4c4cbb.id,
          binding: _0x4c4cbb.binding
        }, _0x4c4cbb.controller.signal);
        if (!_0x424a19(_0x4c4cbb)) {
          break;
        }
        if (!_0x1aedec.request) {
          continue;
        }
        const request = _0x1aedec.request;
        const _0x18531a = _0x4c4cbb.tools.find(_0x4ee8ea => _0x4ee8ea.name === request.name);
        if (_0x18531a?.annotations?.readOnlyHint || _0x4c4cbb.commandIds.get(request.name) === "generation.cancel") {
          _0x5771ad(_0x4c4cbb, request);
        } else {
          _0xe2696 = _0xe2696.then(() => _0x5771ad(_0x4c4cbb, request));
        }
      } catch (error_16dec1) {
        if (_0x56c9b7 === _0x4c4cbb) {
          await _0x58a754(error_16dec1.message);
        }
        return;
      }
    }
    if (_0x56c9b7 === _0x4c4cbb) {
      await _0x58a754("canvasChanged");
    }
  }
  return {
    async enable({
      allowGeneration = false
    } = {}) {
      await _0x58a754();
      if (_0x57d4da) {
        return null;
      }
      const _0x1fd9f1 = _0xa700a6;
      const _0xab97de = _0x1f61ee();
      if (!_0xab97de) {
        throw new Error("Open a canvas before connecting");
      }
      const canvasMcpTools = buildCanvasMcpTools(_0x12b311, {
        allowGeneration: allowGeneration
      });
      _0x3985ac = _0xab97de;
      let _0x106ab4;
      try {
        _0x106ab4 = await _0x165eec({
          action: "enable",
          owner: owner,
          binding: _0xab97de,
          tools: canvasMcpTools.tools,
          allowGeneration: allowGeneration
        });
      } finally {
        if (_0x1fd9f1 === _0xa700a6) {
          _0x3985ac = null;
        }
      }
      if (_0x57d4da || _0x1fd9f1 !== _0xa700a6 || _0xab97de !== _0x1f61ee()) {
        await _0x165eec({
          action: "disable",
          owner: owner,
          sessionId: _0x106ab4.id
        });
        return null;
      }
      _0x56c9b7 = {
        ..._0x106ab4,
        ...canvasMcpTools,
        controller: new AbortController()
      };
      _0xe2696 = Promise.resolve();
      onChange({
        enabled: true,
        url: _0x106ab4.url,
        token: _0x106ab4.token,
        binding: _0xab97de,
        toolCount: canvasMcpTools.tools.length + 1
      });
      _0x12f3f9(_0x56c9b7);
      return _0x106ab4;
    },
    disable: _0x58a754,
    checkBinding() {
      if (_0x56c9b7 && !_0x424a19(_0x56c9b7) || _0x3985ac && _0x3985ac !== _0x1f61ee()) {
        _0x58a754("canvasChanged");
      }
    },
    async destroy() {
      _0x57d4da = true;
      await _0x58a754();
    }
  };
}
