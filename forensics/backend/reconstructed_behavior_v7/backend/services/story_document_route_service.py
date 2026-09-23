"""Forensic V5 reconstruction of story_document_route_service.
Not original source. Rebuilt from native constants, signatures, CFG and route contract.
"""
from __future__ import annotations
import io, os, re, zipfile
from email import policy
from email.parser import BytesParser
from xml.etree import ElementTree

STORY_DOCUMENT_EXTRACT_PATH = "/api/v2/story-workspace/document/extract"
STORY_DOCUMENT_MAX_FILE_BYTES = 20 * 1024 * 1024
STORY_DOCUMENT_MAX_TEXT_CHARACTERS = 100_000
STORY_DOCUMENT_MAX_PDF_PAGES = 300
STORY_DOCUMENT_MAX_DOCX_ENTRIES = 2048
STORY_DOCUMENT_MAX_DOCX_UNCOMPRESSED_BYTES = 32 * 1024 * 1024
STORY_DOCUMENT_MAX_DOCX_COMPRESSION_RATIO = 200
STORY_DOCUMENT_REQUEST_OVERHEAD_BYTES = 1024 * 1024
_SUPPORTED_EXTENSIONS = {".txt", ".docx", ".pdf"}
_WORD_NAMESPACE = "http://schemas.openxmlformats.org/wordprocessingml/2006/main"

class StoryDocumentError(Exception):
    def __init__(self, status, message):
        super().__init__(message)
        self.status = status
        self.message = message

