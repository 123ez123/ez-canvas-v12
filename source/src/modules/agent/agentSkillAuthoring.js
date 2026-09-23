import { serializeManagedAgentSkillDefinition } from "./agentSkillPackage.js";
export const AGENT_SKILL_AUTHORING_TARGET_KIND = "agent-skill-authoring";
const SKILL_TERM_PATTERN = "(?:skills?|技能)";
const CREATE_TERM_PATTERN = "(?:创建|新建|制作|生成|做一个|写一个|create|build|make|draft|define)";
const NEGATED_AUTHORING_PATTERN = /(?:不要|别|不用|无需).{0,12}(?:创建|新建|制作|生成).{0,12}(?:skills?|技能)|\b(?:do not|don't|dont)\b.{0,24}\b(?:create|build|make)\b.{0,16}\bskills?\b/iu;
const AUTHORING_QUESTION_PATTERN = /^(?:如何|怎么|怎样).{0,16}(?:创建|新建|制作).{0,12}(?:skills?|技能)|^how\s+(?:do\s+i|to)\s+(?:create|build|make)\s+(?:a\s+)?skill/iu;
const AUTHORING_PATTERNS = Object.freeze([new RegExp(CREATE_TERM_PATTERN + ".{0,32}" + SKILL_TERM_PATTERN, "iu"), new RegExp(SKILL_TERM_PATTERN + ".{0,32}" + CREATE_TERM_PATTERN, "iu")]);
export function isAgentSkillAuthoringIntent(_0x4cb53e = "") {
  const _0x20dd9a = String(_0x4cb53e || "").trim();
  if (!_0x20dd9a || NEGATED_AUTHORING_PATTERN.test(_0x20dd9a) || AUTHORING_QUESTION_PATTERN.test(_0x20dd9a)) {
    return false;
  }
  return AUTHORING_PATTERNS.some(_0x24c369 => _0x24c369.test(_0x20dd9a));
}
export function isAgentSkillAuthoringCancelMessage(_0x620dd0 = "") {
  return /^(?:取消(?:创建)?|不创建了|算了|cancel|never\s*mind)\s*[。.!！]?$/iu.test(String(_0x620dd0 || "").trim());
}
function failed(_0x1ec129, _0x551e0f) {
  return {
    ok: false,
    status: "failed",
    errorCode: String(_0x1ec129 || "SKILL_AUTHORING_INVALID"),
    message: String(_0x551e0f || "Skill draft is invalid.")
  };
}
export function normalizeAgentSkillAuthoringResult(response_17f4e2 = {}) {
  if (!response_17f4e2 || typeof response_17f4e2 !== "object" || Array.isArray(response_17f4e2)) {
    return failed("SKILL_AUTHORING_INVALID", "Skill authoring returned an invalid result.");
  }
  const _0x397ccd = String(response_17f4e2.status || "").trim();
  if (_0x397ccd === "need_clarification") {
    const _0x59096d = String(response_17f4e2.question || response_17f4e2.reply || "").trim();
    if (!_0x59096d) {
      return failed("SKILL_AUTHORING_QUESTION_MISSING", "Skill clarification question is missing.");
    }
    return {
      ok: true,
      status: _0x397ccd,
      reply: String(response_17f4e2.reply || _0x59096d).trim(),
      question: _0x59096d,
      options: Array.isArray(response_17f4e2.options) ? response_17f4e2.options.slice(0, 6) : []
    };
  }
  if (_0x397ccd === "failed") {
    return failed(response_17f4e2.errorCode || "SKILL_AUTHORING_FAILED", response_17f4e2.reply || response_17f4e2.message || "Skill authoring failed.");
  }
  const response_347c00 = serializeManagedAgentSkillDefinition(response_17f4e2.definition || {});
  if (!response_347c00.ok) {
    return failed(response_347c00.errorCode, response_347c00.message);
  }
  const {
    id: id,
    title: title,
    description: description,
    triggers: triggers,
    instructions: instructions
  } = response_347c00.definition;
  return {
    ok: true,
    status: "ready",
    reply: String(response_17f4e2.reply || "").trim(),
    definition: {
      id: id,
      title: title,
      description: description,
      triggers: triggers,
      instructions: instructions
    }
  };
}
export async function requestNormalizedAgentSkillDraft({
  author: _0x3a7c04,
  payload = {},
  onTrace = null
} = {}) {
  if (typeof _0x3a7c04 !== "function") {
    return failed("SKILL_AUTHORING_UNAVAILABLE", "Skill authoring is unavailable.");
  }
  let agentSkillAuthoringResult = normalizeAgentSkillAuthoringResult(await _0x3a7c04(payload));
  if (agentSkillAuthoringResult.ok || agentSkillAuthoringResult.errorCode === "SKILL_AUTHORING_FAILED") {
    return agentSkillAuthoringResult;
  }
  onTrace?.({
    type: "agent_skill_authoring_schema_retry",
    errorCode: agentSkillAuthoringResult.errorCode
  });
  agentSkillAuthoringResult = normalizeAgentSkillAuthoringResult(await _0x3a7c04({
    ...payload,
    repairReason: agentSkillAuthoringResult.errorCode + ": " + agentSkillAuthoringResult.message
  }));
  return agentSkillAuthoringResult;
}
export function createAvailableAgentSkillId(_0x27b9f9 = "skill", _0x451d41 = []) {
  const _0x20ea6f = String(_0x27b9f9 || "skill").trim().toLowerCase().replace(/[^a-z0-9-]+/g, "-").replace(/^-+|-+$/g, "").slice(0, 64) || "skill";
  const set = new Set((Array.isArray(_0x451d41) ? _0x451d41 : []).map(_0x4716ac => String(_0x4716ac || "").trim().toLowerCase()).filter(Boolean));
  if (!set.has(_0x20ea6f)) {
    return _0x20ea6f;
  }
  const _0x29ed1c = _0x20ea6f.match(/^(.*?)-(\d+)$/);
  const _0x4cf250 = _0x29ed1c?.[1] || _0x20ea6f;
  const _0x10d937 = _0x29ed1c ? Math.max(2, Number(_0x29ed1c[2]) + 1) : 2;
  for (let _0x246d50 = _0x10d937; _0x246d50 < 1000; _0x246d50 += 1) {
    const _0x454f44 = "-" + _0x246d50;
    const _0x4ec3ed = "" + _0x4cf250.slice(0, 64 - _0x454f44.length) + _0x454f44;
    if (!set.has(_0x4ec3ed)) {
      return _0x4ec3ed;
    }
  }
  return _0x20ea6f.slice(0, 55) + "-" + Date.now().toString(36).slice(-8);
}
