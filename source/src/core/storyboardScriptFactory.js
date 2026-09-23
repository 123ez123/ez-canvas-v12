import { t } from "../i18n/index.js";
export const STORYBOARD_SCRIPT_NODE_TYPE = "storyboard-script";
export const STORYBOARD_SCRIPT_DEFAULT_NAME = "分镜脚本";
export const STORYBOARD_SCRIPT_DEFAULT_VIEW_MODE = "list";
export const STORYBOARD_SCRIPT_DEFAULT_MEDIA_MODE = "image";
export const STORYBOARD_SCRIPT_TEXT_PROVIDER = "volcengine";
export const STORYBOARD_SCRIPT_TEXT_MODEL = "volcengine/doubao-seed-2-0-lite-260428";
export const STORYBOARD_SCRIPT_DEFAULT_SIZE = Object.freeze({
  width: 1024,
  height: 576
});
function storyboardScriptText(_0x1cd67f, _0x47ec2c = {}) {
  return t("storyboardScript." + _0x1cd67f, _0x47ec2c);
}
export function getStoryboardScriptDefaultName() {
  return storyboardScriptText("defaultName");
}
const STORYBOARD_SCRIPT_COLUMN_LABELS = Object.freeze(["镜号", "时长", "景别", "场景", "画面描述", "角色", "角色描述", "角色动作", "情绪", "角色图", "参考", "图片提示词", "视频提示词", "对白", "音效"]);
export const STORYBOARD_SCRIPT_COLUMNS = Object.freeze(STORYBOARD_SCRIPT_COLUMN_LABELS.map(_0x367421 => Object.freeze({
  key: _0x367421,
  label: _0x367421
})));
export const STORYBOARD_SCRIPT_TABLE_EXPORT_MIME = "text/csv;charset=utf-8";
const STORYBOARD_SCRIPT_IMAGE_MODE_COLUMN_KEYS = new Set(["镜号", "时长", "景别", "场景", "画面描述", "角色描述", "角色动作", "情绪", "角色图", "参考", "图片提示词"]);
const STORYBOARD_SCRIPT_VIDEO_MODE_COLUMN_KEYS = new Set(["镜号", "时长", "景别", "场景", "画面描述", "角色描述", "角色动作", "情绪", "角色图", "参考", "视频提示词", "对白", "音效"]);
const STORYBOARD_SCRIPT_ALWAYS_VISIBLE_COLUMN_KEYS = new Set(["镜号"]);
const STORYBOARD_SCRIPT_VIEW_MODES = new Set(["list", "card"]);
const STORYBOARD_SCRIPT_MEDIA_MODES = new Set(["image", "video"]);
const STORYBOARD_SCRIPT_SCHEMA_VERSION = "storyboard-script.v1";
export function normalizeStoryboardScriptViewMode(_0x3d1bcc) {
  const _0x439c29 = String(_0x3d1bcc || "").trim();
  if (STORYBOARD_SCRIPT_VIEW_MODES.has(_0x439c29)) {
    return _0x439c29;
  } else {
    return STORYBOARD_SCRIPT_DEFAULT_VIEW_MODE;
  }
}
export function normalizeStoryboardScriptMediaMode(_0x59601c) {
  const _0x5280cf = String(_0x59601c || "").trim();
  if (STORYBOARD_SCRIPT_MEDIA_MODES.has(_0x5280cf)) {
    return _0x5280cf;
  } else {
    return STORYBOARD_SCRIPT_DEFAULT_MEDIA_MODE;
  }
}
function getStoryboardScriptAllowedColumnKeys(_0x578e61) {
  if (normalizeStoryboardScriptMediaMode(_0x578e61) === "video") {
    return STORYBOARD_SCRIPT_VIDEO_MODE_COLUMN_KEYS;
  } else {
    return STORYBOARD_SCRIPT_IMAGE_MODE_COLUMN_KEYS;
  }
}
function hasStoryboardScriptColumnValue(_0x11b2c3, _0x4ae530) {
  const _0x5c0a41 = String(_0x4ae530 || "");
  return (Array.isArray(_0x11b2c3) ? _0x11b2c3 : []).some(_0x15dfc6 => {
    if (!_0x15dfc6 || typeof _0x15dfc6 !== "object" || Array.isArray(_0x15dfc6)) {
      return false;
    }
    return formatTableCellValue(_0x15dfc6[_0x5c0a41]).trim().length > 0;
  });
}
export function getStoryboardScriptDisplayColumns({
  mediaMode = STORYBOARD_SCRIPT_DEFAULT_MEDIA_MODE,
  rows = []
} = {}) {
  const storyboardScriptAllowedColumnKeys = getStoryboardScriptAllowedColumnKeys(mediaMode);
  const _0x4b65c2 = Array.isArray(rows) ? rows : normalizeStoryboardScriptRows(rows);
  return STORYBOARD_SCRIPT_COLUMNS.filter(_0x142026 => {
    if (!storyboardScriptAllowedColumnKeys.has(_0x142026.key)) {
      return false;
    }
    if (STORYBOARD_SCRIPT_ALWAYS_VISIBLE_COLUMN_KEYS.has(_0x142026.key)) {
      return true;
    }
    return hasStoryboardScriptColumnValue(_0x4b65c2, _0x142026.key);
  });
}
export function normalizeStoryboardScriptSelectedRowIndexes(_0x3df103, _0x44978d = 0) {
  if (!Array.isArray(_0x3df103)) {
    return [];
  }
  const _0x3ac6f9 = Number.isFinite(_0x44978d) ? Math.max(0, Math.trunc(_0x44978d)) : 0;
  const set = new Set();
  const _0x69a533 = [];
  _0x3df103.forEach(_0x2f73eb => {
    const _0x561ad8 = Number(_0x2f73eb);
    if (!Number.isInteger(_0x561ad8) || _0x561ad8 < 0 || _0x561ad8 >= _0x3ac6f9) {
      return;
    }
    if (set.has(_0x561ad8)) {
      return;
    }
    set.add(_0x561ad8);
    _0x69a533.push(_0x561ad8);
  });
  return _0x69a533;
}
function parseJsonRows(_0x3f7868) {
  if (typeof _0x3f7868 !== "string") {
    return _0x3f7868;
  }
  const _0x3aca28 = _0x3f7868.trim();
  if (!_0x3aca28) {
    return [];
  }
  try {
    return JSON.parse(_0x3aca28);
  } catch {
    return [];
  }
}
function parseJsonObject(_0x4714ba) {
  if (_0x4714ba && typeof _0x4714ba === "object" && !Array.isArray(_0x4714ba)) {
    return _0x4714ba;
  }
  if (typeof _0x4714ba !== "string") {
    return null;
  }
  const _0x432816 = _0x4714ba.trim();
  if (!_0x432816) {
    return null;
  }
  try {
    const _0x51cc3c = JSON.parse(_0x432816);
    if (_0x51cc3c && typeof _0x51cc3c === "object" && !Array.isArray(_0x51cc3c)) {
      return _0x51cc3c;
    } else {
      return null;
    }
  } catch {
    return null;
  }
}
function pickRowsContainer(_0x4a4cc8) {
  const jsonRows = parseJsonRows(_0x4a4cc8);
  if (Array.isArray(jsonRows)) {
    return jsonRows;
  }
  if (!jsonRows || typeof jsonRows !== "object") {
    return [];
  }
  if (Array.isArray(jsonRows.rows)) {
    return jsonRows.rows;
  }
  if (Array.isArray(jsonRows.shots)) {
    return jsonRows.shots;
  }
  if (Array.isArray(jsonRows.scenes)) {
    return jsonRows.scenes;
  }
  if (Array.isArray(jsonRows.items)) {
    return jsonRows.items;
  }
  return [];
}
function normalizeFiniteNumber(_0x488f04) {
  const _0x1f8572 = Number(_0x488f04);
  if (Number.isFinite(_0x1f8572)) {
    return _0x1f8572;
  } else {
    return null;
  }
}
function normalizePositiveDimension(_0x53636d, _0x4ba612) {
  const _0x44ba35 = Number(_0x53636d);
  if (Number.isFinite(_0x44ba35) && _0x44ba35 > 0) {
    return _0x44ba35;
  } else {
    return _0x4ba612;
  }
}
export function resolveStoryboardScriptResizeMinSize(_0x4d4b56 = {}) {
  return {
    width: normalizePositiveDimension(_0x4d4b56?.resizeMinWidth, STORYBOARD_SCRIPT_DEFAULT_SIZE.width),
    height: normalizePositiveDimension(_0x4d4b56?.resizeMinHeight, STORYBOARD_SCRIPT_DEFAULT_SIZE.height)
  };
}
function parseClockDurationSeconds(_0x3d261c) {
  const _0x49ccc5 = String(_0x3d261c || "").trim().split(":");
  if (_0x49ccc5.length < 2 || _0x49ccc5.length > 3) {
    return null;
  }
  const _0x2c7181 = _0x49ccc5.map(_0x4be76a => Number(_0x4be76a));
  if (_0x2c7181.some(_0x48e3e0 => !Number.isFinite(_0x48e3e0) || _0x48e3e0 < 0)) {
    return null;
  }
  if (_0x2c7181.length === 2) {
    return _0x2c7181[0] * 60 + _0x2c7181[1];
  }
  return _0x2c7181[0] * 3600 + _0x2c7181[1] * 60 + _0x2c7181[2];
}
function parseDurationSeconds(_0x538c5f) {
  const finiteNumber = normalizeFiniteNumber(_0x538c5f);
  if (finiteNumber != null) {
    return finiteNumber;
  }
  const _0x5972dc = String(_0x538c5f || "").trim();
  if (!_0x5972dc) {
    return null;
  }
  const clockDurationSeconds = parseClockDurationSeconds(_0x5972dc);
  if (clockDurationSeconds != null) {
    return clockDurationSeconds;
  }
  const _0x979c37 = [..._0x5972dc.matchAll(/\d+(?:\.\d+)?/g)].map(_0x440f57 => Number(_0x440f57[0]));
  if (_0x979c37.length === 0) {
    return null;
  }
  const _0x5df859 = /[-~～—–至到]/.test(_0x5972dc) && _0x979c37.length >= 2;
  if (_0x5df859) {
    return (_0x979c37[0] + _0x979c37[1]) / 2;
  }
  return _0x979c37[0];
}
function getRowsTotalDurationSeconds(_0xe2dc18) {
  const _0x427ea7 = _0xe2dc18.reduce((_0x33ec69, _0x584c02) => {
    const durationSeconds = parseDurationSeconds(_0x584c02?.时长 ?? _0x584c02?.duration ?? _0x584c02?.durationText);
    if (durationSeconds == null) {
      return _0x33ec69;
    } else {
      return _0x33ec69 + durationSeconds;
    }
  }, 0);
  if (_0x427ea7 > 0) {
    return Number(_0x427ea7.toFixed(3));
  } else {
    return null;
  }
}
export function normalizeStoryboardScriptRows(_0x598bb1) {
  return pickRowsContainer(_0x598bb1).filter(_0x257a6d => _0x257a6d && typeof _0x257a6d === "object" && !Array.isArray(_0x257a6d)).map(_0x722489 => {
    const sceneTags = _0x722489.场景 ?? _0x722489.场景标签 ?? _0x722489.sceneTags ?? _0x722489.scene ?? _0x722489.location;
    if (sceneTags == null) {
      return {
        ..._0x722489
      };
    } else {
      return {
        ..._0x722489,
        场景: sceneTags
      };
    }
  });
}
function formatTableCellValue(_0x2c9c68) {
  if (_0x2c9c68 == null) {
    return "";
  }
  if (typeof _0x2c9c68 === "string") {
    return _0x2c9c68;
  }
  if (typeof _0x2c9c68 === "number" || typeof _0x2c9c68 === "boolean") {
    return String(_0x2c9c68);
  }
  try {
    return JSON.stringify(_0x2c9c68);
  } catch {
    return String(_0x2c9c68);
  }
}
function escapeCsvCell(_0x5d735d) {
  const _0x5f3769 = formatTableCellValue(_0x5d735d).replace(/\r\n?/g, "\n");
  if (!/[",\n]/.test(_0x5f3769)) {
    return _0x5f3769;
  }
  return "\"" + _0x5f3769.replace(/"/g, "\"\"") + "\"";
}
export function serializeStoryboardScriptRowsToCsv(_0x4bfae8, _0x3d008 = STORYBOARD_SCRIPT_COLUMNS) {
  const storyboardScriptRows = normalizeStoryboardScriptRows(_0x4bfae8);
  const _0x5ca83d = Array.isArray(_0x3d008) && _0x3d008.length ? _0x3d008 : STORYBOARD_SCRIPT_COLUMNS;
  const _0x3a8fea = _0x5ca83d.map(_0x23eab0 => String(_0x23eab0?.key || ""));
  const _0x4755a8 = _0x5ca83d.map(_0x504efe => _0x504efe?.label || _0x504efe?.key || "");
  const _0xa4dd58 = [_0x4755a8.map(escapeCsvCell).join(","), ...storyboardScriptRows.map(_0x2cb378 => _0x3a8fea.map(_0x5c5640 => escapeCsvCell(_0x2cb378?.[_0x5c5640])).join(","))];
  return "﻿" + _0xa4dd58.join("\r\n") + "\r\n";
}
export function buildCanonicalStoryboardScriptJson(_0xad9ab0 = {}) {
  const _0x1456a2 = _0xad9ab0 && typeof _0xad9ab0 === "object" && !Array.isArray(_0xad9ab0) ? _0xad9ab0 : {
    rows: _0xad9ab0
  };
  const jsonObject = parseJsonObject(_0x1456a2.rawJson);
  const _0x377940 = Array.isArray(_0x1456a2.rows) ? _0x1456a2.rows : jsonObject ? jsonObject : _0x1456a2;
  const storyboardScriptRows = normalizeStoryboardScriptRows(_0x377940);
  const _0xa35feb = _0x1456a2.detectedIntent && typeof _0x1456a2.detectedIntent === "object" ? _0x1456a2.detectedIntent : jsonObject?.detectedIntent && typeof jsonObject.detectedIntent === "object" ? jsonObject.detectedIntent : {};
  const _0x1eb377 = {
    ..._0xa35feb,
    shotCount: storyboardScriptRows.length
  };
  const rowsTotalDurationSeconds = getRowsTotalDurationSeconds(storyboardScriptRows);
  if (rowsTotalDurationSeconds != null) {
    _0x1eb377.totalDurationSeconds = rowsTotalDurationSeconds;
  } else {
    const finiteNumber = normalizeFiniteNumber(_0xa35feb.totalDurationSeconds);
    if (finiteNumber != null) {
      _0x1eb377.totalDurationSeconds = finiteNumber;
    }
  }
  const storyboardScriptDefaultName = String(_0x1456a2.title || jsonObject?.title || "").trim() || getStoryboardScriptDefaultName();
  const _0x35ab40 = {
    schemaVersion: STORYBOARD_SCRIPT_SCHEMA_VERSION,
    title: storyboardScriptDefaultName,
    detectedIntent: _0x1eb377,
    rows: storyboardScriptRows
  };
  const _0x22a346 = Array.isArray(_0x1456a2.warnings) ? _0x1456a2.warnings : Array.isArray(jsonObject?.warnings) ? jsonObject.warnings : [];
  if (_0x22a346.length > 0) {
    _0x35ab40.warnings = [..._0x22a346];
  }
  return _0x35ab40;
}
export function serializeCanonicalStoryboardScriptJson(_0x2599b2 = {}) {
  return JSON.stringify(buildCanonicalStoryboardScriptJson(_0x2599b2), null, 2);
}
export function createDefaultStoryboardScriptState(_0x5e05d0 = {}) {
  if (typeof _0x5e05d0 === "string") {
    const storyboardScriptRows = normalizeStoryboardScriptRows(_0x5e05d0);
    const _0x5a986c = serializeCanonicalStoryboardScriptJson({
      rawJson: _0x5e05d0,
      rows: storyboardScriptRows
    });
    return {
      version: 1,
      viewMode: STORYBOARD_SCRIPT_DEFAULT_VIEW_MODE,
      mediaMode: STORYBOARD_SCRIPT_DEFAULT_MEDIA_MODE,
      rawJson: _0x5e05d0,
      canonicalJson: _0x5a986c,
      rows: storyboardScriptRows,
      selectedRowIndexes: [],
      selectionMode: false
    };
  }
  const _0x515f14 = _0x5e05d0 && typeof _0x5e05d0 === "object" ? _0x5e05d0 : {};
  const _0x1de360 = typeof _0x515f14.rawJson === "string" ? _0x515f14.rawJson : "";
  const _0x45dead = Array.isArray(_0x515f14.rows) ? _0x515f14.rows : _0x1de360 ? _0x1de360 : [];
  const storyboardScriptRows = normalizeStoryboardScriptRows(_0x45dead);
  const canonicalStoryboardScriptJson = buildCanonicalStoryboardScriptJson({
    ..._0x515f14,
    rawJson: _0x1de360,
    rows: storyboardScriptRows
  });
  return {
    ..._0x515f14,
    version: 1,
    viewMode: normalizeStoryboardScriptViewMode(_0x515f14.viewMode),
    mediaMode: normalizeStoryboardScriptMediaMode(_0x515f14.mediaMode),
    rawJson: _0x1de360,
    canonicalJson: JSON.stringify(canonicalStoryboardScriptJson, null, 2),
    rows: storyboardScriptRows,
    title: canonicalStoryboardScriptJson.title,
    detectedIntent: canonicalStoryboardScriptJson.detectedIntent,
    selectedRowIndexes: normalizeStoryboardScriptSelectedRowIndexes(_0x515f14.selectedRowIndexes, storyboardScriptRows.length),
    selectionMode: _0x515f14.selectionMode === true
  };
}
export function createStoryboardScriptNodeData({
  id: _0x5812fd,
  x = 0,
  y = 0,
  width = STORYBOARD_SCRIPT_DEFAULT_SIZE.width,
  height = STORYBOARD_SCRIPT_DEFAULT_SIZE.height,
  name = getStoryboardScriptDefaultName(),
  storyboardScript = {}
} = {}) {
  const positiveDimension = normalizePositiveDimension(width, STORYBOARD_SCRIPT_DEFAULT_SIZE.width);
  const positiveDimension2 = normalizePositiveDimension(height, STORYBOARD_SCRIPT_DEFAULT_SIZE.height);
  return {
    id: _0x5812fd,
    type: STORYBOARD_SCRIPT_NODE_TYPE,
    x: x,
    y: y,
    width: positiveDimension,
    height: positiveDimension2,
    resizeMinWidth: positiveDimension,
    resizeMinHeight: positiveDimension2,
    name: name,
    storyboardScript: createDefaultStoryboardScriptState(storyboardScript)
  };
}
