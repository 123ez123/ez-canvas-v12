# Forensic signature reconstruction from shipped Nuitka binary.
# NOT the original source. Types/default values were not recovered.

# native 0x00000001006aefc0 | locals: client, member, entry, data, ids, edit_id, locks, owned, person, key, nodes, now, lease, job
def update_edit_lease(service, db, room, actor): ...

# native 0x00000001006b4150 | locals: now, locks, key, lease
def renew_edit_leases(service, room, actor, client, editing, role): ...
