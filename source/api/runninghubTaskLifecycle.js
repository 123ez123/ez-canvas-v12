import { resolveJobStatusFromTaskStatus } from "../src/core/generationTaskLifecycle.js";
const RUNNINGHUB_PENDING_STATUSES = new Set(["running", "pending", "queued", "processing", "submitted", "waiting"]);
function collectRunningHubTaskStatuses(response_1ff926, _0x139537, _0x63c4fe) {
  if (!response_1ff926 || typeof response_1ff926 !== "object" || _0x63c4fe.has(response_1ff926)) {
    return;
  }
  _0x63c4fe.add(response_1ff926);
  if (Array.isArray(response_1ff926)) {
    response_1ff926.forEach(_0x566858 => collectRunningHubTaskStatuses(_0x566858, _0x139537, _0x63c4fe));
    return;
  }
  [response_1ff926.status, response_1ff926.taskStatus, response_1ff926.task_status].map(_0x1e0d43 => String(_0x1e0d43 || "").trim()).filter(Boolean).forEach(_0x5df554 => _0x139537.push(_0x5df554));
  [response_1ff926.data, response_1ff926.result, response_1ff926.results, response_1ff926.output, response_1ff926.response].forEach(_0x3d680c => collectRunningHubTaskStatuses(_0x3d680c, _0x139537, _0x63c4fe));
}
export function resolveRunningHubTaskLifecycleStatus(_0x470e08) {
  const _0xf8696a = [];
  collectRunningHubTaskStatuses(_0x470e08, _0xf8696a, new Set());
  const _0x20d1e1 = _0xf8696a.map(_0x5f8d76 => resolveJobStatusFromTaskStatus(_0x5f8d76, null)).filter(Boolean);
  if (_0x20d1e1.includes("cancelled")) {
    return "cancelled";
  }
  if (_0x20d1e1.includes("error")) {
    return "error";
  }
  if (_0x20d1e1.includes("success")) {
    return "success";
  }
  if (_0xf8696a.some(_0x38318d => RUNNINGHUB_PENDING_STATUSES.has(String(_0x38318d).trim().toLowerCase()))) {
    return "running";
  }
  return "";
}