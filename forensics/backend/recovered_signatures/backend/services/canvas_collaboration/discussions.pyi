# Forensic signature reconstruction from shipped Nuitka binary.
# NOT the original source. Types/default values were not recovered.

# native 0x0000000100692970 | locals: 
def initialize(db): ...

# native 0x00000001006936f4 | locals: 
def revision(db, room): ...

# native 0x0000000100693c14 | locals: 
def record(db, room, actor, name, kind, nodes, now, mentions, preview): ...

# native 0x0000000100694d48 | locals: kind, predicate, nodes
def graph_activity(db, room, actor, name, changes, now): ...

# native 0x0000000100697c98 | locals: summaries, activity, item
def read_summary(db, room): ...

# native 0x0000000100699374 | locals: action, node_id, rows, row, graph, node, comment_id, body, mentions, thread, previous, members, root, preview, resolved
def command(db, room, actor, member, entry, data, now): ...
