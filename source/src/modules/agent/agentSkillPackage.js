const AGENT_SKILL_ID_PATTERN = /^[a-z0-9][a-z0-9-]{0,63}$/;
const AGENT_SKILL_MARKDOWN_MAX_CHARS = 131072;
const AGENT_SKILL_INSTRUCTIONS_MAX_CHARS = 24576;
export const MANAGED_AGENT_SKILL_OWNER = "shuo-canvas";
function normalizeText(_0x9e3252, _0x43264d = 0) {
  const _0x90cacd = String(_0x9e3252 == null ? "" : _0x9e3252).trim();
  if (_0x43264d > 0) {
    return _0x90cacd.slice(0, _0x43264d);
  } else {
    return _0x90cacd;
  }
}
function parseScalar(_0x5e632f = "") {
  const _0x2ddebd = String(_0x5e632f || "").trim();
  if (!_0x2ddebd) {
    return "";
  }
  if (_0x2ddebd === "true") {
    return true;
  }
  if (_0x2ddebd === "false") {
    return false;
  }
  if (_0x2ddebd === "null") {
    return null;
  }
  if (/^-?\d+(?:\.\d+)?$/.test(_0x2ddebd)) {
    return Number(_0x2ddebd);
  }
  if (_0x2ddebd.startsWith("[") && _0x2ddebd.endsWith("]")) {
    try {
      return JSON.parse(_0x2ddebd);
    } catch {}
  }
  if (_0x2ddebd.startsWith("\"") && _0x2ddebd.endsWith("\"") || _0x2ddebd.startsWith("'") && _0x2ddebd.endsWith("'")) {
    return _0x2ddebd.slice(1, -1);
  }
  return _0x2ddebd;
}
function parseFrontmatter(_0x5ca9f5 = "") {
  const _0x41f6b1 = {};
  let _0x3590f2 = null;
  let _0x5d755f = null;
  let _0x1c9e8a = -1;
  const _0x1a0557 = String(_0x5ca9f5 || "").split(/\r?\n/);
  const _0x2cc876 = (_0x3e2f3c, _0x4e5afd) => {
    for (let _0x908cd1 = _0x3e2f3c + 1; _0x908cd1 < _0x1a0557.length; _0x908cd1 += 1) {
      const _0x44bbf8 = _0x1a0557[_0x908cd1];
      if (!_0x44bbf8.trim() || _0x44bbf8.trimStart().startsWith("#")) {
        continue;
      }
      const _0xe74cb4 = _0x44bbf8.length - _0x44bbf8.trimStart().length;
      if (_0xe74cb4 <= _0x4e5afd) {
        return {};
      }
      if (_0x44bbf8.trim().startsWith("- ")) {
        return [];
      } else {
        return {};
      }
    }
    return {};
  };
  for (let _0x3e9139 = 0; _0x3e9139 < _0x1a0557.length; _0x3e9139 += 1) {
    const _0x1093d4 = _0x1a0557[_0x3e9139];
    if (!_0x1093d4.trim() || _0x1093d4.trimStart().startsWith("#")) {
      continue;
    }
    const _0x4139d0 = _0x1093d4.length - _0x1093d4.trimStart().length;
    const _0x28304f = _0x1093d4.trim();
    if (_0x28304f.startsWith("- ") && _0x5d755f && _0x4139d0 > _0x1c9e8a) {
      _0x5d755f.push(parseScalar(_0x28304f.slice(2)));
      continue;
    }
    const _0x8752e4 = _0x28304f.indexOf(":");
    if (_0x8752e4 <= 0) {
      continue;
    }
    const _0x4debc0 = _0x28304f.slice(0, _0x8752e4).trim();
    const _0x5d64c7 = _0x28304f.slice(_0x8752e4 + 1).trim();
    if (_0x4139d0 === 0) {
      _0x5d755f = null;
      _0x1c9e8a = -1;
      if (!_0x5d64c7) {
        _0x41f6b1[_0x4debc0] = _0x2cc876(_0x3e9139, _0x4139d0);
        _0x3590f2 = _0x41f6b1[_0x4debc0];
        if (Array.isArray(_0x3590f2)) {
          _0x5d755f = _0x3590f2;
          _0x1c9e8a = _0x4139d0;
        }
      } else {
        _0x41f6b1[_0x4debc0] = parseScalar(_0x5d64c7);
        _0x3590f2 = null;
      }
      continue;
    }
    if (!_0x3590f2 || Array.isArray(_0x3590f2) || typeof _0x3590f2 !== "object") {
      continue;
    }
    if (!_0x5d64c7) {
      _0x3590f2[_0x4debc0] = _0x2cc876(_0x3e9139, _0x4139d0);
      _0x5d755f = Array.isArray(_0x3590f2[_0x4debc0]) ? _0x3590f2[_0x4debc0] : null;
      _0x1c9e8a = _0x5d755f ? _0x4139d0 : -1;
    } else {
      _0x3590f2[_0x4debc0] = parseScalar(_0x5d64c7);
      _0x5d755f = null;
      _0x1c9e8a = -1;
    }
  }
  return _0x41f6b1;
}
function stringArray(_0x5a9940) {
  const _0x5ddf55 = Array.isArray(_0x5a9940) ? _0x5a9940 : typeof _0x5a9940 === "string" && _0x5a9940.trim() ? _0x5a9940.split(",") : [];
  return [...new Set(_0x5ddf55.map(_0x2ec148 => normalizeText(_0x2ec148, 160)).filter(Boolean))];
}
function normalizeResources(_0x36df9b = []) {
  return (Array.isArray(_0x36df9b) ? _0x36df9b : []).map((_0x509579 = {}) => ({
    name: normalizeText(_0x509579.name, 160),
    content: normalizeText(_0x509579.content, 16384)
  })).filter(_0x531546 => _0x531546.name && _0x531546.content).slice(0, 24);
}
function getField(_0x5e731e, _0x33b65e, ..._0x53d8a2) {
  for (const _0x1b37a4 of _0x53d8a2) {
    if (Object.prototype.hasOwnProperty.call(_0x33b65e, _0x1b37a4)) {
      return _0x33b65e[_0x1b37a4];
    }
    if (Object.prototype.hasOwnProperty.call(_0x5e731e, _0x1b37a4)) {
      return _0x5e731e[_0x1b37a4];
    }
  }
  return undefined;
}
function failure(_0x5b4c2c, _0x2913b1, _0x2902c8 = "") {
  return {
    ok: false,
    errorCode: _0x5b4c2c,
    message: _0x2913b1,
    packageId: normalizeText(_0x2902c8, 100)
  };
}
export function parseAgentSkillMarkdown(_0xe9a7b2 = "", {
  packageId = "",
  source = "installed",
  resourceNames = [],
  resources = [],
  hasScripts = false
} = {}) {
  const _0x3429d5 = String(_0xe9a7b2 || "").replace(/^\uFEFF/, "");
  if (_0x3429d5.length > AGENT_SKILL_MARKDOWN_MAX_CHARS) {
    return failure("SKILL_MD_TOO_LARGE", "SKILL.md exceeds the supported size limit.", packageId);
  }
  const _0x36a789 = _0x3429d5.match(/^---\s*\r?\n([\s\S]*?)\r?\n---\s*(?:\r?\n|$)([\s\S]*)$/);
  if (!_0x36a789) {
    return failure("MISSING_SKILL_FRONTMATTER", "SKILL.md must start with YAML frontmatter.", packageId);
  }
  const frontmatter = parseFrontmatter(_0x36a789[1]);
  const _0x1f3656 = frontmatter.metadata && typeof frontmatter.metadata === "object" ? frontmatter.metadata : {};
  const _0x5ceffb = normalizeText(frontmatter.name || frontmatter.id).toLowerCase();
  if (!AGENT_SKILL_ID_PATTERN.test(_0x5ceffb)) {
    return failure("INVALID_SKILL_ID", "Skill name must use lowercase letters, numbers, and hyphens.", packageId);
  }
  const text = normalizeText(frontmatter.description, 600);
  if (!text) {
    return failure("MISSING_SKILL_DESCRIPTION", "Skill description is required.", packageId);
  }
  const _0x56e0ac = getField(frontmatter, _0x1f3656, "scriptsEnabled", "scripts-enabled") === true;
  if (_0x56e0ac) {
    return failure("SKILL_SCRIPTS_NOT_SUPPORTED", "Skill script execution is not enabled in this runtime.", packageId);
  }
  const _0x26312e = stringArray(getField(frontmatter, _0x1f3656, "triggers"));
  const _0x4ca346 = stringArray(getField(frontmatter, _0x1f3656, "appliesWhen", "applies-when"));
  const _0x45c1c2 = stringArray(getField(frontmatter, _0x1f3656, "commands", "canvas-commands"));
  const _0x13f0d7 = stringArray(getField(frontmatter, _0x1f3656, "requiredInputs", "required-inputs"));
  const _0x1f8efd = stringArray(getField(frontmatter, _0x1f3656, "missingInputQuestions", "missing-input-questions"));
  const field = getField(frontmatter, _0x1f3656, "manualOnly", "manual-only");
  const text2 = normalizeText(_0x36a789[2], AGENT_SKILL_INSTRUCTIONS_MAX_CHARS);
  return {
    ok: true,
    skill: {
      schemaVersion: 1,
      id: _0x5ceffb,
      title: normalizeText(getField(frontmatter, _0x1f3656, "title"), 120) || _0x5ceffb,
      description: text,
      category: normalizeText(getField(frontmatter, _0x1f3656, "category"), 80) || "general",
      version: normalizeText(getField(frontmatter, _0x1f3656, "version"), 40) || "local",
      riskLevel: normalizeText(getField(frontmatter, _0x1f3656, "riskLevel", "risk-level"), 20) || "safe",
      recommendedModelKind: normalizeText(getField(frontmatter, _0x1f3656, "recommendedModelKind", "recommended-model-kind"), 40),
      triggers: _0x26312e,
      appliesWhen: _0x4ca346,
      requiredInputs: _0x13f0d7,
      missingInputQuestions: _0x1f8efd,
      commands: _0x45c1c2,
      defaultParams: {},
      manualOnly: field === true,
      managedBy: normalizeText(getField(frontmatter, _0x1f3656, "managedBy", "managed-by"), 80),
      instructions: text2,
      source: normalizeText(source, 40) || "installed",
      packageId: normalizeText(packageId, 100) || _0x5ceffb,
      resourceNames: stringArray(resourceNames).slice(0, 24),
      resources: normalizeResources(resources),
      execution: {
        scriptsAvailable: hasScripts === true,
        scriptsEnabled: false
      }
    }
  };
}
function yamlQuoted(_0x314b1c) {
  return JSON.stringify(String(_0x314b1c == null ? "" : _0x314b1c));
}
export function serializeManagedAgentSkillDefinition({
  id = "",
  title = "",
  description = "",
  triggers = [],
  instructions = ""
} = {}) {
  const _0xf9f02b = normalizeText(id, 64).toLowerCase();
  if (!AGENT_SKILL_ID_PATTERN.test(_0xf9f02b)) {
    return failure("INVALID_SKILL_ID", "Skill name must use lowercase letters, numbers, and hyphens.", _0xf9f02b);
  }
  const text = normalizeText(description, 600);
  if (!text) {
    return failure("MISSING_SKILL_DESCRIPTION", "Skill description is required.", _0xf9f02b);
  }
  const text2 = normalizeText(instructions, AGENT_SKILL_INSTRUCTIONS_MAX_CHARS);
  if (!text2) {
    return failure("MISSING_SKILL_INSTRUCTIONS", "Skill instructions are required.", _0xf9f02b);
  }
  const text3 = normalizeText(title, 120) || _0xf9f02b;
  const _0x1d3a32 = stringArray(triggers).slice(0, 24);
  const _0x1b5737 = _0x1d3a32.map(_0x580a48 => "    - " + yamlQuoted(_0x580a48));
  const _0x2c6020 = ["---", "name: " + _0xf9f02b, "description: " + yamlQuoted(text), "metadata:", "  title: " + yamlQuoted(text3), "  managed-by: " + MANAGED_AGENT_SKILL_OWNER, ...(_0x1b5737.length > 0 ? ["  triggers:", ..._0x1b5737] : []), "---", "", text2, ""].join("\n");
  return {
    ok: true,
    markdown: _0x2c6020,
    definition: {
      id: _0xf9f02b,
      title: text3,
      description: text,
      triggers: _0x1d3a32,
      instructions: text2,
      managedBy: MANAGED_AGENT_SKILL_OWNER
    }
  };
}
export const agentSkillPackageInternals = Object.freeze({
  parseFrontmatter: parseFrontmatter,
  parseScalar: parseScalar,
  yamlQuoted: yamlQuoted
});
