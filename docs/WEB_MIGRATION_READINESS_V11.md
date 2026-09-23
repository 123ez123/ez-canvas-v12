# V11 Web Migration Readiness

V11 is the first recovery stage where the core local application workflows can be replayed through the original recovered frontend API modules without the original Nuitka backend.

## Ready for Web extraction

These areas now have executable local backend behavior and validated frontend contracts:

- project CRUD and canvas graph persistence
- `.aicpkg` project-package staging
- asset metadata, categories, thumbnails and file staging
- output-file persistence and static media serving
- user/settings/presets/shortcuts persistence
- Story Workspace persistence and TXT/DOCX/PDF extraction service
- local FFmpeg/FFprobe media pipeline
- Smart Clip analysis/keyframes/segments
- image derivatives and grid cropping
- person-replacement workspace and model-pack contracts
- Dreamina request/queue orchestration layer
- ComfyUI local bridge protocol
- recovery-safe desktop equivalents such as secure settings, virtual clipboard and recovery snapshots

## Still environment-dependent

The 12 remaining method-specific limited calls are concentrated in runtime/provider boundaries:

- CLI provider image/text generation: 2
- SAM3 prepare/segment runtime: 3
- external provider proxy/upload/task calls: 5
- RunningHub live run/cancel: 2

These are not missing project infrastructure. They require external credentials, a local model runtime, or a real provider service and are intentionally not reported as locally recovered success.

## React migration implication

The recommended Web migration boundary is now clear:

`React UI -> recovered HTTP backend -> local media / storage services -> optional external providers`

The recovered Canvas engine can initially remain as an imperative JS engine mounted inside React. There is no need to rewrite the Canvas core before migrating project, asset, Story and settings surfaces.
