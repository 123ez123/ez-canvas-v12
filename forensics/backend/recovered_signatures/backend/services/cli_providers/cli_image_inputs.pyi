# Forensic signature reconstruction from shipped Nuitka binary.
# NOT the original source. Types/default values were not recovered.

# native 0x00000001007ededc | locals: values
def _urls(payload, key): ...

# native 0x00000001007ef7f8 | locals: images
def text_image_urls(payload): ...

# native 0x00000001007f1054 | locals: references, index, url, header, _, encoded, suffix, content, exc, valid, destination, source
def prepare_reference_images(input_urls, job_dir, resolve_local_image): ...
