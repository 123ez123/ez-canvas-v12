import { AGENT_SKILL_AUTHORING_TARGET_KIND, createAvailableAgentSkillId, isAgentSkillAuthoringCancelMessage, isAgentSkillAuthoringIntent, requestNormalizedAgentSkillDraft } from "./agentSkillAuthoring.js";
const TEXT = Object.freeze({
  "zh-CN": Object.freeze({
    canceled: "已取消创建 Skill。",
    created: "已创建 Skill「{title}」（${id}）。现在可以直接说“用 ${id} …”来使用。",
    duplicate: "Skill「${id}」已经存在，我没有覆盖它。可以换一个名称，或在 Skill 管理中编辑现有版本。",
    unavailable: "当前无法保存 Skill，请确认正在桌面版中运行并重试。",
    refreshFailed: "Skill 已保存，但列表刷新失败。请打开 Skill 管理器点击刷新。",
    failed: "Skill 创建失败，请重试。",
    stopped: "Skill 创建已停止。"
  }),
  "en-US": Object.freeze({
    canceled: "Skill creation cancelled.",
    created: "Created Skill “{title}” (${id}). You can now say “Use ${id} …”.",
    duplicate: "Skill ${id} already exists, so it was not overwritten. Choose another name or edit the existing Skill in Skill management.",
    unavailable: "Skills cannot be saved right now. Make sure the desktop app is running and try again.",
    refreshFailed: "The Skill was saved, but the list could not refresh. Open Skill management and refresh it.",
    failed: "Skill creation failed. Please try again.",
    stopped: "Skill creation stopped."
  })
});
function normalizeLocale(_0x26c568 = "") {
  if (String(_0x26c568 || "").toLowerCase().startsWith("en")) {
    return "en-US";
  } else {
    return "zh-CN";
  }
}
function formatText(_0x1c84e7, _0x4a0cbe = {}, _0x57e279 = "zh-CN") {
  return (TEXT[normalizeLocale(_0x57e279)]?.[_0x1c84e7] || TEXT["zh-CN"][_0x1c84e7] || _0x1c84e7).replace(/\{(\w+)\}/g, (_0xe3ce3d, _0x5056d8) => String(_0x4a0cbe[_0x5056d8] ?? ""));
}
function compactExistingSkills(_0x73c71a) {
  return (_0x73c71a?.listSkills?.() || _0x73c71a?.listCatalog?.() || []).map((_0x4b788c = {}) => ({
    id: String(_0x4b788c.id || "").trim(),
    title: String(_0x4b788c.title || _0x4b788c.id || "").trim().slice(0, 120)
  })).filter(_0x4364d7 => _0x4364d7.id).slice(0, 100);
}
export function createAgentSkillAuthoringRuntime({
  sessionStore: _0x1101f2,
  skillRegistry = null,
  author = null,
  saveSkill = null,
  localeProvider = () => "zh-CN",
  isActiveRun = () => true
} = {}) {
  const _0x2a8292 = () => typeof author === "function" && typeof saveSkill === "function";
  const _0x4eb42b = () => {
    const _0x4c1ca1 = _0x1101f2?.getPendingClarification?.();
    if (_0x4c1ca1?.targetKind === AGENT_SKILL_AUTHORING_TARGET_KIND) {
      return _0x4c1ca1;
    } else {
      return null;
    }
  };
  const _0x5267e4 = (_0x291f3b, _0x2806bf, _0x19ac98) => {
    _0x1101f2?.pushHistory?.({
      role: "assistant",
      status: _0x2806bf,
      content: _0x19ac98,
      turnId: _0x291f3b
    });
    _0x1101f2?.setCurrentRun?.({
      id: _0x291f3b,
      status: _0x2806bf,
      stopped: false
    });
  };
  const _0x4ae8b7 = () => ({
    ok: false,
    status: "stopped",
    reply: formatText("stopped", {}, localeProvider?.()),
    responseChannel: "skill.authoring"
  });
  async function _0x4b707e({
    message = "",
    originalMessage = message,
    clarificationAnswer = "",
    runId = "",
    signal = null
  } = {}) {
    _0x1101f2?.recordTrace?.({
      type: "agent_turn_routed",
      channel: "skill.authoring",
      reason: clarificationAnswer ? "skill-authoring-continuation" : "skill-authoring-request"
    });
    let response_3a32b4;
    try {
      response_3a32b4 = await requestNormalizedAgentSkillDraft({
        author: author,
        payload: {
          operation: "create",
          message: message,
          originalMessage: originalMessage,
          clarificationAnswer: clarificationAnswer,
          history: _0x1101f2?.getHistory?.() || [],
          existingSkills: compactExistingSkills(skillRegistry),
          signal: signal,
          onTrace: _0x4b6340 => _0x1101f2?.recordTrace?.(_0x4b6340)
        },
        onTrace: _0x9b0fa => _0x1101f2?.recordTrace?.(_0x9b0fa)
      });
    } catch (error_7e0163) {
      response_3a32b4 = {
        ok: false,
        status: "failed",
        errorCode: "SKILL_AUTHORING_FAILED",
        message: error_7e0163?.message || formatText("failed", {}, localeProvider?.())
      };
    }
    if (!isActiveRun(runId)) {
      return _0x4ae8b7();
    }
    if (response_3a32b4.status === "need_clarification") {
      _0x1101f2?.setPendingClarification?.({
        originalMessage: String(originalMessage || message).trim(),
        question: response_3a32b4.question,
        reply: response_3a32b4.reply || response_3a32b4.question,
        options: response_3a32b4.options || [],
        targetKind: AGENT_SKILL_AUTHORING_TARGET_KIND
      });
      _0x5267e4(runId, "need_clarification", response_3a32b4.question);
      return {
        ok: true,
        status: "need_clarification",
        reply: response_3a32b4.reply || response_3a32b4.question,
        question: response_3a32b4.question,
        options: response_3a32b4.options || [],
        responseChannel: "skill.authoring"
      };
    }
    if (!response_3a32b4.ok) {
      const message2 = response_3a32b4.message || formatText("failed", {}, localeProvider?.());
      _0x5267e4(runId, "failed", message2);
      return {
        ok: false,
        status: "failed",
        reply: message2,
        errorCode: response_3a32b4.errorCode,
        responseChannel: "skill.authoring"
      };
    }
    const _0x367a41 = compactExistingSkills(skillRegistry).map(_0x55405d => _0x55405d.id);
    const availableAgentSkillId = createAvailableAgentSkillId(response_3a32b4.definition.id, _0x367a41);
    if (availableAgentSkillId !== response_3a32b4.definition.id) {
      _0x1101f2?.recordTrace?.({
        type: "agent_skill_duplicate_id_repaired",
        requestedId: response_3a32b4.definition.id,
        skillId: availableAgentSkillId
      });
    }
    let _0xf6ee94 = {
      mode: "create",
      ...response_3a32b4.definition,
      id: availableAgentSkillId
    };
    let _0x24c730;
    try {
      _0x24c730 = await saveSkill(_0xf6ee94);
      if (_0x24c730?.errorCode === "SKILL_ALREADY_INSTALLED") {
        const availableAgentSkillId2 = createAvailableAgentSkillId(_0xf6ee94.id, [..._0x367a41, _0xf6ee94.id]);
        _0x1101f2?.recordTrace?.({
          type: "agent_skill_duplicate_id_repaired",
          requestedId: _0xf6ee94.id,
          skillId: availableAgentSkillId2,
          reason: "save-race"
        });
        _0xf6ee94 = {
          ..._0xf6ee94,
          id: availableAgentSkillId2
        };
        _0x24c730 = await saveSkill(_0xf6ee94);
      }
    } catch (error_486e32) {
      _0x24c730 = {
        success: false,
        errorCode: "SKILL_SAVE_FAILED",
        message: error_486e32?.message
      };
    }
    if (!isActiveRun(runId)) {
      return _0x4ae8b7();
    }
    if (_0x24c730?.success === true) {
      const text = formatText("created", {
        id: _0xf6ee94.id,
        title: _0xf6ee94.title || _0xf6ee94.id
      }, localeProvider?.());
      _0x1101f2?.clearPendingClarification?.();
      _0x1101f2?.recordTrace?.({
        type: "agent_skill_created",
        skillId: _0xf6ee94.id,
        source: "conversation"
      });
      _0x5267e4(runId, "success", text);
      return {
        ok: true,
        status: "success",
        reply: text,
        skill: _0xf6ee94,
        responseChannel: "skill.authoring"
      };
    }
    const _0x115656 = String(_0x24c730?.errorCode || "SKILL_SAVE_FAILED");
    const _0x265401 = _0x115656 === "SKILL_ALREADY_INSTALLED" ? "duplicate" : _0x115656 === "SKILL_SAVE_UNAVAILABLE" ? "unavailable" : _0x115656 === "SKILL_REFRESH_AFTER_SAVE_FAILED" ? "refreshFailed" : "failed";
    const text = formatText(_0x265401, {
      id: _0xf6ee94.id
    }, localeProvider?.());
    _0x5267e4(runId, "failed", text);
    return {
      ok: false,
      status: "failed",
      reply: text,
      errorCode: _0x115656,
      responseChannel: "skill.authoring"
    };
  }
  async function _0x24c14e({
    answer = "",
    pending = _0x4eb42b(),
    runId = "",
    signal = null
  } = {}) {
    if (!pending) {
      return null;
    }
    if (isAgentSkillAuthoringCancelMessage(answer)) {
      const text = formatText("canceled", {}, localeProvider?.());
      _0x5267e4(runId, "cancelled", text);
      return {
        ok: true,
        status: "cancelled",
        reply: text,
        responseChannel: "skill.authoring"
      };
    }
    return _0x4b707e({
      message: answer,
      originalMessage: pending.originalMessage,
      clarificationAnswer: answer,
      runId: runId,
      signal: signal
    });
  }
  return {
    isAvailable: _0x2a8292,
    matches: _0x4334bc => _0x2a8292() && isAgentSkillAuthoringIntent(_0x4334bc),
    getPending: _0x4eb42b,
    run: _0x4b707e,
    answer: _0x24c14e
  };
}
