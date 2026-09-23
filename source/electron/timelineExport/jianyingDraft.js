import { randomUUID } from "node:crypto";
import NodePathDefault from "node:path";
import { timelineMicroseconds } from "./timelinePlan.js";
const json = _0x54fa60 => JSON.stringify(_0x54fa60, null, 2) + "\n";
const emptyLists = _0xf73274 => Object.fromEntries(_0xf73274.split(" ").map(_0x3e6823 => [_0x3e6823, []]));
export function buildJianyingDraft(node, _0x2b4d93, _0x249bb1, {
  uuid = randomUUID,
  now = Date.now()
} = {}) {
  const _0xaff33a = uuid();
  const _0x379202 = emptyLists("ai_translates audio_balances audio_effects audio_fades audio_track_indexes audios beats canvases chromas color_curves digital_humans drafts effects flowers green_screens handwrites hsl images log_color_wheels loudnesses manual_deformations masks material_animations material_colors multi_language_refs placeholders plugin_effects primary_color_wheels realtime_denoises shapes smart_crops smart_relights sound_channel_mappings speeds stickers tail_leaders text_templates texts time_marks transitions video_effects video_trackings videos vocal_beautifys vocal_separations");
  const map = new Map();
  for (const _0x34cf24 of node.media) {
    const _0x1504dd = uuid();
    const _0x6c2a28 = uuid();
    map.set(_0x34cf24.id, {
      video: _0x1504dd,
      audio: _0x6c2a28
    });
    const _0x3d653c = _0x2b4d93.get(_0x34cf24.id).replace(/\\/g, "/");
    _0x379202.videos.push({
      id: _0x1504dd,
      material_id: _0x1504dd,
      local_material_id: _0x1504dd,
      material_name: _0x34cf24.name,
      type: "video",
      path: _0x3d653c,
      media_path: "",
      duration: timelineMicroseconds(_0x34cf24.durationSec),
      width: _0x34cf24.width,
      height: _0x34cf24.height,
      category_id: "",
      category_name: "local",
      check_flag: 63487,
      audio_fade: null,
      crop_ratio: "free",
      crop_scale: 1,
      crop: {
        upper_left_x: 0,
        upper_left_y: 0,
        upper_right_x: 1,
        upper_right_y: 0,
        lower_left_x: 0,
        lower_left_y: 1,
        lower_right_x: 1,
        lower_right_y: 1
      }
    });
    if (_0x34cf24.hasAudio) {
      _0x379202.audios.push({
        id: _0x6c2a28,
        local_material_id: _0x6c2a28,
        music_id: _0x6c2a28,
        name: _0x34cf24.name,
        type: "extract_music",
        path: _0x3d653c,
        duration: timelineMicroseconds(_0x34cf24.audioDurationSec),
        app_id: 0,
        category_id: "",
        category_name: "local",
        check_flag: 3,
        copyright_limit_type: "none",
        effect_id: "",
        formula_id: "",
        source_platform: 0,
        wave_points: []
      });
    }
  }
  const _0x4c70a6 = node.tracks.map((_0xf38752, _0x239543) => ({
    id: uuid(),
    type: _0xf38752.type,
    name: _0xf38752.name,
    is_default_name: false,
    attribute: _0xf38752.muted ? 1 : 0,
    flag: 0,
    segments: _0xf38752.clips.map(_0xb4dde3 => {
      const _0x634b67 = uuid();
      _0x379202.speeds.push({
        id: _0x634b67,
        type: "speed",
        mode: 0,
        speed: 1,
        curve_speed: null
      });
      const durationUs = _0xb4dde3.durationUs;
      return {
        id: uuid(),
        material_id: map.get(_0xb4dde3.mediaId)[_0xf38752.type],
        source_timerange: {
          start: timelineMicroseconds(_0xb4dde3.sourceStartSec),
          duration: durationUs
        },
        target_timerange: {
          start: _0xb4dde3.startUs,
          duration: durationUs
        },
        speed: 1,
        volume: _0xf38752.type === "video" ? 0 : 1,
        last_nonzero_volume: 1,
        reverse: false,
        visible: true,
        track_attribute: 0,
        render_index: _0x239543,
        track_render_index: 0,
        extra_material_refs: [_0x634b67],
        common_keyframes: [],
        keyframe_refs: [],
        is_tone_modify: false,
        enable_adjust: true,
        enable_color_correct_adjust: false,
        enable_color_curves: true,
        enable_color_match_adjust: false,
        enable_color_wheels: true,
        enable_lut: true,
        enable_smart_color_adjust: false,
        clip: _0xf38752.type === "video" ? {
          alpha: 1,
          flip: {
            horizontal: false,
            vertical: false
          },
          rotation: 0,
          scale: {
            x: 1,
            y: 1
          },
          transform: {
            x: 0,
            y: 0
          }
        } : null,
        ...(_0xf38752.type === "video" ? {
          uniform_scale: {
            on: true,
            value: 1
          }
        } : {}),
        hdr_settings: _0xf38752.type === "video" ? {
          intensity: 1,
          mode: 1,
          nits: 1000
        } : null
      };
    })
  }));
  const _0x329601 = {
    app_id: 3704,
    app_source: "lv",
    app_version: "5.9.0",
    os: "windows"
  };
  const _0x2a77d1 = {
    id: _0xaff33a,
    name: node.name,
    version: 360000,
    new_version: "110.0.0",
    source: "default",
    fps: node.fps,
    duration: node.durationUs,
    canvas_config: {
      width: node.width,
      height: node.height,
      ratio: "original"
    },
    color_space: 0,
    create_time: Math.floor(now / 1000),
    update_time: Math.floor(now / 1000),
    platform: _0x329601,
    last_modified_platform: _0x329601,
    config: {
      maintrack_adsorb: false,
      video_mute: false,
      material_save_mode: 0,
      attachment_info: [],
      export_range: null,
      zoom_info_params: null,
      original_sound_last_index: 1,
      extract_audio_last_index: 1,
      record_audio_last_index: 1,
      adjust_max_index: 1,
      combination_max_index: 1,
      sticker_max_index: 1,
      lyrics_sync: true,
      lyrics_taskinfo: [],
      lyrics_recognition_id: "",
      subtitle_sync: true,
      subtitle_taskinfo: [],
      subtitle_recognition_id: "",
      system_font_list: [],
      multi_language_current: "none",
      multi_language_list: [],
      multi_language_main: "none",
      multi_language_mode: "none",
      subtitle_keywords_config: null
    },
    materials: _0x379202,
    tracks: _0x4c70a6,
    relationships: [],
    keyframe_graph_list: [],
    keyframes: emptyLists("adjusts audios effects filters handwrites stickers texts videos"),
    cover: null,
    retouch_cover: null,
    static_cover_image_path: "",
    group_container: null,
    mutable_config: null,
    extra_info: null,
    time_marks: null,
    free_render_index_mode_on: false,
    render_index_track_mode_on: false
  };
  const _0x191402 = {
    draft_id: _0xaff33a,
    draft_name: node.name,
    draft_fold_path: _0x249bb1.replace(/\\/g, "/"),
    draft_root_path: NodePathDefault.dirname(_0x249bb1).replace(/\\/g, "/"),
    draft_cover: "",
    draft_is_invisible: false,
    draft_type: "",
    draft_new_version: "",
    draft_materials: [0, 1, 2, 3, 6, 7, 8].map(_0x746cd6 => ({
      type: _0x746cd6,
      value: []
    })),
    draft_materials_copied_info: [],
    draft_segment_extra_info: [],
    tm_draft_create: now * 1000,
    tm_draft_modified: now * 1000,
    tm_draft_removed: 0,
    tm_duration: node.durationUs
  };
  return new Map([["draft_content.json", json(_0x2a77d1)], ["draft_meta_info.json", json(_0x191402)]]);
}
