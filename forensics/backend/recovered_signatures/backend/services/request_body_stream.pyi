# Forensic signature reconstruction from shipped Nuitka binary.
# NOT the original source. Types/default values were not recovered.

# native 0x0000000100dc7b84 | locals: 
def _stream_error(prefix, suffix): ...

# native 0x0000000100dc82c0 | locals: limit, chunk_limit, transfer_encoding, total, size_line, chunk_size, error, trailer, remaining, chunk, content_length
def copy_request_body_to_file(handler, output_file, max_bytes, error_prefix, chunk_bytes): ...
