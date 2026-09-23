const TASK_TERMINAL_STATUSES = new Set(["success", "succeeded", "completed", "complete", "done", "failed", "fail", "error", "cancelled", "canceled"]);
const TASK_SUCCESS_STATUSES = new Set(["success", "succeeded", "completed", "complete", "done"]);
const TASK_FAILURE_STATUSES = new Set(["failed", "fail", "error"]);
const TASK_CANCELLED_STATUSES = new Set(["cancelled", "canceled"]);
const MAX_TASK_MEDIA_ITEMS = 12;
function getNode(_0x578947 = {}, _0x3b451a = "") {
  const _0x39572d = String(_0x3b451a || "").trim();
  if (_0x39572d) {
    return _0x578947.nodes?.[_0x39572d] || null;
  } else {
    return null;
  }
}
function normalizeTaskStatus(_0x1a5cc0 = "") {
  const _0x39b1c7 = String(_0x1a5cc0 || "").trim().toLowerCase();
  if (_0x39b1c7 === "queued" || _0x39b1c7 === "submitted") {
    return "pending";
  }
  if (_0x39b1c7 === "generating" || _0x39b1c7 === "processing") {
    return "running";
  }
  return _0x39b1c7;
}
function isTerminalTaskStatus(_0x5ad3d5 = "") {
  return TASK_TERMINAL_STATUSES.has(normalizeTaskStatus(_0x5ad3d5));
}
function getNodeTaskStatus(_0x48c38f = {}) {
  return normalizeTaskStatus(_0x48c38f.jobStatus || _0x48c38f.rhTaskStatus || _0x48c38f.asyncTaskStatus || _0x48c38f.textJobStatus || _0x48c38f.videoJobStatus || _0x48c38f.storyboardScript?.jobStatus || (_0x48c38f.isGenerating ? "running" : ""));
}
function getNodeTaskId(_0x2ff279 = {}) {
  return String(_0x2ff279.taskId || _0x2ff279.rhTaskId || _0x2ff279.asyncTaskId || "").trim();
}
function getNodeLabel(_0x1f2a37 = {}, _0x5b0243 = "") {
  const _0x18829d = String(_0x1f2a37.type || "");
  const _0x5afaa3 = _0x18829d.includes("video") ? "视频" : _0x18829d.includes("audio") ? "音频" : _0x18829d.includes("text") ? "文本" : "图片";
  const _0x5c5e03 = String(_0x1f2a37.name || _0x1f2a37.title || "").trim();
  if (_0x5c5e03) {
    return _0x5c5e03 + "（" + _0x5afaa3 + "节点）";
  } else {
    return (_0x5b0243 || "目标") + "（" + _0x5afaa3 + "节点）";
  }
}
function getResultKindFromNode(_0x53a21d = {}) {
  const _0x5acfed = String(_0x53a21d.type || "").toLowerCase();
  if (_0x5acfed.includes("video")) {
    return "video";
  }
  if (_0x5acfed.includes("audio")) {
    return "audio";
  }
  if (_0x5acfed.includes("text")) {
    return "text";
  }
  if (_0x5acfed.includes("image")) {
    return "image";
  }
  return "";
}
function normalizeTaskMediaUrl(_0x3fdaa5 = "") {
  const _0x2b34d6 = String(_0x3fdaa5 || "").trim();
  if (!_0x2b34d6 || /^data:/i.test(_0x2b34d6)) {
    return "";
  }
  return _0x2b34d6;
}
function normalizeImageTaskMediaItem(asset = {}, _0x395825 = "") {
  if (!asset || typeof asset !== "object") {
    return null;
  }
  if (asset.error || asset.status === "failed") {
    return null;
  }
  const taskMediaUrl = normalizeTaskMediaUrl(asset.imageUrl || asset.url || asset.sourceUrl || asset.localPath || asset.displayLocalPath);
  const taskMediaUrl2 = normalizeTaskMediaUrl(asset.thumbUrl || asset.thumbnailUrl || asset.previewUrl || asset.imageUrl || asset.url || taskMediaUrl);
  if (!taskMediaUrl && !taskMediaUrl2) {
    return null;
  }
  return {
    url: taskMediaUrl || taskMediaUrl2,
    thumbUrl: taskMediaUrl2 || taskMediaUrl,
    name: String(asset.name || asset.title || _0x395825 || "").trim()
  };
}
function buildImageTaskMedia(asset = {}, _0x501cdd = "") {
  const nodeLabel = getNodeLabel(asset, _0x501cdd);
  const _0x3ca07e = Array.isArray(asset.images) ? asset.images.map(_0x5c2f87 => normalizeImageTaskMediaItem(_0x5c2f87, nodeLabel)).filter(Boolean).slice(0, MAX_TASK_MEDIA_ITEMS) : [];
  const imageTaskMediaItem = normalizeImageTaskMediaItem({
    imageUrl: asset.imageUrl || asset.url || asset.sourceUrl || asset.localPath || asset.displayLocalPath,
    thumbUrl: asset.thumbUrl || asset.thumbnailUrl || asset.previewUrl,
    name: nodeLabel
  }, nodeLabel);
  const _0x44f381 = _0x3ca07e.length > 0 ? _0x3ca07e : imageTaskMediaItem ? [imageTaskMediaItem] : [];
  if (_0x44f381.length === 0) {
    return null;
  }
  const _0xa73ca5 = _0x44f381[0];
  return {
    kind: "image",
    url: _0xa73ca5.url,
    thumbUrl: _0xa73ca5.thumbUrl,
    name: nodeLabel,
    items: _0x44f381
  };
}
function getTaskErrorText(_0x541b40 = {}, _0x5b4046 = "") {
  return String(_0x541b40.jobError || _0x541b40.rhStatusMessage || _0x541b40.asyncTaskError || _0x541b40.textError || _0x541b40.videoError || _0x541b40.storyboardScript?.jobError || _0x5b4046 || "").trim();
}
function getGenerationResponses(_0x289474 = {}) {
  const _0x104a65 = Array.isArray(_0x289474.results) ? _0x289474.results : Array.isArray(_0x289474.raw?.result?.actions) ? _0x289474.raw.result.actions : [];
  return _0x104a65.flatMap(_0x3e3bad => {
    const _0x3fb7e3 = String(_0x3e3bad?.commandId || "");
    if (_0x3fb7e3 === "generation.run") {
      return [_0x3e3bad];
    }
    if (_0x3fb7e3 !== "generation.runBatch") {
      return [];
    }
    return (Array.isArray(_0x3e3bad?.result?.results) ? _0x3e3bad.result.results : []).map(_0x59eade => ({
      commandId: _0x3fb7e3,
      ok: !TASK_FAILURE_STATUSES.has(normalizeTaskStatus(_0x59eade?.status)),
      result: _0x59eade
    }));
  });
}
function normalizeGenerationResponseStatus(response_31771e = {}) {
  const result = response_31771e.result || {};
  const value = result.value || {};
  const taskStatus = normalizeTaskStatus(result.status || value.status || value.jobStatus || value.result?.status || (response_31771e.ok === false ? "failed" : ""));
  if (taskStatus) {
    return taskStatus;
  }
  if (response_31771e.ok === true && (result.taskId || value.taskId)) {
    return "running";
  }
  return "";
}
function getGenerationResponseNodeId(_0x28be3b = {}) {
  const result = _0x28be3b.result || {};
  return String(result.nodeId || result.targetNodeId || result.value?.nodeId || result.value?.targetNodeId || "").trim();
}
function getGenerationResponseTaskId(_0x12b4ed = {}) {
  const result = _0x12b4ed.result || {};
  const value = result.value || {};
  return String(result.taskId || result.rhTaskId || value.taskId || value.rhTaskId || value.result?.taskId || "").trim();
}
function buildTaskBindingId({
  conversationId = "",
  turnId = "",
  nodeId = "",
  taskId = ""
} = {}) {
  return ["agent-task", conversationId || "conversation", turnId || "turn", nodeId || "node", taskId || "local"].map(_0x456f27 => String(_0x456f27 || "").replace(/[^A-Za-z0-9_-]+/g, "_")).join(":");
}
function getTaskMessageStatus(_0x1df117 = "") {
  const taskStatus = normalizeTaskStatus(_0x1df117);
  if (TASK_SUCCESS_STATUSES.has(taskStatus)) {
    return "success";
  }
  if (TASK_FAILURE_STATUSES.has(taskStatus)) {
    return "failed";
  }
  if (TASK_CANCELLED_STATUSES.has(taskStatus)) {
    return "cancelled";
  }
  if (taskStatus === "pending") {
    return "pending";
  }
  return taskStatus || "running";
}
export function createAgentTaskBindingRuntime({
  store: _0x2585c6,
  sessionStore: _0x52d0b1,
  readCanvasState: _0x3340f4,
  getActiveConversationId: _0x58f29e,
  getCurrentTurnId: _0x502beb,
  formatText: _0x4602d7,
  onBindingsChanged = null
} = {}) {
  if (!_0x52d0b1 || typeof _0x3340f4 !== "function") {
    throw new TypeError("[agentTaskBindingRuntime] sessionStore and readCanvasState are required");
  }
  function _0x25f562(_0x17ff36, _0x234a80 = {}) {
    if (typeof _0x4602d7 === "function") {
      return _0x4602d7(_0x17ff36, _0x234a80);
    } else {
      return _0x17ff36;
    }
  }
  function _0xce4a71({
    node = {},
    nodeId = "",
    status = "",
    error = ""
  } = {}) {
    const taskStatus = normalizeTaskStatus(status);
    const nodeLabel = getNodeLabel(node, nodeId);
    if (TASK_SUCCESS_STATUSES.has(taskStatus)) {
      return _0x25f562("taskCompleted", {
        nodeLabel: nodeLabel
      });
    }
    if (TASK_FAILURE_STATUSES.has(taskStatus)) {
      return _0x25f562("taskFailed", {
        nodeLabel: nodeLabel,
        error: error || _0x25f562("actionExecutionFailed")
      });
    }
    if (TASK_CANCELLED_STATUSES.has(taskStatus)) {
      return _0x25f562("taskCancelled", {
        nodeLabel: nodeLabel
      });
    }
    if (taskStatus === "pending") {
      return _0x25f562("taskPending", {
        nodeLabel: nodeLabel
      });
    }
    return _0x25f562("taskStarted", {
      nodeLabel: nodeLabel
    });
  }
  function _0x243e72({
    binding = {},
    node = {},
    status = "",
    error = ""
  } = {}) {
    const _0x57878d = String(binding.nodeId || binding.targetNodeId || node.id || "").trim();
    const taskMessageStatus = getTaskMessageStatus(status);
    const resultKindFromNode = getResultKindFromNode(node);
    const _0x56a919 = taskMessageStatus === "success" && resultKindFromNode === "image" ? buildImageTaskMedia(node, _0x57878d) : null;
    const _0x110cb0 = {
      nodeId: _0x57878d,
      taskId: String(binding.taskId || "").trim(),
      commandId: String(binding.commandId || "generation.run").trim(),
      status: taskMessageStatus,
      resultKind: resultKindFromNode
    };
    if (_0x56a919) {
      _0x110cb0.media = _0x56a919;
    }
    return {
      role: "assistant",
      status: taskMessageStatus,
      messageType: isTerminalTaskStatus(taskMessageStatus) ? "task_result" : "task_status",
      content: _0xce4a71({
        node: node,
        nodeId: _0x57878d,
        status: taskMessageStatus,
        error: error
      }),
      task: _0x110cb0
    };
  }
  function _0xb5c11a(_0x127327 = {}, {
    turnId = ""
  } = {}) {
    const generationResponseNodeId = getGenerationResponseNodeId(_0x127327);
    if (!generationResponseNodeId) {
      return null;
    }
    const _0x3801a6 = _0x3340f4();
    const node = getNode(_0x3801a6, generationResponseNodeId) || {};
    const generationResponseTaskId = getGenerationResponseTaskId(_0x127327) || getNodeTaskId(node);
    const generationResponseStatus = normalizeGenerationResponseStatus(_0x127327) || getNodeTaskStatus(node);
    if (!generationResponseStatus && !generationResponseTaskId) {
      return null;
    }
    const _0x4a6018 = String(_0x58f29e?.() || "").trim();
    const _0x110221 = String(_0x502beb?.(turnId) || turnId || "").trim();
    return {
      id: buildTaskBindingId({
        conversationId: _0x4a6018,
        turnId: _0x110221,
        nodeId: generationResponseNodeId,
        taskId: generationResponseTaskId
      }),
      conversationId: _0x4a6018,
      turnId: _0x110221,
      nodeId: generationResponseNodeId,
      targetNodeId: generationResponseNodeId,
      taskId: generationResponseTaskId,
      commandId: String(_0x127327.commandId || "generation.run"),
      status: generationResponseStatus || "running",
      notifiedTerminal: false
    };
  }
  function _0x22197b(response_2194bc = {}, {
    node = {},
    status = "",
    error = ""
  } = {}) {
    const _0x1b00c9 = _0x243e72({
      binding: response_2194bc,
      node: node,
      status: status || response_2194bc.status,
      error: error
    });
    _0x52d0b1.pushHistory?.(_0x1b00c9);
    return _0x1b00c9;
  }
  function _0x485f61(_0xedfbf9 = {}, _0x53fb94 = {}) {
    if (!_0xedfbf9?.id || typeof _0x52d0b1.updateTaskBinding !== "function") {
      return null;
    }
    return _0x52d0b1.updateTaskBinding(_0xedfbf9.id, _0x53fb94);
  }
  function _0x2224dd(_0xe435dd = _0x3340f4()) {
    const _0x339ce4 = _0x52d0b1.getTaskBindings?.() || [];
    for (const response_437dd0 of _0x339ce4) {
      if (!response_437dd0?.nodeId || response_437dd0.notifiedTerminal === true) {
        continue;
      }
      const node = getNode(_0xe435dd, response_437dd0.nodeId) || {};
      const nodeTaskStatus = getNodeTaskStatus(node);
      if (!nodeTaskStatus) {
        continue;
      }
      const taskMessageStatus = getTaskMessageStatus(nodeTaskStatus);
      const _0xbad9ae = {
        status: nodeTaskStatus,
        messageStatus: taskMessageStatus,
        taskId: response_437dd0.taskId || getNodeTaskId(node)
      };
      if (isTerminalTaskStatus(nodeTaskStatus)) {
        _0x22197b({
          ...response_437dd0,
          ..._0xbad9ae,
          notifiedTerminal: true
        }, {
          node: node,
          status: nodeTaskStatus,
          error: getTaskErrorText(node)
        });
        _0x485f61(response_437dd0, {
          ..._0xbad9ae,
          notifiedTerminal: true
        });
      } else if (taskMessageStatus !== response_437dd0.messageStatus || nodeTaskStatus !== response_437dd0.status) {
        _0x485f61(response_437dd0, _0xbad9ae);
      }
    }
    onBindingsChanged?.();
  }
  function _0x4757db(_0x4705eb = {}, {
    turnId = ""
  } = {}) {
    const generationResponses = getGenerationResponses(_0x4705eb);
    const _0x2a90b9 = _0x3340f4();
    const _0x234dee = generationResponses.map(_0x2eb2b7 => {
      const response_557499 = _0xb5c11a(_0x2eb2b7, {
        turnId: turnId
      });
      if (!response_557499) {
        return null;
      }
      const node = getNode(_0x2a90b9, response_557499.nodeId) || {};
      const taskStatus = normalizeTaskStatus(response_557499.status || getNodeTaskStatus(node) || "running");
      return {
        response: _0x2eb2b7,
        node: node,
        binding: {
          ...response_557499,
          status: taskStatus,
          messageStatus: getTaskMessageStatus(taskStatus),
          notifiedTerminal: isTerminalTaskStatus(taskStatus)
        }
      };
    }).filter(Boolean);
    const _0x11f948 = typeof _0x52d0b1.upsertTaskBindings === "function" ? _0x52d0b1.upsertTaskBindings(_0x234dee.map(_0x15a767 => _0x15a767.binding)) : _0x234dee.map(_0x407d4e => _0x52d0b1.upsertTaskBinding?.(_0x407d4e.binding) || _0x407d4e.binding);
    const _0x5c510b = _0x234dee.map((_0x4dde68, _0x343930) => _0x22197b(_0x11f948[_0x343930] || _0x4dde68.binding, {
      node: _0x4dde68.node,
      status: _0x4dde68.binding.status,
      error: getTaskErrorText(_0x4dde68.node, _0x4dde68.response.message || _0x4dde68.response.result?.message || "")
    }));
    if (generationResponses.some(_0x3bbfdd => isTerminalTaskStatus(getNodeTaskStatus(getNode(_0x2a90b9, getGenerationResponseNodeId(_0x3bbfdd)) || {})))) {
      _0x2224dd(_0x2a90b9);
    }
    return _0x5c510b;
  }
  function _0x38136e(_0x2f10e0 = "") {
    const _0x34d358 = String(_0x2f10e0 || "").trim();
    const _0x5172b9 = _0x3340f4();
    return (_0x52d0b1.getTaskBindings?.() || []).filter(response_1fa8b3 => {
      if (_0x34d358 && response_1fa8b3.turnId !== _0x34d358) {
        return false;
      }
      if (isTerminalTaskStatus(response_1fa8b3.status)) {
        return false;
      }
      const nodeTaskStatus = getNodeTaskStatus(getNode(_0x5172b9, response_1fa8b3.nodeId) || {});
      return Boolean(response_1fa8b3.taskId || ["pending", "running"].includes(normalizeTaskStatus(nodeTaskStatus)));
    });
  }
  function _0x57965a(_0xe30d44 = []) {
    const set = new Set(_0xe30d44);
    const _0x4394c4 = (_0x52d0b1.getTaskBindings?.() || []).filter(_0x3cf159 => set.has(_0x3cf159.id));
    if (set.size === 0 || _0x4394c4.length !== set.size || _0x4394c4.some(response_35c702 => !isTerminalTaskStatus(response_35c702.status))) {
      return {
        settled: false,
        allSucceeded: false,
        bindings: _0x4394c4
      };
    }
    const _0x1e62b6 = _0x4394c4.every(response_29a82f => TASK_SUCCESS_STATUSES.has(normalizeTaskStatus(response_29a82f.status)));
    const response_5ab5f5 = _0x1e62b6 ? null : _0x4394c4.find(response_5623d5 => !TASK_SUCCESS_STATUSES.has(normalizeTaskStatus(response_5623d5.status))) || null;
    const _0x533c8c = _0x3340f4();
    return {
      settled: true,
      allSucceeded: _0x1e62b6,
      bindings: _0x4394c4,
      failedBinding: response_5ab5f5,
      failureMessage: response_5ab5f5 ? _0xce4a71({
        node: getNode(_0x533c8c, response_5ab5f5.nodeId) || {},
        nodeId: response_5ab5f5.nodeId,
        status: response_5ab5f5.status || "failed"
      }) : ""
    };
  }
  let _0x30c5dc = false;
  let _0x466ccb = null;
  function _0x4631a9() {
    if (_0x30c5dc) {
      return;
    }
    _0x30c5dc = true;
    if (typeof _0x2585c6?.subscribeSelector === "function") {
      _0x466ccb = _0x2585c6.subscribeSelector(_0x1e5dfb => Number(_0x1e5dfb?._persistRev || 0), () => _0x2224dd(_0x3340f4()));
    } else if (typeof _0x2585c6?.subscribeRaw === "function") {
      _0x466ccb = _0x2585c6.subscribeRaw(_0x58b9c7 => _0x2224dd(_0x58b9c7 || _0x3340f4()));
    } else if (typeof _0x2585c6?.subscribe === "function") {
      _0x466ccb = _0x2585c6.subscribe(_0x252dc9 => _0x2224dd(_0x252dc9 || _0x3340f4()));
    }
  }
  return Object.freeze({
    getPending: _0x38136e,
    getSettlement: _0x57965a,
    registerExecution: _0x4757db,
    start: _0x4631a9,
    sync: _0x2224dd,
    dispose() {
      _0x466ccb?.();
      _0x466ccb = null;
      _0x30c5dc = false;
    }
  });
}
