import { generateText } from "./aiTextApi.js";
import { buildAgentModelRequestParams } from "./agentModelRequestParams.js";
import { compactAgentContextDigestForPrompt, normalizeAgentContextDigest } from "../src/modules/agent/agentContextDigest.js";
import { compactAgentProjectMemoryForPrompt } from "../src/modules/agent/agentProjectMemory.js";
export const AGENT_CONTEXT_DIGEST_SYSTEM_PROMPT = ["You maintain a durable context digest for a creative canvas agent.", "Update the existing digest using only facts explicitly supported by the supplied messages.", "Preserve still-valid goals, constraints, decisions, completed work, and pending work.", "For stories, preserve established characters, relationships, setting and viewpoint in constraints; plot developments and chosen branches in decisions; unresolved clues and the latest scene ending in pending. Treat fiction as story context, not real-world facts or completed canvas actions. Never invent events from omitted text.", "When newer instructions supersede older ones, keep only the newest decision.", "Do not invent completion, tool results, preferences, or requirements.", "Project memory is separate stable user-approved context. Use it to interpret references, but do not copy it into the conversation digest unless new messages explicitly change the current task.", "Return one strict JSON object and no Markdown."].join("\n");
function createStructuredOutput() {
  const _0x4bb932 = {
    type: "array",
    maxItems: 10,
    items: {
      type: "string"
    }
  };
  return {
    name: "agent_context_digest",
    fallback: "prompt",
    schema: {
      type: "object",
      additionalProperties: false,
      required: ["goal", "constraints", "decisions", "completed", "pending"],
      properties: {
        goal: {
          type: "string"
        },
        constraints: _0x4bb932,
        decisions: _0x4bb932,
        completed: _0x4bb932,
        pending: _0x4bb932
      }
    }
  };
}
function buildPrompt({
  existingDigest = null,
  messages = [],
  projectMemory = null,
  locale = ""
} = {}) {
  return JSON.stringify({
    languagePolicy: String(locale || "").toLowerCase().startsWith("en") ? "Write digest values in English." : "摘要内容使用简体中文。",
    existingDigest: compactAgentContextDigestForPrompt(existingDigest),
    projectMemory: compactAgentProjectMemoryForPrompt(projectMemory),
    newMessages: (Array.isArray(messages) ? messages : []).map((response_161dbc = {}) => ({
      role: String(response_161dbc.role || "assistant"),
      content: String(response_161dbc.content || ""),
      ...(response_161dbc.status ? {
        status: String(response_161dbc.status)
      } : {})
    })),
    outputContract: {
      goal: "The current primary user goal, or an empty string.",
      constraints: ["Stable requirements, prohibitions, preferences, and boundaries."],
      decisions: ["Choices already made that should guide later turns."],
      completed: ["Work explicitly completed or verified."],
      pending: ["Open work, questions, and next steps."]
    }
  });
}
function getResultText(_0x2b36cc) {
  if (typeof _0x2b36cc === "string") {
    return _0x2b36cc;
  } else {
    return _0x2b36cc?.text || _0x2b36cc?.outputText || _0x2b36cc?.content || "";
  }
}
function parseDigestResult(_0x779a4a) {
  const _0x57cc3c = _0x779a4a && typeof _0x779a4a === "object" && !Array.isArray(_0x779a4a) && !Object.prototype.hasOwnProperty.call(_0x779a4a, "text") ? _0x779a4a : JSON.parse(String(getResultText(_0x779a4a) || "").trim());
  return normalizeAgentContextDigest(_0x57cc3c);
}
export async function requestAgentContextDigest({
  existingDigest = null,
  messages = [],
  projectMemory = null,
  settings = {},
  request = generateText,
  signal = null,
  onTrace = null
} = {}) {
  if (!Array.isArray(messages) || messages.length === 0) {
    return normalizeAgentContextDigest(existingDigest);
  }
  const _0x10e910 = String(settings.model || "").trim();
  const _0x53f0d3 = String(settings.provider || "").trim();
  const _0xf7c419 = String(settings.providerProfileId || "").trim();
  if (!_0x10e910 || !_0x53f0d3) {
    throw new Error("Agent model is not configured.");
  }
  const prompt = buildPrompt({
    existingDigest: existingDigest,
    messages: messages,
    projectMemory: projectMemory,
    locale: settings.locale
  });
  const _0x47c850 = {
    model: _0x10e910,
    provider: _0x53f0d3,
    ...buildAgentModelRequestParams(settings),
    ...(_0xf7c419 ? {
      providerProfileId: _0xf7c419
    } : {}),
    prompt: prompt,
    systemPrompt: AGENT_CONTEXT_DIGEST_SYSTEM_PROMPT,
    structuredOutput: createStructuredOutput(),
    temperature: 0,
    ...(signal ? {
      signal: signal
    } : {})
  };
  onTrace?.({
    type: "agent_context_digest_model_selected",
    provider: _0x53f0d3,
    model: _0x10e910
  });
  const _0x4422b6 = await request(_0x47c850);
  try {
    return parseDigestResult(_0x4422b6) || normalizeAgentContextDigest(existingDigest);
  } catch (error_56311b) {
    onTrace?.({
      type: "agent_context_digest_json_retry",
      reason: String(error_56311b?.message || "invalid JSON").slice(0, 160)
    });
    const _0x2027f5 = await request({
      ..._0x47c850,
      prompt: JSON.stringify({
        ...JSON.parse(prompt),
        retry: {
          previousAttemptRejected: true,
          instruction: "Return the corrected strict JSON object only."
        }
      })
    });
    return parseDigestResult(_0x2027f5) || normalizeAgentContextDigest(existingDigest);
  }
}
