# Reconstructed backend behavior V9

V9 inherits the V7 reconstructed service layer and adds source-like recovery for the native modules that became executable in the compatibility server:

- `json_file_route_service.py` — projects, JSON user data, assets/workflow metadata and output persistence evidence.
- `smart_clip_route_service.py` — asynchronous Smart Clip contract with FFprobe/FFmpeg output generation.
- `smart_clip_segment_planner.py` — recovered constants, normalizers and maintainable segment post-processing.
- `video_matting_route_service.py` — RunningHub matting validation/base-URL contract and safe external-execution boundary.

These files are forensic reconstructions, not a claim of byte-identical original Python source.  The preserved native binary remains under `runtime/backend/` for differential validation.
