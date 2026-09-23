# V9 progress snapshot

V9 shifts the recovered backend from selected AI/media compatibility into the application's local persistence and project infrastructure.

## Current engineering estimate

- Published DMG/application contents preserved: **99–100%**
- Frontend / Electron / API maintainability: **88–92%**
- UI / resources / configuration: **95–100%**
- Backend module/API/function structure: **96–98%**
- Backend signature / variable evidence: **84–90%**
- Readable/executable backend function-body replacement: **68–75%**
- Key local backend HTTP workflow compatibility: **88–93%**
- **Overall source-equivalent recovery: 85–88%**
- Midpoint working estimate: **~87%**

These are engineering estimates of maintainable source equivalence, not a byte-for-byte source percentage.

## V9 validation

- Compatibility HTTP contract: **24/24 pass**
- Recovered original frontend -> V9 backend: **10/10 pass**
- Legacy compatibility unit suite: **11/11 pass**
- Selected V9 infrastructure route surface: **33/33 contract-covered**
- Locally executable selected routes: **29/33 (87.9%)**
- Original `source/` modified by V9: **no**
- Original preserved native `runtime/` modified by V9: **no**

## Main V9 additions

1. Project save/load/list/rename/delete and backup/non-empty overwrite safeguards.
2. User JSON/settings, shortcuts and prompt preset persistence.
3. Asset metadata, staged uploads, thumbnails and virtual asset paths.
4. Workflow persistence and thumbnail routes.
5. Output-file save/list/HEAD/delete/copy semantics.
6. Smart Clip async job/status contract with FFprobe/FFmpeg output.
7. Real keyframe JPG and video-segment generation.
8. Person-replacement Smart Clip integration using the recovered original frontend JS.
9. Correct `/output/...` and `/data/assets/...` virtual filesystem behavior.
10. Video-matting request validation and safe external-network gating.
