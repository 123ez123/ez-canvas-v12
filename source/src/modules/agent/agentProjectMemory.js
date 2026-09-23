export const AGENT_PROJECT_MEMORY_SCHEMA_VERSION = 1;
export const AGENT_PROJECT_MEMORY_ENTRY_LIMIT = 12;
export const AGENT_PROJECT_MEMORY_TEXT_LIMIT = 240;
export const AGENT_PROJECT_MEMORY_CATEGORIES = Object.freeze(["brandVoice", "preferredModels", "namingRules", "preferences"]);
const CATEGORY_PATTERNS = Object.freeze([["brandVoice", /品牌(?:语气|调性)|文案(?:语气|风格)|brand\s+voice|tone\s+of\s+voice/i], ["preferredModels", /(?:常用|首选|优先|默认)?模型|\bmodel\b|\bgpt[-\s\d]|\bgemini\b|\bclaude\b|\bdeepseek\b|\bqwen\b/i], ["namingRules", /命名|名称(?:规则|格式)|文件名|节点名|naming|name\s+(?:rule|format)/i]]);
const INSPECT_PATTERNS = Object.freeze([/^(?:请)?(?:查看|显示|列出|告诉我)(?:这个|当前|本)?项目(?:的)?(?:长期)?(?:记忆|偏好)[？?。.!！]*$/i, /^(?:你)?(?:还)?记得(?:这个|当前|本)?项目(?:的)?(?:什么|哪些|偏好)?[？?。.!！]*$/i, /^(?:show|list|what (?:do you )?remember about)\s+(?:this\s+)?project(?:'s)?\s*(?:memory|preferences?)?[?.!]*$/i]);
const CLEAR_PATTERNS = Object.freeze([/^(?:请)?(?:清空|重置|删除)(?:这个|当前|本)?项目(?:的)?(?:长期)?(?:记忆|偏好)[。.!！]*$/i, /^(?:please\s+)?(?:clear|reset|delete)\s+(?:this\s+)?project(?:'s)?\s+(?:memory|preferences?)[?.!]*$/i]);
const MEMORY_QUESTION_PATTERN = /(?:能|可以|会)(?:不能|否)?(?:长期)?记住|记得住吗|是否(?:能|可以).*记住|can you remember|do you remember\??$/i;
const REMEMBER_PREFIX_PATTERN = /^(?:(?:请)?(?:帮我)?(?:长期)?(?:记住|记一下|保存为项目偏好)|remember|save (?:this )?as (?:a )?project preference)\s*[:：,，]?\s*/i;
const PROJECT_SCOPE_PREFIX_PATTERN = /^(?:(?:这个|当前|本)项目(?:的|以后)?|for this project|in this project)\s*[:：,，]?\s*/i;
const FUTURE_PREFIX_PATTERN = /^(?:以后|今后|从现在开始|from now on|always)\s*(?:都|默认|优先)?\s*/i;
const FORGET_PREFIX_PATTERN = /^(?:(?:请)?(?:忘记|移除|不要再记住|删除这条记忆)|forget|remove)\s*[:：,，]?\s*/i;
function normalizeText(_0x282299, _0x3b503d = AGENT_PROJECT_MEMORY_TEXT_LIMIT) {
  return String(_0x282299 || "").replace(/\s+/g, " ").trim().slice(0, _0x3b503d);
}
function normalizeProjectId(_0x41fd84 = "") {
  return normalizeText(_0x41fd84, 160) || "default_v2_project";
}
function normalizeEntries(_0x17d787) {
  const set = new Set();
  return (Array.isArray(_0x17d787) ? _0x17d787 : []).map(_0x1cbeb7 => normalizeText(_0x1cbeb7)).filter(_0xe40870 => {
    const _0x56af11 = _0xe40870.toLocaleLowerCase();
    if (!_0xe40870 || set.has(_0x56af11)) {
      return false;
    }
    set.add(_0x56af11);
    return true;
  }).slice(-AGENT_PROJECT_MEMORY_ENTRY_LIMIT);
}
function detectCategory(_0x456c2d = "") {
  return CATEGORY_PATTERNS.find(([, _0x136be0]) => _0x136be0.test(_0x456c2d))?.[0] || "preferences";
}
function stripCategoryLabel(_0x5357c5 = "", _0x7dda34 = "preferences") {
  const _0x126877 = {
    brandVoice: /^(?:品牌(?:语气|调性)|文案(?:语气|风格)|brand\s+voice|tone\s+of\s+voice)\s*(?:是|为|用|使用|[:：])?\s*/i,
    preferredModels: /^(?:(?:常用|首选|优先|默认)?模型|model)\s*(?:是|为|用|使用|选择|[:：])?\s*/i,
    namingRules: /^(?:命名(?:规则)?|名称(?:规则|格式)?|文件名|节点名|naming|name\s+(?:rule|format))\s*(?:是|为|用|使用|[:：])?\s*/i,
    preferences: /^(?:项目)?(?:其他)?偏好\s*(?:是|为|[:：])?\s*/i
  };
  return _0x5357c5.replace(_0x126877[_0x7dda34], "");
}
function cleanMemoryValue(_0x5e136b = "", _0x9897a5 = "preferences") {
  let text = normalizeText(_0x5e136b);
  for (const _0x49e89e of [REMEMBER_PREFIX_PATTERN, PROJECT_SCOPE_PREFIX_PATTERN, FUTURE_PREFIX_PATTERN]) {
    text = text.replace(_0x49e89e, "");
  }
  text = stripCategoryLabel(text, _0x9897a5);
  if (_0x9897a5 === "preferredModels") {
    text = text.replace(/^(?:默认|优先)?(?:都)?(?:用|使用|选择)\s*/i, "");
  }
  return normalizeText(text.replace(/^[：:，,。.!！]+|[。.!！]+$/g, ""));
}
function parseRememberRecords(_0x1a4714 = "") {
  const _0x38adfb = normalizeText(_0x1a4714, 1200).split(/[；;\n]+/).map(_0x203f49 => _0x203f49.trim()).filter(Boolean);
  const _0x56095a = [];
  for (const _0x5ddb3b of _0x38adfb) {
    const _0x18ea96 = detectCategory(_0x5ddb3b);
    const _0x59bc37 = cleanMemoryValue(_0x5ddb3b, _0x18ea96);
    if (_0x59bc37) {
      _0x56095a.push({
        category: _0x18ea96,
        value: _0x59bc37
      });
    }
  }
  return _0x56095a;
}
function hasExplicitRememberIntent(_0x1e7378 = "") {
  const text = normalizeText(_0x1e7378, 1200);
  if (!text || MEMORY_QUESTION_PATTERN.test(text)) {
    return false;
  }
  if (REMEMBER_PREFIX_PATTERN.test(text) || FUTURE_PREFIX_PATTERN.test(text)) {
    return true;
  }
  if (PROJECT_SCOPE_PREFIX_PATTERN.test(text)) {
    return CATEGORY_PATTERNS.some(([, _0x227df4]) => _0x227df4.test(text)) || /偏好/.test(text);
  }
  return false;
}
export function normalizeAgentProjectMemory(_0xa01b64 = {}, {
  projectId = "",
  now = 0
} = {}) {
  const _0x28432e = _0xa01b64 && typeof _0xa01b64 === "object" && !Array.isArray(_0xa01b64) ? _0xa01b64 : {};
  return {
    schemaVersion: AGENT_PROJECT_MEMORY_SCHEMA_VERSION,
    projectId: normalizeProjectId(projectId || _0x28432e.projectId),
    brandVoice: normalizeEntries(_0x28432e.brandVoice),
    preferredModels: normalizeEntries(_0x28432e.preferredModels),
    namingRules: normalizeEntries(_0x28432e.namingRules),
    preferences: normalizeEntries(_0x28432e.preferences),
    updatedAt: Math.max(0, Number(_0x28432e.updatedAt || now) || 0)
  };
}
export function isAgentProjectMemoryEmpty(_0x4f4cae = {}) {
  const agentProjectMemory = normalizeAgentProjectMemory(_0x4f4cae, {
    projectId: _0x4f4cae?.projectId
  });
  return AGENT_PROJECT_MEMORY_CATEGORIES.every(_0x30dc0a => agentProjectMemory[_0x30dc0a].length === 0);
}
export function compactAgentProjectMemoryForPrompt(_0x272101 = {}) {
  const agentProjectMemory = normalizeAgentProjectMemory(_0x272101, {
    projectId: _0x272101?.projectId
  });
  if (isAgentProjectMemoryEmpty(agentProjectMemory)) {
    return null;
  }
  return Object.fromEntries(AGENT_PROJECT_MEMORY_CATEGORIES.filter(_0x5be1cb => agentProjectMemory[_0x5be1cb].length > 0).map(_0x3c0dad => [_0x3c0dad, agentProjectMemory[_0x3c0dad]]));
}
export function detectAgentProjectMemoryIntent(_0x3e1b72 = "") {
  const text = normalizeText(_0x3e1b72, 1200);
  if (!text) {
    return null;
  }
  if (INSPECT_PATTERNS.some(_0x56de88 => _0x56de88.test(text))) {
    return {
      operation: "inspect"
    };
  }
  if (CLEAR_PATTERNS.some(_0xe46f6f => _0xe46f6f.test(text))) {
    return {
      operation: "clear"
    };
  }
  if (FORGET_PREFIX_PATTERN.test(text)) {
    const _0x3d85fd = text.replace(FORGET_PREFIX_PATTERN, "").replace(PROJECT_SCOPE_PREFIX_PATTERN, "");
    const _0x3232e0 = detectCategory(_0x3d85fd);
    const _0x3b9e58 = CATEGORY_PATTERNS.some(([, _0x5f2ea7]) => _0x5f2ea7.test(_0x3d85fd)) || /偏好/.test(_0x3d85fd);
    return {
      operation: "forget",
      category: _0x3b9e58 ? _0x3232e0 : "",
      query: cleanMemoryValue(_0x3d85fd, _0x3232e0)
    };
  }
  if (!hasExplicitRememberIntent(text)) {
    return null;
  }
  const rememberRecords = parseRememberRecords(text);
  if (rememberRecords.length > 0) {
    return {
      operation: "remember",
      records: rememberRecords
    };
  } else {
    return null;
  }
}
