import { canvasCommandRegistry } from "../canvasCommands/index.js";
import { buildAgentCanvasSummary } from "./agentCanvasSummary.js";
import { buildAgentReferenceContext } from "./agentReferenceContext.js";
import { routeAgentCapabilities } from "./agentCapabilityRouter.js";
import { defaultAgentSkillRegistry, listAgentSkillCatalog, selectAgentSkills } from "./agentSkillCatalog.js";
export const DEFAULT_AGENT_CONTEXT_BUDGET_CHARS = 36000;
export const MAX_EMPTY_CANVAS_CONTEXT_CHARS = 40000;
const AGENT_INPUT_REF_CONTEXT_LIMIT = 12;
const AGENT_SELECTED_NODE_DETAIL_LIMIT = 12;
function estimateJsonChars(_0x5c0189) {
  try {
    return JSON.stringify(_0x5c0189).length;
  } catch {
    return 0;
  }
}
function normalizeContextBudget(_0x5a5ba7) {
  const _0x497f40 = Number(_0x5a5ba7);
  if (!Number.isFinite(_0x497f40) || _0x497f40 <= 0) {
    return DEFAULT_AGENT_CONTEXT_BUDGET_CHARS;
  }
  return Math.trunc(_0x497f40);
}
function getModelLimitForBudget(_0x3d8e1d) {
  if (_0x3d8e1d <= 25000) {
    return 6;
  }
  if (_0x3d8e1d <= 32000) {
    return 8;
  }
  return 10;
}
function summarizeWorkflowsFromModels(_0xa67e5b = []) {
  return _0xa67e5b.filter(_0x390178 => _0x390178?.adapterType === "workflow").map(_0x9e1391 => ({
    modelId: _0x9e1391.modelId,
    provider: _0x9e1391.provider,
    kind: _0x9e1391.kind,
    adapterType: _0x9e1391.adapterType,
    executionId: _0x9e1391.executionId,
    displayName: _0x9e1391.displayName
  }));
}
function markCanvasCatalogTruncated(_0x1c3222 = {}) {
  if (!_0x1c3222.modelCatalog) {
    _0x1c3222.modelCatalog = {};
  }
  _0x1c3222.modelCatalog.truncated = true;
  _0x1c3222.modelCatalog.includedModels = Array.isArray(_0x1c3222.availableModels) ? _0x1c3222.availableModels.length : 0;
}
function truncatePreviewText(_0x3d4869, _0x149619) {
  const _0x101b83 = String(_0x3d4869 || "");
  if (_0x101b83.length <= _0x149619) {
    return _0x101b83;
  }
  return _0x101b83.slice(0, Math.max(0, _0x149619 - 3)) + "...";
}
function normalizeInputKind(_0x2505ff = "") {
  const _0x53528c = String(_0x2505ff || "").trim();
  if (_0x53528c.includes("image")) {
    return "image";
  }
  if (_0x53528c.includes("video")) {
    return "video";
  }
  if (_0x53528c.includes("audio")) {
    return "audio";
  }
  if (_0x53528c.includes("text")) {
    return "text";
  }
  return _0x53528c || "node";
}
function normalizeAgentInputRefs(_0x2e63c1 = []) {
  if (!Array.isArray(_0x2e63c1)) {
    return [];
  }
  const set = new Set();
  return _0x2e63c1.map((node = {}) => {
    const _0xf227e2 = String(node.nodeId || node.id || "").trim();
    if (!_0xf227e2 || set.has(_0xf227e2)) {
      return null;
    }
    set.add(_0xf227e2);
    const _0x3dbe6e = String(node.type || "").trim();
    const _0x3f595c = Number(node.width);
    const _0x1ea2be = Number(node.height);
    const _0x2864fd = {
      nodeId: _0xf227e2,
      id: _0xf227e2,
      type: _0x3dbe6e,
      kind: String(node.kind || normalizeInputKind(_0x3dbe6e)).trim(),
      label: truncatePreviewText(node.label || node.name || _0xf227e2, 80),
      source: String(node.source || "agent-panel").trim()
    };
    if (Number.isFinite(_0x3f595c) && _0x3f595c > 0) {
      _0x2864fd.width = Math.round(_0x3f595c);
    }
    if (Number.isFinite(_0x1ea2be) && _0x1ea2be > 0) {
      _0x2864fd.height = Math.round(_0x1ea2be);
    }
    return _0x2864fd;
  }).filter(Boolean).slice(0, AGENT_INPUT_REF_CONTEXT_LIMIT);
}
function updateBudgetMetadata(_0x51f85a, _0x29ddb9, _0x46b412 = false) {
  const _0x3fb873 = Array.isArray(_0x51f85a.commands) ? _0x51f85a.commands.every(_0x951ebe => _0x951ebe?.argsSchema && typeof _0x951ebe.argsSchema === "object" && _0x951ebe.argsSchema.properties && typeof _0x951ebe.argsSchema.properties === "object") : true;
  _0x51f85a.contextBudget = {
    maxChars: _0x29ddb9,
    estimatedChars: 0,
    truncated: _0x46b412 === true || _0x51f85a.canvas?.modelCatalog?.truncated === true,
    availableModels: Array.isArray(_0x51f85a.canvas?.availableModels) ? _0x51f85a.canvas.availableModels.length : 0,
    commandSchemasRetained: _0x3fb873,
    schemaIntegrity: _0x3fb873,
    budgetExceeded: false
  };
  for (let _0x3656a9 = 0; _0x3656a9 < 3; _0x3656a9 += 1) {
    _0x51f85a.contextBudget.estimatedChars = estimateJsonChars(_0x51f85a);
  }
  _0x51f85a.contextBudget.budgetExceeded = _0x51f85a.contextBudget.estimatedChars > _0x29ddb9;
  _0x51f85a.contextBudget.estimatedChars = estimateJsonChars(_0x51f85a);
  return _0x51f85a.contextBudget.estimatedChars;
}
function compactCommandDescription(_0x2f3b5a = {}) {
  return {
    id: _0x2f3b5a.id,
    riskLevel: _0x2f3b5a.riskLevel,
    argsSchema: _0x2f3b5a.argsSchema,
    capabilitySchema: _0x2f3b5a.capabilitySchema,
    returnSchema: _0x2f3b5a.returnSchema,
    returnAliasFields: _0x2f3b5a.returnAliasFields
  };
}
function compactSelectedSkill(_0x57e8ec = {}, _0x2ee37d = 4000, _0x2bbdcc = 4000) {
  const _0x1804ff = truncatePreviewText(_0x57e8ec.instructions, _0x2ee37d);
  return {
    ..._0x57e8ec,
    instructions: _0x1804ff,
    resourceNames: Array.isArray(_0x57e8ec.resourceNames) ? _0x57e8ec.resourceNames.slice(0, 12) : [],
    resources: (Array.isArray(_0x57e8ec.resources) ? _0x57e8ec.resources : []).slice(0, 8).map((_0x1d836c = {}) => ({
      name: truncatePreviewText(_0x1d836c.name, 160),
      content: truncatePreviewText(_0x1d836c.content, _0x2bbdcc)
    }))
  };
}
function getPinnedCanvasNodeIds(_0x6327a9 = {}) {
  const set = new Set();
  const _0x49c832 = _0x2652db => {
    const _0x31a2eb = String(_0x2652db || "").trim();
    if (_0x31a2eb) {
      set.add(_0x31a2eb);
    }
  };
  (_0x6327a9.selectedNodes || []).slice(0, AGENT_SELECTED_NODE_DETAIL_LIMIT).forEach(_0x1c44ee => _0x49c832(_0x1c44ee?.id || _0x1c44ee?.nodeId));
  (_0x6327a9.inputRefs || []).forEach(_0x318a8d => _0x49c832(_0x318a8d?.nodeId || _0x318a8d?.id));
  (_0x6327a9.referenceContext?.referencedNodes || []).forEach(_0x677f54 => _0x49c832(_0x677f54?.nodeId || _0x677f54?.id));
  (_0x6327a9.referenceContext?.neighborNodes || []).forEach(_0x5f40f4 => _0x49c832(_0x5f40f4?.nodeId || _0x5f40f4?.id));
  (_0x6327a9.referenceContext?.relatedEdges || []).forEach(_0x58ed90 => {
    _0x49c832(_0x58ed90?.sourceId);
    _0x49c832(_0x58ed90?.targetId);
  });
  (_0x6327a9.runningTasks || []).forEach(_0x54c639 => _0x49c832(_0x54c639?.nodeId));
  (_0x6327a9.agentReferences?.recentCreatedNodeIds || []).forEach(_0x49c832);
  return set;
}
function pruneCanvasGraph(_0x2a6f0c = {}, _0x5a85e5 = 30) {
  const _0x55d995 = Array.isArray(_0x2a6f0c.nodes) ? _0x2a6f0c.nodes : [];
  const _0x4b559c = Array.isArray(_0x2a6f0c.edges) ? _0x2a6f0c.edges : [];
  const _0x5131fc = Array.isArray(_0x2a6f0c.selectedNodes) ? _0x2a6f0c.selectedNodes : [];
  const _0x16a34f = _0x5131fc.slice(0, AGENT_SELECTED_NODE_DETAIL_LIMIT);
  const pinnedCanvasNodeIds = getPinnedCanvasNodeIds(_0x2a6f0c);
  const _0x528b8f = _0x55d995.filter(_0x2dd5f5 => pinnedCanvasNodeIds.has(String(_0x2dd5f5?.id || "")));
  const _0x3c8c9c = _0x55d995.filter(_0x5b8b8c => !pinnedCanvasNodeIds.has(String(_0x5b8b8c?.id || "")));
  const _0x51ae55 = Math.max(_0x5a85e5, _0x528b8f.length);
  const _0x323b4a = [..._0x528b8f, ..._0x3c8c9c.slice(0, Math.max(0, _0x51ae55 - _0x528b8f.length))];
  const set = new Set(_0x323b4a.map(_0x2975d1 => String(_0x2975d1?.id || "")).filter(Boolean));
  const _0xa7bb8a = _0x4b559c.filter(_0x1bffcb => set.has(String(_0x1bffcb?.sourceId || "")) && set.has(String(_0x1bffcb?.targetId || "")));
  const _0xe597ea = Math.max(24, _0x51ae55 * 3);
  const _0x444427 = _0xa7bb8a.slice(0, _0xe597ea);
  const _0xf20cac = Number(_0x2a6f0c.graphCatalog?.totalNodes ?? _0x55d995.length);
  const _0x4c2b24 = Number(_0x2a6f0c.graphCatalog?.totalEdges ?? _0x4b559c.length);
  const _0x27beb0 = _0x323b4a.length < _0x55d995.length || _0x444427.length < _0x4b559c.length || _0x16a34f.length < _0x5131fc.length;
  if (!_0x27beb0) {
    return false;
  }
  _0x2a6f0c.nodes = _0x323b4a;
  _0x2a6f0c.edges = _0x444427;
  _0x2a6f0c.selectedNodes = _0x16a34f;
  if (_0x16a34f.length < _0x5131fc.length) {
    _0x2a6f0c.selectionCatalog = {
      totalSelected: _0x5131fc.length,
      includedSelectedNodeDetails: _0x16a34f.length,
      selectedNodeIdsRetained: Array.isArray(_0x2a6f0c.selectedNodeIds) ? _0x2a6f0c.selectedNodeIds.length : 0,
      truncated: true
    };
  }
  _0x2a6f0c.graphCatalog = {
    totalNodes: _0xf20cac,
    totalEdges: _0x4c2b24,
    includedNodes: _0x323b4a.length,
    includedEdges: _0x444427.length,
    pinnedNodes: _0x528b8f.length,
    truncated: true
  };
  return true;
}
function enforceContextBudget(_0x52dd41, _0x21a3ed) {
  let _0x4e0c96 = updateBudgetMetadata(_0x52dd41, _0x21a3ed);
  let truncated = _0x52dd41.contextBudget.truncated;
  const canvas = _0x52dd41.canvas || {};
  for (const _0x3eef71 of [60, 30, 12]) {
    if (_0x4e0c96 <= _0x21a3ed) {
      break;
    }
    if (!pruneCanvasGraph(canvas, _0x3eef71)) {
      continue;
    }
    truncated = true;
    _0x4e0c96 = updateBudgetMetadata(_0x52dd41, _0x21a3ed, truncated);
  }
  for (const _0x4951ca of [14, 10, 6]) {
    if (_0x4e0c96 <= _0x21a3ed) {
      break;
    }
    if (!Array.isArray(canvas.availableModels) || canvas.availableModels.length <= _0x4951ca) {
      continue;
    }
    canvas.availableModels = canvas.availableModels.slice(0, _0x4951ca);
    canvas.availableWorkflows = summarizeWorkflowsFromModels(canvas.availableModels);
    markCanvasCatalogTruncated(canvas);
    truncated = true;
    _0x4e0c96 = updateBudgetMetadata(_0x52dd41, _0x21a3ed, truncated);
  }
  for (const _0x33e089 of [10, 5, 0]) {
    if (_0x4e0c96 <= _0x21a3ed) {
      break;
    }
    if (!Array.isArray(canvas.recentCommands) || canvas.recentCommands.length <= _0x33e089) {
      continue;
    }
    canvas.recentCommands = canvas.recentCommands.slice(-_0x33e089);
    truncated = true;
    _0x4e0c96 = updateBudgetMetadata(_0x52dd41, _0x21a3ed, truncated);
  }
  for (const _0x40463d of [240, 120, 60]) {
    if (_0x4e0c96 <= _0x21a3ed) {
      break;
    }
    if (!Array.isArray(canvas.nodes) || canvas.nodes.length === 0) {
      continue;
    }
    canvas.nodes = canvas.nodes.map(_0x165c80 => ({
      ..._0x165c80,
      promptPreview: truncatePreviewText(_0x165c80.promptPreview, _0x40463d),
      contentPreview: truncatePreviewText(_0x165c80.contentPreview, _0x40463d)
    }));
    truncated = true;
    _0x4e0c96 = updateBudgetMetadata(_0x52dd41, _0x21a3ed, truncated);
  }
  for (const [_0x376074, _0x38cf47] of [[6000, 6000], [3000, 3000], [1200, 1200]]) {
    if (_0x4e0c96 <= _0x21a3ed) {
      break;
    }
    if (!Array.isArray(_0x52dd41.skills) || _0x52dd41.skills.length === 0) {
      continue;
    }
    _0x52dd41.skills = _0x52dd41.skills.map(_0xdb4100 => compactSelectedSkill(_0xdb4100, _0x376074, _0x38cf47));
    truncated = true;
    _0x4e0c96 = updateBudgetMetadata(_0x52dd41, _0x21a3ed, truncated);
  }
  if (_0x4e0c96 > _0x21a3ed && Array.isArray(_0x52dd41.commands)) {
    _0x52dd41.commands = _0x52dd41.commands.map(compactCommandDescription);
    truncated = true;
    _0x4e0c96 = updateBudgetMetadata(_0x52dd41, _0x21a3ed, truncated);
  }
  for (const _0x1f25fb of [3, 1, 0]) {
    if (_0x4e0c96 <= _0x21a3ed) {
      break;
    }
    if (!Array.isArray(canvas.availableModels) || canvas.availableModels.length <= _0x1f25fb) {
      continue;
    }
    canvas.availableModels = canvas.availableModels.slice(0, _0x1f25fb);
    canvas.availableWorkflows = summarizeWorkflowsFromModels(canvas.availableModels);
    markCanvasCatalogTruncated(canvas);
    truncated = true;
    _0x4e0c96 = updateBudgetMetadata(_0x52dd41, _0x21a3ed, truncated);
  }
  if (_0x4e0c96 > _0x21a3ed && Array.isArray(_0x52dd41.skillCatalog?.available)) {
    _0x52dd41.skillCatalog.available = _0x52dd41.skillCatalog.available.map(_0x26a51c => ({
      id: _0x26a51c.id,
      title: _0x26a51c.title,
      category: _0x26a51c.category
    }));
    truncated = true;
    _0x4e0c96 = updateBudgetMetadata(_0x52dd41, _0x21a3ed, truncated);
  }
  updateBudgetMetadata(_0x52dd41, _0x21a3ed, truncated);
  return _0x52dd41;
}
export function buildAgentContext({
  store: _0x3812c8,
  commandRegistry = canvasCommandRegistry,
  sessionStore = null,
  recentCommands = undefined,
  userMessage = "",
  intent = null,
  targetKind = "",
  inputRefs = [],
  contextBudgetChars = DEFAULT_AGENT_CONTEXT_BUDGET_CHARS,
  modelLimit = undefined,
  disclosedCommandIds = [],
  disclosedModelIds = [],
  selectedSkillIds = [],
  skillRegistry = defaultAgentSkillRegistry
} = {}) {
  const contextBudget = normalizeContextBudget(contextBudgetChars);
  const agentInputRefs = normalizeAgentInputRefs(inputRefs);
  const _0x3f4b04 = typeof commandRegistry?.list === "function" ? commandRegistry.list() : [];
  const _0x1ee620 = recentCommands !== undefined ? recentCommands : sessionStore?.getRecentCommands?.() || [];
  const agentCanvasSummary = buildAgentCanvasSummary({
    store: _0x3812c8,
    recentCommands: _0x1ee620,
    userMessage: userMessage,
    intent: intent,
    targetKind: targetKind,
    inputRefs: agentInputRefs,
    modelLimit: modelLimit ?? getModelLimitForBudget(contextBudget),
    disclosedModelIds: disclosedModelIds
  });
  agentCanvasSummary.agentReferences = buildAgentReferenceContext({
    canvas: agentCanvasSummary,
    operationLedger: sessionStore?.getOperationLedger?.() || []
  });
  const agentSkills = selectAgentSkills({
    userMessage: userMessage,
    targetKind: agentCanvasSummary.modelCatalog?.targetKind,
    selectedInputKinds: agentCanvasSummary.modelCatalog?.selectedInputKinds,
    selectedSkillIds: selectedSkillIds,
    registry: skillRegistry
  });
  const set = new Set(_0x3f4b04.map(_0xb41785 => String(_0xb41785?.id || "").trim()).filter(Boolean));
  const _0x272d02 = agentSkills.filter(_0x29989a => _0x29989a.commands.every(_0x4cc8a3 => set.has(_0x4cc8a3)));
  const _0x141fee = routeAgentCapabilities({
    commands: _0x3f4b04,
    skills: _0x272d02,
    userMessage: userMessage,
    intent: intent,
    targetKind: agentCanvasSummary.modelCatalog?.targetKind,
    requiredCommandIds: disclosedCommandIds
  });
  const _0x3eb03b = _0x141fee.catalog.selectedNamespaces.includes("generation") || Boolean(agentCanvasSummary.modelCatalog?.targetKind) && _0x141fee.commands.some(_0x501c6e => ["node.setModel", "node.changeModel", "node.setParams", "generation.run"].includes(_0x501c6e.id));
  if (!_0x3eb03b) {
    agentCanvasSummary.availableModels = [];
    agentCanvasSummary.availableWorkflows = [];
    if (agentCanvasSummary.modelCatalog) {
      agentCanvasSummary.modelCatalog.includedModels = 0;
      agentCanvasSummary.modelCatalog.truncated = agentCanvasSummary.modelCatalog.totalMatched > 0;
    }
  }
  const _0x5841fd = listAgentSkillCatalog({
    registry: skillRegistry
  });
  const _0x58fac2 = skillRegistry?.getState?.() || {};
  const _0x6e8c0d = _0x272d02.map(_0x3beffd => _0x3beffd.id);
  const set2 = new Set(_0x6e8c0d);
  const _0x1f4357 = {
    schemaVersion: 1,
    canvas: agentCanvasSummary,
    commands: _0x141fee.commands,
    skills: _0x272d02,
    capabilityRouting: _0x141fee.catalog,
    skillCatalog: {
      mode: "progressive",
      includedSkillIds: _0x6e8c0d,
      deferredSkillIds: _0x5841fd.map(_0x357e94 => _0x357e94.id).filter(_0x92dd80 => !set2.has(_0x92dd80)),
      available: _0x5841fd,
      totalAvailable: _0x5841fd.length,
      installedCount: Number(_0x58fac2.installedCount || 0),
      diagnosticCount: Array.isArray(_0x58fac2.diagnostics) ? _0x58fac2.diagnostics.length : 0
    },
    policies: {
      actionPlanOnly: true,
      skillsProduceActionPlansOnly: true,
      progressiveCapabilityDisclosure: true,
      commandSchemasProtected: true,
      noDomAccess: true,
      noArbitraryStoreWrites: true,
      noDirectNetwork: true,
      noElectronAccess: true,
      batchConfirmThreshold: 5
    }
  };
  _0x1f4357.canvas.inputRefs = agentInputRefs;
  return enforceContextBudget(_0x1f4357, contextBudget);
}
