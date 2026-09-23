# Forensic signature reconstruction from shipped Nuitka binary.
# NOT the original source. Types/default values were not recovered.

# native 0x00000001006ca374 | locals: executable
def system_output(tool, arguments): ...

# native 0x00000001006cccac | locals: low, high, ports
def candidate_ports(exclude): ...

# native 0x00000001006ce214 | locals: owners, pids, line, fields, row, label, message, error
def port_conflict(port): ...

# native 0x00000001006cf678 | locals: error, port
def bind_host_server(server_type, handler, bind_host, saved_port, replace_port): ...
