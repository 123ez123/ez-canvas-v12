# Forensic signature reconstruction from shipped Nuitka binary.
# NOT the original source. Types/default values were not recovered.

class RoomSnapshots:
    # native 0x000000010074cc28 | locals: 
    def __init__(self): ...
    # native 0x000000010074d6e4 | locals: text, pages, key
    def create(self, actor, client, room, revision, graph): ...
    # native 0x0000000100751864 | locals: entry, index
    def read(self, actor, data): ...
