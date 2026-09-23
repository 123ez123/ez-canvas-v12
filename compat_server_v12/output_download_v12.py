"""Save provider media results without opening the local network to URL fetches."""

from __future__ import annotations

import ipaddress
import os
import socket
import tempfile
from pathlib import Path
from urllib.parse import urljoin, urlsplit

import requests


class UnsafeOutputUrl(ValueError):
    pass


class OutputTooLarge(ValueError):
    pass


class OutputDownloadFailed(RuntimeError):
    pass


def _validate_public_https(url: str) -> None:
    try:
        parsed = urlsplit(url)
        port = parsed.port
    except ValueError as exc:
        raise UnsafeOutputUrl("Invalid output URL") from exc
    if (parsed.scheme.lower() != "https" or not parsed.hostname or parsed.username
            or parsed.password or parsed.fragment or port not in (None, 443)):
        raise UnsafeOutputUrl("Output URL must be a public HTTPS address")
    try:
        literal = ipaddress.ip_address(parsed.hostname)
    except ValueError:
        literal = None
    if literal is not None and not literal.is_global:
        raise UnsafeOutputUrl("Output URL must resolve to a public address")
    try:
        addresses = socket.getaddrinfo(parsed.hostname, 443, type=socket.SOCK_STREAM)
    except OSError as exc:
        raise OutputDownloadFailed("Output host could not be resolved") from exc
    if not addresses or any(not ipaddress.ip_address(item[4][0]).is_global for item in addresses):
        raise UnsafeOutputUrl("Output URL must resolve to a public address")


def download_public_media(url: str, output_dir: Path, max_bytes: int) -> tuple[Path, str]:
    """Stream a public provider URL to a temporary file, checking every redirect."""
    current = url
    response = None
    temp_path = None
    try:
        for _ in range(4):
            _validate_public_https(current)
            try:
                response = requests.get(current, stream=True, timeout=(10, 120), allow_redirects=False)
            except requests.RequestException as exc:
                raise OutputDownloadFailed("Provider result download failed") from exc
            if response.status_code in (301, 302, 303, 307, 308):
                location = response.headers.get("Location")
                response.close()
                response = None
                if not location:
                    raise OutputDownloadFailed("Provider result redirect has no location")
                current = urljoin(current, location)
                continue
            if response.status_code >= 400:
                raise OutputDownloadFailed(f"Provider result returned HTTP {response.status_code}")
            length = response.headers.get("Content-Length")
            if length and length.isdigit() and int(length) > max_bytes:
                raise OutputTooLarge("File too large")
            output_dir.mkdir(parents=True, exist_ok=True)
            fd, name = tempfile.mkstemp(prefix=".download_", suffix=".tmp", dir=output_dir)
            temp_path = Path(name)
            total = 0
            with os.fdopen(fd, "wb") as stream:
                for chunk in response.iter_content(chunk_size=65536):
                    if not chunk:
                        continue
                    total += len(chunk)
                    if total > max_bytes:
                        raise OutputTooLarge("File too large")
                    stream.write(chunk)
            content_type = str(response.headers.get("Content-Type") or "application/octet-stream").split(";", 1)[0]
            return temp_path, content_type
        raise OutputDownloadFailed("Provider result redirected too many times")
    except requests.RequestException as exc:
        raise OutputDownloadFailed("Provider result download failed") from exc
    except Exception:
        if temp_path is not None:
            temp_path.unlink(missing_ok=True)
        raise
    finally:
        if response is not None:
            response.close()
