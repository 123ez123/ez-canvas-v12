# Forensic signature reconstruction from shipped Nuitka binary.
# NOT the original source. Types/default values were not recovered.

# native 0x0000000100753fcc | locals: key, size, mime, path, stat
def prepare_upload(directory, data): ...

# native 0x0000000100755c90 | locals: path, size, mtime, stat
def commit_upload(db, directory, data, prepared): ...
