"""Windows user-scoped protection for the renderer's secure settings contract."""
from __future__ import annotations

import base64
import ctypes
import os
from ctypes import wintypes


class _DataBlob(ctypes.Structure):
    _fields_ = [("cbData", wintypes.DWORD), ("pbData", ctypes.POINTER(ctypes.c_ubyte))]


def available() -> bool:
    return os.name == "nt"


def _dpapi(raw: bytes, *, decrypt: bool) -> bytes:
    if not available():
        raise RuntimeError("Windows secure storage is unavailable")
    source = ctypes.create_string_buffer(raw)
    input_blob = _DataBlob(len(raw), ctypes.cast(source, ctypes.POINTER(ctypes.c_ubyte)))
    output_blob = _DataBlob()
    crypt32 = ctypes.WinDLL("Crypt32", use_last_error=True)
    kernel32 = ctypes.WinDLL("Kernel32", use_last_error=True)
    function = crypt32.CryptUnprotectData if decrypt else crypt32.CryptProtectData
    function.restype = wintypes.BOOL
    function.argtypes = (
        [ctypes.POINTER(_DataBlob), ctypes.POINTER(ctypes.c_void_p), ctypes.c_void_p,
         ctypes.c_void_p, ctypes.c_void_p, wintypes.DWORD, ctypes.POINTER(_DataBlob)]
        if decrypt else
        [ctypes.POINTER(_DataBlob), wintypes.LPCWSTR, ctypes.c_void_p,
         ctypes.c_void_p, ctypes.c_void_p, wintypes.DWORD, ctypes.POINTER(_DataBlob)]
    )
    args = [ctypes.byref(input_blob), None, None, None, None, 1, ctypes.byref(output_blob)]
    if not function(*args):
        raise ctypes.WinError(ctypes.get_last_error())
    try:
        return ctypes.string_at(output_blob.pbData, output_blob.cbData)
    finally:
        kernel32.LocalFree.argtypes = [ctypes.c_void_p]
        kernel32.LocalFree.restype = ctypes.c_void_p
        kernel32.LocalFree(ctypes.cast(output_blob.pbData, ctypes.c_void_p))


def protect(value: str) -> str:
    return "dpapi:" + base64.b64encode(_dpapi(str(value).encode("utf-8"), decrypt=False)).decode("ascii")


def unprotect(value: str) -> str:
    value = str(value)
    if not value.startswith("dpapi:"):
        return value  # Legacy V12 plaintext is migrated by the caller.
    return _dpapi(base64.b64decode(value[6:], validate=True), decrypt=True).decode("utf-8")
