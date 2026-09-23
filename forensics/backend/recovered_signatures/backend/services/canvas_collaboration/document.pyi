# Forensic signature reconstruction from shipped Nuitka binary.
# NOT the original source. Types/default values were not recovered.

# native 0x00000001006a1400 | locals: 
def require(condition, code, message, status): ...

# native 0x00000001006a1bfc | locals: 
def valid_id(value): ...

# native 0x00000001006a227c | locals: key, item, normalized
def validate_value(value, depth): ...

# native 0x00000001006a4b48 | locals: kind, key, entity, field, parent, seen
def validate_graph(graph): ...

# native 0x00000001006a83c8 | locals: result, touched, change, kind, key, before, after, current
def apply_changes(graph, changes): ...

# native 0x00000001006aa6d4 | locals: child
def asset_ids(value): ...
