# High-confidence backend pseudocode reconstruction (V4)

> These are evidence-grounded reconstructions from the shipped Nuitka ARM64 binary, decoded constants, native argument slots, and frontend contracts. They are **not byte-for-byte original Python source**. They are kept under `forensics/` and are not wired into the active runtime.

## 1. `backend.services.bailian_proxy_headers.bailian_generation_headers`

Recovered native evidence:
- exact native symbol: `_impl_backend$services$bailian_proxy_headers$$$function__1_bailian_generation_headers`
- one Python argument slot
- recovered variable names: `api_url, parsed, host, official`
- constants: `urlsplit`, `hostname`, `dashscope.aliyuncs.com`, `.cn-beijing.maas.aliyuncs.com`, `https`, `(None, 443)`, `/api/v1/services/aigc/video-generation/video-synthesis`, `{"X-DashScope-Async": "enable"}`
- machine code has an empty-dict return path and a copied-header-dict return path.

```python
# behavior-equivalent forensic reconstruction
def bailian_generation_headers(api_url):
    parsed = urlsplit(str(api_url or ""))
    host = parsed.hostname
    official = (
        bool(host)
        and (
            host == "dashscope.aliyuncs.com"
            or host.endswith(".cn-beijing.maas.aliyuncs.com")
        )
        and parsed.scheme == "https"
        and parsed.port in (None, 443)
        and parsed.path == "/api/v1/services/aigc/video-generation/video-synthesis"
    )
    if not official:
        return {}
    return {"X-DashScope-Async": "enable"}
```

Confidence: **high**. The exact short-circuit ordering may differ, but all conditions/return objects are directly evidenced by the binary.

---

## 2. `backend.services.local_api_access_policy.is_sensitive_api_path`

Recovered evidence:
- one Python argument slot
- variables: `path, clean_path`
- constants: `("?", 1)`, `rstrip`, `/`, `startswith`
- generator locals: `.0, prefix, clean_path`
- full `SENSITIVE_API_PREFIXES` tuple recovered from native constants.

```python
def is_sensitive_api_path(path):
    clean_path = str(path or "").split("?", 1)[0].rstrip("/") or "/"
    return any(
        clean_path == prefix or clean_path.startswith(prefix + "/")
        for prefix in SENSITIVE_API_PREFIXES
    )
```

Confidence: **very high**.

---

## 3. `backend.services.resolved_media_files.prepare_resolved_media_file`

Recovered evidence:
- two Python argument slots: `source, target`
- local variable: `partial`
- exact native machine code first compares `os.path.abspath(source)` and `os.path.abspath(target)`; equality returns `None`.
- constants/calls prove use of: `os.makedirs(..., exist_ok=True)`, `secrets.token_hex(8)`, `.part`, `os.link`, `shutil.copyfile`, `os.replace`, `os.remove`.

```python
def prepare_resolved_media_file(source, target):
    if os.path.abspath(source) == os.path.abspath(target):
        return None

    os.makedirs(os.path.dirname(target), exist_ok=True)

    # Exact string construction punctuation is not claimed here.
    partial = make_target_temp_name(target, secrets.token_hex(8), suffix=".part")
    try:
        try:
            os.link(source, partial)
        except OSError:
            shutil.copyfile(source, partial)
        os.replace(partial, target)
    finally:
        # Binary contains cleanup/remove path for the temporary file.
        if os.path.isfile(partial):
            os.remove(partial)

    return None
```

Confidence: **high for control flow and filesystem operations**, medium for the exact temporary-name string concatenation.

---

## 4. `backend.services.request_body_stream.copy_request_body_to_file`

Recovered signature evidence:

```python
copy_request_body_to_file(
    handler,
    output_file,
    max_bytes,
    error_prefix,
    chunk_bytes,
)
```

Recovered locals include:
`limit, chunk_limit, transfer_encoding, total, size_line, chunk_size, error, trailer, remaining, chunk, content_length`.

Recovered constants prove two branches:
1. HTTP `Transfer-Encoding: chunked` parsing using hexadecimal chunk sizes (`int(..., 16)`), optional chunk extensions (`;`), CRLF trailer handling, and maximum-body enforcement.
2. `Content-Length` streaming using `remaining`, `min(chunk_limit, remaining)`, and repeated `rfile.read(...)` / `output_file.write(...)`.

Recovered error categories:
`INCOMPLETE`, `INVALID_CHUNK`, `TOO_LARGE`, `INVALID_LENGTH`.

The complete machine-code implementation is preserved at:
`forensics/backend/disassembly_by_module/backend/services/request_body_stream.asm`.

Confidence: **high for API/signature and algorithm structure**, lower for exact error-string formatting.

---

## Why V4 does not overwrite `source/backend/` with these reconstructions

The shipped binary is Nuitka-native code. V4 now has enough evidence to reconstruct behavior for many functions, but replacing the runtime with inferred source would blur the line between:
- original recovered source,
- native binary evidence,
- behavior-equivalent reconstruction.

Therefore V4 keeps these layers separate. The active runtime still uses the original shipped `aicanvas-backend` binary.
