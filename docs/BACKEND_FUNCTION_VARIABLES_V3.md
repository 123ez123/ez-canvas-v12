# Backend Function Variable Map V3

这是从 Nuitka 结构化常量中恢复出的函数局部变量/参数候选。**它不是原始 Python 签名**：`co_varnames` 同时包含参数和局部变量。为了避免猜错，只有当模块的基础函数数量与尾部变量元组数量完全一致时才自动一一配对。

- 后端模块：94
- 基础函数名：1355
- 可保守一一配对模块：41
- 可配对函数：317

## 示例

### `backend.services.bailian_proxy_headers`
- `bailian_generation_headers` → `api_url, parsed, host, official`

### `backend.services.canvas_collaboration.assets`
- `asset_source` → `db, directory, room, key, record, stat`
- `describe_source` → `path, stat, mime`
- `file_hash` → `path, hasher, source, block`
- `register_source` → `db, room, path, prepared, stat, mime, previous, key, after, occupied`
- `source_mime` → `path`
- `transfer_asset` → `db, directory, data, room, key, action, target, partial, record, offset, source, length, chunk, size, mime, current, occupied, output`
- `validate_media` → `size, mime`

### `backend.services.canvas_collaboration.discussions`
- `command` → `db, room, actor, member, entry, data, now, action, node_id, rows, row, graph, node, comment_id, body, mentions, thread, previous, members, root, preview, resolved`
- `graph_activity` → `db, room, actor, name, changes, now, kind, predicate, nodes`
- `initialize` → `db`
- `read_summary` → `db, room, summaries, activity, item`
- `record` → `db, room, actor, name, kind, nodes, now, mentions, preview`
- `revision` → `db, room`

### `backend.services.canvas_collaboration.document`
- `apply_changes` → `graph, changes, result, touched, change, kind, key, before, after, current`
- `asset_ids` → `value, child`
- `require` → `condition, code, message, status`
- `valid_id` → `value`
- `validate_graph` → `graph, kind, key, entity, field, parent, seen`
- `validate_value` → `value, depth, key, item, normalized`

### `backend.services.canvas_collaboration.edit_leases`
- `renew_edit_leases` → `service, room, actor, client, editing, role, now, locks, key, lease`
- `update_edit_lease` → `service, db, room, actor, client, member, entry, data, ids, edit_id, locks, owned, person, key, nodes, now, lease, job`

### `backend.services.canvas_collaboration.field_merge`
- `merge_fields` → `before, after, current, result, key, value`

### `backend.services.canvas_collaboration.geometry_presence`
- `read_geometry_preview` → `service, room, actor, client, geometry, result, node_id, patch, lease, values`

### `backend.services.canvas_collaboration.host_identity`
- `new_identity` → `x509, hashes, serialization, ec, NameOID, key, subject, now, cert`
- `persistent_host_identity` → `data_dir, directory, path, descriptor, db, row, value`

### `backend.services.canvas_collaboration.host_ports`
- `bind_host_server` → `server_type, handler, bind_host, saved_port, replace_port, error, port`
- `candidate_ports` → `exclude, low, high, ports`
- `dynamic_port_range` → `output, values, start, count, source`
- `port_conflict` → `port, owners, pids, line, fields, row, label, message, error`
- `system_output` → `tool, arguments, executable`

### `backend.services.canvas_collaboration.media_blocks`
- `__init__` → `self, max_bytes`
- `discard` → `self, connection, key`
- `get` → `self, key, value`
- `put` → `self, key, value, previous, _, removed`

### `backend.services.canvas_collaboration.snapshots`
- `__init__` → `self`
- `create` → `self, actor, client, room, revision, graph, text, pages, key`
- `read` → `self, actor, data, entry, index`

### `backend.services.canvas_collaboration.upload_finalization`
- `commit_upload` → `db, directory, data, prepared, path, size, mtime, stat`
- `prepare_upload` → `directory, data, key, size, mime, path, stat`