class StoryDocumentRouteService:
    def __init__(self, read_body, max_file_bytes=STORY_DOCUMENT_MAX_FILE_BYTES,
                 max_text_characters=STORY_DOCUMENT_MAX_TEXT_CHARACTERS,
                 max_pdf_pages=STORY_DOCUMENT_MAX_PDF_PAGES,
                 max_docx_entries=STORY_DOCUMENT_MAX_DOCX_ENTRIES,
                 max_docx_uncompressed_bytes=STORY_DOCUMENT_MAX_DOCX_UNCOMPRESSED_BYTES,
                 max_docx_compression_ratio=STORY_DOCUMENT_MAX_DOCX_COMPRESSION_RATIO,
                 pdf_reader_factory=None):
        self._read_body = read_body
        self.max_file_bytes = max_file_bytes
        self.max_text_characters = max_text_characters
        self.max_pdf_pages = max_pdf_pages
        self.max_docx_entries = max_docx_entries
        self.max_docx_uncompressed_bytes = max_docx_uncompressed_bytes
        self.max_docx_compression_ratio = max_docx_compression_ratio
        self._pdf_reader_factory = pdf_reader_factory

    @staticmethod
    def _json_ok(data):
        return {"kind": "json_ok", "data": data}

    @staticmethod
    def _json_err(code, message):
        return {"kind": "json_err", "code": code, "message": message}

    @staticmethod
    def _content_type(handler):
        headers = getattr(handler, "headers", {})
        return headers.get("Content-Type", "")

    @staticmethod
    def _safe_file_name(value):
        raw = str(value or "").replace("\\", "/")
        name = raw.rsplit("/", 1)[-1].strip().strip(".")[:255]
        if not name:
            raise StoryDocumentError(400, "缺少文档文件名。")
        return name

    @staticmethod
    def _normalize_text(value):
        return str(value or "").replace("\r\n", "\n").replace("\r", "\n").replace("\x00", "")

    def _finalize_text(self, text, empty_message="文档未提取到可用文本。"):
        normalized = self._normalize_text(text).strip()
        if not normalized:
            raise StoryDocumentError(422, empty_message)
        if len(normalized) > self.max_text_characters:
            raise StoryDocumentError(413, f"文档正文超过 {self.max_text_characters} 字，请拆分后再导入。")
        return normalized

    @staticmethod
    def _looks_binary_text(data):
        sample = bytes(data or b"")[:4096]
        if not sample:
            return False
        if b"\x00" in sample:
            return True
        allowed = {9, 10, 12, 13}
        control_count = sum(1 for value in sample if value < 32 and value not in allowed)
        return (control_count / max(1, len(sample))) > 0.02

    def _extract_txt(self, data):
        header = bytes(data[:1024]).lstrip(b"\xef\xbb\xbf\x00\t\r\n ")
        if header.startswith(b"%PDF-") or header.startswith(b"PK"):
            raise StoryDocumentError(415, "文件内容与 TXT 扩展名不匹配。")
        if self._looks_binary_text(data):
            raise StoryDocumentError(415, "TXT 文件包含二进制内容，无法作为剧本读取。")
        for encoding in ("utf-8-sig", "utf-8", "gb18030"):
            try:
                return bytes(data).decode(encoding)
            except UnicodeDecodeError:
                pass
        raise StoryDocumentError(422, "TXT 编码无法识别，请转换为 UTF-8 或 GB18030。")

    def _validate_docx_archive(self, archive):
        entries = archive.infolist()
        if len(entries) > self.max_docx_entries:
            raise StoryDocumentError(413, "DOCX 内部文件数量异常，已拒绝解析。")
        total_size = 0
        names = set()
        for entry in entries:
            if entry.flag_bits & 0x1:
                raise StoryDocumentError(422, "不支持加密的 DOCX 文件。")
            if entry.is_dir():
                continue
            total_size += int(entry.file_size or 0)
            if total_size > self.max_docx_uncompressed_bytes:
                raise StoryDocumentError(413, "DOCX 解压后内容过大，已拒绝解析。")
            if entry.file_size:
                ratio = entry.file_size / max(1, entry.compress_size)
                if ratio > self.max_docx_compression_ratio:
                    raise StoryDocumentError(413, "DOCX 压缩比例异常，已拒绝解析。")
            names.add(entry.filename)
        if "[Content_Types].xml" not in names or "word/document.xml" not in names:
            raise StoryDocumentError(415, "文件不是有效的 DOCX 文档。")

    def _extract_docx(self, data):
        if not bytes(data).startswith(b"PK"):
            raise StoryDocumentError(415, "DOCX 文件签名无效。")
        try:
            with zipfile.ZipFile(io.BytesIO(data)) as archive:
                self._validate_docx_archive(archive)
                document_xml = archive.read("word/document.xml")
        except zipfile.BadZipFile:
            raise StoryDocumentError(415, "文件不是有效的 DOCX 文档。")
        try:
            root = ElementTree.fromstring(document_xml)
        except ElementTree.ParseError:
            raise StoryDocumentError(422, "DOCX 正文结构损坏，无法读取。")
        ptag=f"{{{_WORD_NAMESPACE}}}p"; ttag=f"{{{_WORD_NAMESPACE}}}t"
        tabtag=f"{{{_WORD_NAMESPACE}}}tab"; break_tags={f"{{{_WORD_NAMESPACE}}}br",f"{{{_WORD_NAMESPACE}}}cr"}
        paragraphs=[]
        for paragraph in root.iter(ptag):
            chunks=[]
            for element in paragraph.iter():
                if element.tag == ttag and element.text:
                    chunks.append(element.text)
                elif element.tag == tabtag:
                    chunks.append("\t")
                elif element.tag in break_tags:
                    chunks.append("\n")
            paragraphs.append("".join(chunks))
        return "\n".join(paragraphs)

    def _get_pdf_reader_factory(self):
        if self._pdf_reader_factory is not None:
            return self._pdf_reader_factory
        try:
            from pypdf import PdfReader
            return PdfReader
        except Exception as exc:
            raise StoryDocumentError(503, "本地 PDF 解析组件未安装，请安装 pypdf 后重试。") from exc

    def _extract_pdf(self, data):
        if not bytes(data).startswith(b"%PDF-"):
            raise StoryDocumentError(415, "PDF 文件签名无效。")
        PdfReader = self._get_pdf_reader_factory()
        try:
            reader = PdfReader(io.BytesIO(data), strict=False)
            if getattr(reader, "is_encrypted", False):
                decrypt_result = reader.decrypt("")
                if not decrypt_result:
                    raise StoryDocumentError(422, "不支持需要密码的 PDF 文件。")
            page_count = len(reader.pages)
            if page_count > self.max_pdf_pages:
                raise StoryDocumentError(413, f"PDF 超过 {self.max_pdf_pages} 页，请拆分后再导入。")
            page_texts=[]; empty_page_count=0; extracted_character_count=0
            for page in reader.pages:
                page_text = page.extract_text() or ""
                if page_text.strip():
                    page_texts.append(page_text)
                    extracted_character_count += len(page_text)
                else:
                    page_texts.append("")
                    empty_page_count += 1
        except StoryDocumentError:
            raise
        except Exception as exc:
            raise StoryDocumentError(422, "PDF 结构损坏或无法读取。") from exc
        text="\n\n".join(page_texts)
        if not text.strip():
            raise StoryDocumentError(422, "PDF 未提取到文本；扫描件暂不支持 OCR，请先转换为可复制文本的 PDF。")
        warnings=[]
        if empty_page_count:
            warnings.append(f"有 {empty_page_count} 页未提取到文本，可能包含扫描图片。")
        return text, page_count, warnings

    def _extract_document(self, filename, data):
        extension = os.path.splitext(filename)[1].lower()
        if extension == ".doc":
            raise StoryDocumentError(415, "暂不支持旧版 DOC 文件，请先另存为 DOCX、PDF 或 TXT。")
        if extension not in _SUPPORTED_EXTENSIONS:
            raise StoryDocumentError(415, "仅支持 TXT、DOCX 和文本型 PDF 文件。")
        page_count=None; warnings=[]
        if extension == ".txt": text=self._extract_txt(data)
        elif extension == ".docx": text=self._extract_docx(data)
        else:
            text,page_count,warnings=self._extract_pdf(data)
        text=self._finalize_text(text)
        return {"success": True, "fileName": filename, "extension": extension,
                "characterCount": len(text), "text": text, "warnings": warnings, "pageCount": page_count}


    def _parse_multipart_file(self, body, content_type):
        if not re.match(r"^multipart/form-data(?:;|$)", str(content_type or ""), re.IGNORECASE):
            raise StoryDocumentError(415, "文档提取接口仅接受 multipart/form-data。")
        try:
            envelope = (
                b"Content-Type: " + str(content_type).encode("utf-8")
                + b"\r\nMIME-Version: 1.0\r\n\r\n" + bytes(body)
            )
            message = BytesParser(policy=policy.default).parsebytes(envelope)
        except Exception as exc:
            raise StoryDocumentError(400, "无法解析上传请求。") from exc
        if not message.is_multipart():
            raise StoryDocumentError(400, "上传请求缺少有效的 multipart boundary。")
        for part in message.iter_parts():
            if part.get_content_disposition() != "form-data":
                continue
            if part.get_param("name", header="content-disposition") != "file":
                continue
            filename = self._safe_file_name(part.get_filename())
            payload = part.get_payload(decode=True) or b""
            file_bytes = bytes(payload)
            if not file_bytes:
                raise StoryDocumentError(400, "剧本文件为空。")
            if len(file_bytes) > self.max_file_bytes:
                raise StoryDocumentError(413, "剧本文件不能超过 20 MB。")
            return filename, file_bytes
        raise StoryDocumentError(400, "上传请求缺少 file 字段。")

    def handle_post(self, handler, path):
        if str(path or "").split("?", 1)[0] != STORY_DOCUMENT_EXTRACT_PATH:
            return None
        try:
            # The exact read_body calling convention is not source-visible; the size bound is evidenced.
            try:
                body = self._read_body(handler, self.max_file_bytes + STORY_DOCUMENT_REQUEST_OVERHEAD_BYTES)
            except TypeError:
                body = self._read_body(handler)
            if body == "REQUEST_BODY_TOO_LARGE":
                raise StoryDocumentError(413, "剧本文件不能超过 20 MB。")
            content_type = self._content_type(handler)
            filename, file_bytes = self._parse_multipart_file(body, content_type)
            result = self._extract_document(filename, file_bytes)
            return self._json_ok(result)
        except StoryDocumentError as exc:
            return self._json_err(exc.status, exc.message)
        except Exception:
            return self._json_err(500, "文档解析失败，请稍后重试。")
