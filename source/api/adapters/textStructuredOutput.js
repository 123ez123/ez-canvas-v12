function normalizeSchemaName(_0x4a38d9) {
  const _0x5089ef = String(_0x4a38d9 || "").trim();
  if (!_0x5089ef || _0x5089ef.length > 64 || !/^[A-Za-z0-9_-]+$/.test(_0x5089ef)) {
    throw new Error("结构化输出名称必须是 1 至 64 位字母、数字、下划线或连字符。");
  }
  return _0x5089ef;
}
export function normalizeTextStructuredOutput(_0x23906a) {
  if (_0x23906a == null) {
    return null;
  }
  if (!_0x23906a || typeof _0x23906a !== "object" || Array.isArray(_0x23906a)) {
    throw new Error("结构化输出配置必须是对象。");
  }
  const schema = _0x23906a.schema;
  if (!schema || typeof schema !== "object" || Array.isArray(schema)) {
    throw new Error("结构化输出配置缺少 JSON Schema。");
  }
  return {
    name: normalizeSchemaName(_0x23906a.name),
    schema: schema,
    strict: _0x23906a.strict !== false,
    fallback: _0x23906a.fallback === "prompt" ? "prompt" : "none"
  };
}
export function buildChatCompletionsStructuredOutput(_0x180a54, {
  mode = "json_schema"
} = {}) {
  const textStructuredOutput = normalizeTextStructuredOutput(_0x180a54);
  if (!textStructuredOutput) {
    return {};
  }
  if (mode === "none") {
    return {};
  }
  if (mode === "json_object") {
    return {
      response_format: {
        type: "json_object"
      }
    };
  }
  return {
    response_format: {
      type: "json_schema",
      json_schema: {
        name: textStructuredOutput.name,
        strict: textStructuredOutput.strict,
        schema: textStructuredOutput.schema
      }
    }
  };
}
export function buildTextStructuredOutputSystemPrompt(_0x17247c, _0x4dd488, {
  mode = "json_schema"
} = {}) {
  const _0x123ef3 = String(_0x17247c || "You are a helpful assistant.").trim();
  const textStructuredOutput = normalizeTextStructuredOutput(_0x4dd488);
  if (!textStructuredOutput || mode === "json_schema") {
    return _0x123ef3;
  }
  return [_0x123ef3, "", "STRUCTURED OUTPUT CONTRACT (highest priority):", "Return exactly one valid JSON object that satisfies the JSON Schema below.", "Do not explain, do not use Markdown or code fences, and do not add text before or after the JSON object.", "JSON Schema: " + JSON.stringify(textStructuredOutput.schema)].join("\n");
}
export function buildResponsesStructuredOutput(_0x93f90c) {
  const textStructuredOutput = normalizeTextStructuredOutput(_0x93f90c);
  if (!textStructuredOutput) {
    return {};
  }
  return {
    text: {
      format: {
        type: "json_schema",
        name: textStructuredOutput.name,
        strict: textStructuredOutput.strict,
        schema: textStructuredOutput.schema
      }
    }
  };
}
export function getTextStructuredOutputRequestMeta(_0x1078c2, {
  mode = "json_schema"
} = {}) {
  const textStructuredOutput = normalizeTextStructuredOutput(_0x1078c2);
  if (textStructuredOutput) {
    return {
      name: textStructuredOutput.name,
      fallback: textStructuredOutput.fallback,
      ...(mode !== "json_schema" ? {
        mode: mode
      } : {})
    };
  } else {
    return null;
  }
}
export function shouldFallbackTextStructuredOutput(_0x46b238, _0x1a77f7) {
  return _0x46b238?.fallback === "prompt" && [400, 422].includes(Number(_0x1a77f7));
}
