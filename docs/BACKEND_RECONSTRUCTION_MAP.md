# Native Backend 静态恢复图

正式发布版后端为 **Nuitka 编译的 macOS arm64 原生二进制**，不是 PyInstaller `.pyc` 包。
从二进制字符串与 Nuitka 符号痕迹中恢复到 **94 个明确 backend 模块名**，并从函数构造符号中提取 **1453 个函数/方法名**（其中包含嵌套函数作用域）。

下方只列核心模块；完整机器可读清单见 `forensics/backend/backend_function_inventory.json`。

## `backend.services.app_activity_route_service`

`__init__`, `_json_err`, `_json_ok`, `_normalize_app_version`, `_normalize_os_name`, `handle_post`

## `backend.services.bailian_proxy_headers`

`bailian_generation_headers`

## `backend.services.canvas_collaboration.assets`

`asset_source`, `describe_source`, `file_hash`, `register_source`, `source_mime`, `transfer_asset`, `validate_media`

## `backend.services.canvas_collaboration.authority_client`

`__init__`, `request`, `ticket`, `verify`

## `backend.services.canvas_collaboration.control_service`

`__init__`, `_available_connection_id`, `_check_owner`, `_connection`, `_stop_host`, `_watch`, `close`, `connect`, `disconnect`, `get_authority`, `handle_post`, `lambda`, `list_rooms`, `register_asset`, `relay`, `start`, `transfer_asset`

## `backend.services.canvas_collaboration.discussions`

`command`, `graph_activity`, `initialize`, `read_summary`, `record`, `revision`

## `backend.services.canvas_collaboration.document`

`apply_changes`, `asset_ids`, `require`, `valid_id`, `validate_graph`, `validate_value`

## `backend.services.canvas_collaboration.document_errors`

`__init__`

## `backend.services.canvas_collaboration.edit_leases`

`renew_edit_leases`, `update_edit_lease`

## `backend.services.canvas_collaboration.events`

`__init__`, `close`, `publish`, `read`, `wait`

## `backend.services.canvas_collaboration.field_merge`

`merge_fields`

## `backend.services.canvas_collaboration.geometry_presence`

`read_geometry_preview`

## `backend.services.canvas_collaboration.host_identity`

`new_identity`, `persistent_host_identity`

## `backend.services.canvas_collaboration.host_ports`

`bind_host_server`, `candidate_ports`, `dynamic_port_range`, `port_conflict`, `system_output`

## `backend.services.canvas_collaboration.host_server`

`__init__`, `_initialize`, `authenticate`, `close`, `descriptor`, `register_local_asset`, `rpc`

## `backend.services.canvas_collaboration.media_blocks`

`__init__`, `discard`, `get`, `put`

## `backend.services.canvas_collaboration.media_gateway`

`__init__`, `bind`, `chunks`, `discard`, `handle_get`, `info`, `lambda`, `materialize`

## `backend.services.canvas_collaboration.network`

`__init__`, `close`, `create_host_tls`, `pinned_request`, `validate_endpoint`

## `backend.services.canvas_collaboration.room_service`

`__init__`, `clear_presence`, `connect`, `digest`, `finalize_upload`, `host_rpc`, `live_presence`, `local_asset`, `member`, `metadata`, `name`, `register_local_asset`, `rpc`, `stop_hosting`

## `backend.services.canvas_collaboration.snapshots`

`__init__`, `create`, `read`

## `backend.services.canvas_collaboration.upload_finalization`

`commit_upload`, `prepare_upload`

## `backend.services.canvas_collaboration.upload_jobs`

`__init__`, `discard`, `run`, `start`, `status`

## `backend.services.canvas_mcp_broker`

`__init__`, `_active`, `_receipt`, `_renderer`, `authorize`, `bounded_json`, `call`, `complete`, `disable`, `enable`, `list_tools`, `poll`, `tool_result`

## `backend.services.canvas_mcp_codex_config`

`__init__`, `_header_path`, `_read`, `_toml_value`, `codex_config_path`, `connection`, `merge_codex_config`, `register`, `reserve_request`

## `backend.services.canvas_mcp_http`

`start_mcp_server`

## `backend.services.canvas_mcp_route_service`

`__init__`, `_start`, `close`, `handle_post`

## `backend.services.canvas_shortcuts_route_service`

`__init__`, `_error`, `_read`, `handle_get`, `handle_post`, `validate`

## `backend.services.cli_provider_route_service`

`__init__`, `_json_err`, `_json_ok`, `_parse_json_object`, `_provider_action`, `handle_get`, `handle_post`

## `backend.services.cli_provider_service`

`__init__`, `_build_env`, `_build_openai_cli_image_prompt`, `_cleanup_cli_job_dir`, `_cleanup_openai_cli_image_job_dir`, `_copy_openai_cli_image`, `_create_cli_job_dir`, `_create_openai_cli_image_job_dir`, `_creation_flags`, `_generation_failure_detail`, `_get_adapter`, `_get_codex_generated_images_dir`, `_kill_process_tree`, `_launch_visible`, `_normalize_canvas_virtual_image_path`, `_normalize_timeout`, `_prepare_openai_cli_reference_images`, `_resolve_executable`, `_resolve_openai_cli_reference_image`, `_run`, `_run_model_catalog_exchange`, `_structured_output_schema`, `_write_cli_output_schema`, `_write_openai_cli_image_schema`, `generate_image`, `generate_text`, `get_models`, `get_status`, `get_statuses`, `logout`, `start_login`

## `backend.services.cli_provider_text_stream`

`_frame`, `create_cli_text_stream`

## `backend.services.cli_providers.cli_image_inputs`

`_urls`, `prepare_reference_images`, `text_image_urls`

## `backend.services.cli_providers.codex_cli_adapter`

`_as_text`, `_command_error`, `_event_error`, `_normalize_model_id`, `_normalize_reasoning_effort`, `generation_args`, `image_generation_args`, `login_args`, `logout_args`, `model_catalog_args`, `model_catalog_initialize_request`, `model_catalog_initialized_notification`, `model_catalog_request`, `parse_generation`, `parse_generation_failure`, `parse_image_generation`, `parse_model_catalog`, `parse_status`, `parse_version`, `sanitize_env`, `status_args`, `text_stream_protocol`, `version_args`

## `backend.services.cli_providers.codex_image_references`

`compact_image_reference`

## `backend.services.cli_providers.codex_text_stream_protocol`

`__init__`, `args`, `consume`, `error_detail`, `initialize`, `thread_request`, `turn_request`

## `backend.services.comfyui_route_service`

`__init__`, `_get_remote`, `_handle_history`, `_handle_prompt`, `_handle_queue`, `_handle_system_stats`, `_handle_upload`, `_handle_view`, `_is_allowed_comfyui_address`, `_is_numeric_ipv4_literal_variant`, `_is_public_comfyui_address`, `_is_truthy`, `_join_url`, `_json_err`, `_json_ok`, `_normalize_base_url`, `_normalize_host`, `_parse_ip_address`, `_parse_json_object`, `_parse_query`, `_post_json`, `_proxy_response`, `_requests_module`, `_resolve_host_addresses_default`, `handle_get`, `handle_post`

## `backend.services.config_route_service`

`__init__`, `_config_file`, `_json_err`, `_json_ok`, `_masked_key`, `_parse_json_object`, `_read_config`, `_read_custom_ai_public_config`, `_read_public_config`, `_write_config`, `get_custom_ai_config`, `handle_get`, `handle_post`

## `backend.services.custom_provider_agent_review`

`_agent_documented_dimensions`, `_agent_documented_operations`, `_agent_operation_signature`, `_agent_profile_dimension_values`, `_agent_profile_has_async_result`, `_agent_profile_has_direct_result`, `_review_agent_analysis`

## `backend.services.custom_provider_capability_compiler`

`_agent_diagnostics`, `_clean_agent_diagnostic_text`, `_compile_profile`, `_compile_profiles`, `_compiled_input_route`, `_compiled_profile_endpoint`, `_is_gemini_2_5_flash_image_model`, `_is_native_gemini_image_profile`, `_merge_compiled_input_slots`, `_merge_compiled_mapping`, `_merge_compiled_ui_fields`, `_merge_native_gemini_input_execution`, `_merge_ui_condition`, `_native_gemini_endpoint_model`, `_native_gemini_image_parameter_schema`, `_native_gemini_inline_data_contract`, `_object_schema_properties`, `_response_base64_from_profile`, `_safe_agent_evidence_url`

## `backend.services.custom_provider_catalog`

`catalog_candidates`, `load_provider_catalog`

## `backend.services.custom_provider_catalog_documents`

`collect_catalog_documents`

## `backend.services.custom_provider_discovery_route_service`

`__init__`, `_allocate_execution_ids`, `_apimart_image_profile_fields`, `_apimart_profile_ratio_values`, `_append_query_parameter`, `_audio_ui_fields`, `_body_mapping_for_kind`, `_build_execution_manifest`, `_build_model_manifest`, `_bundle_item_summary`, `_bundle_provider_id`, `_classify_model_kind`, `_classify_models`, `_clean_base_url_tail`, `_collect_model_entry_lists`, `_collect_unsafe_tokens`, `_custom_image_ratio_policy`, `_custom_image_ui_template_profile`, `_custom_provider_extensions`, `_custom_provider_menu_badge`, `_default_ui_fields`, `_endpoint_for_kind`, `_ensure_openai_version_path`, `_execution_id`, `_extract_model_entries`, `_fetch_model_payloads`, `_fetch_models_from_remote`, `_handle_analyze_documentation`, `_handle_build_manifest_draft`, `_handle_delete_manifest_bundle`, `_handle_discover`, `_handle_list_manifest_bundles`, `_handle_save_manifest_bundle`, `_handle_validate_manifest_draft`, `_image_base_fields`, `_image_batch_field`, `_image_batch_max_for_template`, `_image_ratio_field`, `_image_size_field`, `_image_ui_fields`, `_input_slots_for_kind`, `_is_documented_or_verified_custom_provider_model`, `_is_gemini_native_models_url`, `_is_plain_json_value`, `_is_plain_object`, `_join_url`, `_json_err`, `_json_ok`, `_manifest_bundle_file`, `_migrate_stored_bundle`, `_migrate_stored_bundle_item`, `_migrate_stored_execution`, `_migrate_stored_model`, `_migrate_stored_text_execution`, `_minimal_capability_profile`, `_model_discovery_urls`, `_model_id`, `_model_id_from_native_gemini_endpoint`, `_normalize_base_url`, `_normalize_bundle_for_validation`, `_normalize_image_batch_ui_field`, `_normalize_provider_id`, `_output_type_for_kind`, `_parse_json_object`, `_plain_text`, `_read_bundle_store`, `_required_errors`, `_response_mapping_for_kind`, `_result_for_kind`, `_slug`, `_source_id_from_delete_path`, `_text_ui_fields`, `_ui_options`, `_validate_body_mapping`, `_validate_body_mapping_entry`, `_validate_endpoint`, `_validate_error_rules`, `_validate_execution_extensions`, `_validate_input_routes`, `_validate_input_slots`, `_validate_manifest_bundle`, `_validate_request_encoding`, `_validate_response_mapping`, `_validate_result`, `_validate_transport_error_policy`, `_validate_ui_schema`, `_video_ui_fields`, `_write_bundle_store`, `handle_delete`, `handle_get`, `handle_post`

## `backend.services.custom_provider_documentation_discovery`

`__init__`, `_apifox_api_bases`, `_apifox_operation_priority`, `_apifox_page_url`, `_compact_apifox_detail`, `_compact_apifox_value`, `_documentation_links_from_homepage`, `_fingerprint`, `_flatten_apifox_tree`, `_json_response_data`, `_load_apifox_site_index`, `_looks_like_apifox_document`, `_looks_like_documentation_response`, `_match_text`, `_model_ids_from_documented_paths`, `_model_upstream_id`, `_plain_document_text`, `_prepare_apifox_agent_document`, `_prepare_local_document`, `_score_apifox_candidate`, `discover_documentation_url`, `discover_model_ids`, `handle_data`, `handle_endtag`, `handle_starttag`

## `backend.services.custom_provider_documentation_service`

`__init__`, `analyze_bundle`

## `backend.services.custom_provider_documentation_transport`

`_fetch_apifox_detail_documents`, `_fetch_remote_document`, `_prepare_remote_document_snapshot`, `redirect_request`

## `backend.services.custom_provider_image_catalog`

`__init__`, `compile_image_catalog`, `documented_image_models`, `handle_data`, `handle_endtag`, `handle_starttag`, `image_capabilities`, `image_profiles`

## `backend.services.custom_provider_local_document_profiles`

`_apply_document_asset_upload`, `_apply_local_document_ratio_enum`, `_apply_local_document_seedance2_capabilities`, `_apply_local_document_video_task_lifecycle`, `_apply_seedance2_documented_capability`, `_detailed_document_operation_segments`, `_document_model_label_values`, `_document_parameter_blocks`, `_document_parameter_text_for_model`, `_documented_media_limit`, `_documented_native_gemini_image_profile`, `_documented_schema_default_is_valid`, `_documented_video_duration_schema`, `_local_document_asset_upload`, `_local_document_ratio_enum`, `_local_document_video_model_capabilities`, `_local_document_video_task_lifecycle`, `_looks_like_native_gemini_image_model`, `_markdown_table_cells`, `_markdown_table_header_index`, `_merge_documented_parameter_schema`, `_replace_or_append_documented_profile`, `_standard_image_edit_profile_from_segment`, `_standard_image_generation_profile_from_segment`, `_supplement_documented_image_edit_profiles`, `_supplement_documented_image_generation_profiles`, `_supplement_documented_native_gemini_image_profiles`, `_unique_document_values`

## `backend.services.custom_provider_media_contract`

`asset_form_fields`, `safe_asset_input_kinds`

## `backend.services.custom_provider_model_family`

`classify_custom_provider_model_family`, `is_seedance2_custom_provider_model`

## `backend.services.custom_provider_openapi_profiles`

`_asset_upload_constraints`, `_asset_upload_from_profile`, `_body_mapping_transform`, `_camel_case`, `_collect_response_paths`, `_default_value`, `_dimension_fields_from_mapping`, `_error_rules_from_profile`, `_field_id_for_property`, `_field_id_for_ui_mapping`, `_fixed_params_from_profile`, `_fixed_video_ui_field`, `_is_safe_ui_mapping_scalar`, `_mapped_default_value`, `_normalized_dimension_mapping`, `_one_dimensional_dimension_mapping`, `_operation_score`, `_pixel_dimension_tier`, `_profile_matches_model`, `_profile_media_kinds`, `_profile_request_encoding`, `_profiles_from_openapi`, `_relative_endpoint`, `_request_encoding_from_operation`, `_request_schema_from_operation`, `_resolve_json_pointer`, `_resolve_schema`, `_response_schema_from_operation`, `_safe_asset_extensions`, `_safe_asset_upload_endpoint`, `_safe_error_rule_message`, `_safe_error_rule_texts`, `_safe_http_statuses`, `_safe_response_paths`, `_safe_task_statuses`, `_schema_enum`, `_schema_is_binary`, `_schema_type`, `_size_aspect_ratio_mapping_from_schema`, `_size_aspect_ratio_mapping_from_ui_mapping`, `_task_lifecycle_from_profile`, `_ui_field_from_property`, `_ui_mappings_from_profile`

## `backend.services.custom_provider_structured_document_profiles`

`_apifox_example_result_paths`, `_apifox_page_dimension_evidence`, `_apifox_parameter_schema`, `_apifox_quality_schema`, `_apifox_request_schema`, `_apifox_response_contract`, `_apifox_size_request_contract`, `_apply_structured_dimension_evidence`, `_apply_structured_wire_models`, `_canonical_image_size_value`, `_compile_complete_structured_apifox_bundle`, `_documented_image_size_values`, `_merge_structured_apifox_profile`, `_structured_apifox_image_profile`, `_structured_apifox_native_gemini_profile`, `_structured_apifox_pages`, `_structured_profiles_cover_bundle`, `_supplement_structured_apifox_image_profiles`, `_supplement_structured_image_dimension_profiles`

## `backend.services.custom_provider_video_contracts`

`__init__`, `compile_video_catalog`, `contract_entries`, `document_contracts`, `handle_data`, `handle_endtag`, `handle_starttag`, `load_video_catalog`, `video_profiles`

## `backend.services.desktop_bridge_route_service`

`__init__`, `_cleanup_stale_project_packages`, `_copy_request_body_to_file`, `_guess_mime_type`, `_handle_discard_staged_project_package`, `_handle_local_preview`, `_handle_stage_project_package`, `_is_chrome_shell_startup_ready_diagnostic`, `_json_err`, `_json_ok`, `_parse_json_object`, `_project_package_staging_dir`, `_proxy_to_desktop_bridge`, `_quote_local_url_path`, `_resolve_proxy_timeout_seconds`, `handle_post`

## `backend.services.director_camera_route_service`

`__init__`, `_error`, `close`, `create`, `handle_post`, `publish`, `read`

## `backend.services.dreamina_cli_service`

`__init__`, `_append_runtime_output`, `_append_video_submit_common_args`, `_assets_dir`, `_build_download_dir`, `_build_login_runtime`, `_build_oauth_waiting_message_locked`, `_build_query_fallback_response`, `_build_video_queue_cached_result`, `_build_video_queue_index_entry`, `_build_video_queue_submit_id`, `_candidate_commands`, `_cleanup_empty_parents`, `_cleanup_stale_login_processes`, `_create_subprocess_env`, `_download_file`, `_download_remote_media`, `_download_tmp_root`, `_enqueue_video_generation_task`, `_ensure_command_path`, `_ensure_managed_cli`, `_extract_error_from_tail`, `_extract_explicit_fail_reason`, `_extract_fail_reason`, `_extract_gen_status`, `_extract_json_candidates`, `_extract_manual_login_links_from_lines`, `_extract_oauth_labeled_value`, `_extract_oauth_material_from_text`, `_extract_outputs`, `_extract_submit_id`, `_finalize_login_runtime`, `_finish_video_queue_item`, `_flatten_dedupe_key`, `_flatten_local_output_path`, `_get_active_login_proc`, `_get_registered_task_type`, `_get_video_queue_index_locked`, `_get_video_queue_locked`, `_get_video_queue_retry_delay_sec`, `_inline_image_signature_matches`, `_is_explicit_terminal_fail_reason`, `_is_http_url`, `_is_login_command`, `_is_path_inside`, `_is_terminal_query_fail_reason`, `_is_transient_query_error`, `_is_video_concurrency_error`, `_is_video_queue_submit_id`, `_is_video_task_type`, `_iter_payload_dicts`, `_list_windows_dreamina_processes`, `_load_config`, `_load_flatten_index`, `_load_settings`, `_load_video_queue_index`, `_lookup_flattened_output`, `_mark_login_success`, `_mark_login_timeout`, `_mark_qr_ready`, `_mark_query_called`, `_materialize_inline_image_data_url`, `_monitor_login_process`, `_move_file_with_retry`, `_next_flat_output_path`, `_normalize_gen_status`, `_normalize_image_generate_num`, `_normalize_login_mode`, `_normalize_login_response_payload`, `_normalize_manual_url_candidate`, `_normalize_media_inputs`, `_normalize_runtime_message`, `_normalize_video_model_version_for_queue`, `_normalize_virtual_media_path`, `_output_dir`, `_parse_json_from_output`, `_parse_json_value_from_output`, `_query_task_list_entry`, `_query_video_queue_index_item`, `_query_video_queue_item`, `_register_submit_task`, `_relative_output_path`, `_remember_flattened_output`, `_remember_video_queue_index_entry`, `_remember_video_queue_item`, `_reset_runtime_locked`, `_resolve_command_path`, `_resolve_local_media_path`, `_resolve_login_timeout_sec`, `_resolve_managed_cli_binary`, `_resolve_multimodal_input_limits`, `_resolve_stored_output_path`, `_resolve_video_query_fallback`, `_resolve_video_queue_lane`, `_retire_video_queue_worker_locked`, `_run_command`, `_run_credit_query_singleflight`, `_run_login_sequence`, `_run_video_queue_worker`, `_runtime_snapshot`, `_safe_get_dir`, `_save_flatten_index`, `_save_video_queue_index`, `_set_runtime_failure`, `_should_queue_video_generation_task`, `_start_login_subprocess`, `_start_oauth_checklogin`, `_submit_generation_task`, `_submit_generation_task_direct`, `_sync_manual_login_links_locked`, `_sync_oauth_material_locked`, `_terminate_login_process`, `_terminate_process_tree`, `_to_status_phase`, `_uploads_dir`, `_wait_video_queue_item_done`, `cancel_video_queue_task`, `get_login_runtime`, `get_qr_png`, `get_status`

## `backend.services.dreamina_route_service`

`__init__`, `_binary`, `_import_login_response`, `_json_err`, `_json_ok`, `_logout_response`, `_parse_json_object`, `_parse_payload_flag`, `_parse_query`, `_parse_query_flag`, `_start_login_response`, `_submit_response`, `_video_gate_denial_response`, `handle_get`, `handle_post`

## `backend.services.file_save_migration_runner`

`__init__`, `_copy_file_verified`, `_file_digest`, `_files_match`, `_move_file_with_copy_fallback`, `_resolve_migration_target`, `count_files`, `move_legacy_default_tree`, `move_missing_tree`, `move_missing_tree_with_progress`, `remove_empty_dirs`

## `backend.services.file_save_path_service`

`__init__`, `_is_path_inside_system_temp`, `_is_path_policy_test_residue`, `_legacy_default_candidates`, `_new_file_save_migration_job_id`, `_normalize_current_paths`, `_path_at`, `_read_user_settings`, `_replace_legacy_default_path`, `apply_file_save_paths`, `build_file_save_migration_steps`, `clear_system_file_save_paths`, `configure`, `count_file_save_migration_files`, `current_file_save_paths`, `derive_runtime_paths`, `ensure_storage_dirs`, `file_save_migration_public_job`, `file_save_paths_from_settings`, `get_file_save_migration_status`, `has_file_save_paths`, `infer_data_dir_from_temp_dir`, `is_path_inside`, `is_same_or_nested_path`, `is_user_managed_file_save_paths`, `is_using_default_file_save_paths`, `jobs`, `legacy_default_file_save_path_sets`, `lock`, `migrate_legacy_default_file_save_paths`, `migrate_legacy_default_files_to_current`, `migrate_system_file_save_paths_to_user_settings`, `move_legacy_default_tree`, `move_missing_tree`, `move_missing_tree_with_file_save_progress`, `normalize_file_save_paths_for_policy`, `normalize_storage_dir`, `persist_local_file_save_paths_if_needed`, `read_system_file_save_paths`, `remove_empty_dirs`, `run_file_save_migration_job`, `same_storage_path`, `should_ignore_system_file_save_paths`, `snapshot_file_save_migration_job`, `start_file_save_migration`, `unique_storage_paths`, `update_file_save_migration_job`, `validate_file_save_paths`

## `backend.services.hot_update_service`

`__init__`, `_schedule_restart`, `_set_cached_update_info`, `apply_hot_update`, `build_github_release_update_info`, `build_local_update_preview`, `build_update_info`, `check_for_updates`, `decode_proc_output`, `do_update_check`, `extract_preview_video_url_from_notes`, `fetch_latest_github_release`, `fetch_update_manifest`, `get_cached_update_info`, `get_git_remotes`, `get_manifest_preview_video_url`, `get_restart_script_path`, `get_update_platform_key`, `hot_update_status`, `is_downloadable_release_asset_name`, `is_local_version_newer`, `is_remote_version_newer`, `normalize_version`, `select_git_remote`, `select_github_release_download_url`, `select_manifest_download_url`, `update_check_loop`, `version_parts`

## `backend.services.http_route_dispatcher`

`__init__`, `_handle_heartbeat_stream`, `_handle_update_apply`, `_handle_update_check`, `_handle_update_local_preview`, `_parse_query`, `_parse_query_flag`, `_runtime_info_payload`, `handle_delete`, `handle_get`, `handle_head`, `handle_patch`, `handle_post`

## `backend.services.image_derivative_cache`

`_stamp`, `collect_cached_derivatives`

## `backend.services.json_file_route_service`

`__init__`, `_asset_primary_media_paths`, `_delete_json_file`, `_delete_project_file`, `_first_query_value`, `_generation_history_media_exists`, `_json_err`, `_json_ok`, `_list_assets`, `_list_json_objects`, `_list_projects`, `_load_file_save_migration_status`, `_load_json_file`, `_load_project`, `_load_user_json`, `_looks_like_preview_derivative`, `_normalize_virtual_path`, `_parse_int`, `_parse_json_object`, `_parse_json_value`, `_preserve_corrupt_project_file`, `_project_backup_path`, `_project_backup_paths`, `_project_has_meaningful_content`, `_project_name_from_filename`, `_read_json_file`, `_read_project_file`, `_read_valid_project_backup`, `_rename_project`, `_resolve_flat_file_path`, `_safe_flat_filename`, `_safe_json_filename`, `_safe_name`, `_safe_project_path_fragment`, `_save_asset`, `_save_project`, `_save_user_json`, `_save_workflow`, `_start_file_save_migration_job`, `_user_json_backup_path`, `_valid_json_path_fragment`, `_validate_project_payload`, `_virtual_media_path_exists`, `_write_json_file`, `_write_project_backup_chain`, `handle_delete`, `handle_get`, `handle_patch`, `handle_post`

## `backend.services.library_file_route_service`

`__init__`, `_delete_preset`, `_extension_from_data_url_header`, `_json_err`, `_json_ok`, `_normalize_preset_desc`, `_normalize_preset_template`, `_normalize_preset_thumb_local_path`, `_normalize_preset_trigger_mode`, `_normalize_preset_type`, `_parse_json_object`, `_preset_dir`, `_preset_meta_path`, `_preset_path`, `_preset_settings_path`, `_preset_thumb_abs_path`, `_preset_thumb_user_root`, `_read_preset_settings`, `_read_presets`, `_remove_preset_thumb`, `_safe_name`, `_save_preset`, `_save_preset_settings`, `_save_preset_thumb`, `_save_thumb`, `handle_get`, `handle_post`

## `backend.services.local_api_access_policy`

`is_sensitive_api_path`

## `backend.services.local_media_processing_route_service`

`__init__`, `_build_equal_storyboard_segments`, `_detect_storyboard_scene_segments`, `_extract_video_poster_fields`, `_ffmpeg`, `_ffprobe`, `_ffprobe_duration_sec`, `_ffprobe_has_audio`, `_ffprobe_video_fps_int`, `_ffprobe_video_wh`, `_format_storyboard_frame_time`, `_handle_audio_compose`, `_handle_audio_cut`, `_handle_video_clip_export`, `_handle_video_compose`, `_handle_video_cut`, `_handle_video_first_frame`, `_handle_video_meta`, `_handle_video_reverse`, `_handle_video_separate_audio_video`, `_handle_video_storyboard_frames`, `_json_err`, `_json_ok`, `_merge_storyboard_segments_to_limit`, `_new_filename`, `_normalize_fps_int`, `_normalize_requested_clip_fps`, `_normalize_storyboard_frame_count`, `_output_dir`, `_parse_json_object`, `_parse_ratio`, `_read_ffprobe_json`, `_read_json_request`, `_resolve_storyboard_frame_segments`, `_run_process`, `_startupinfo`, `_validate_src_path`, `handle_post`, `lambda`

## `backend.services.media_file_route_service`

`__init__`, `_add_output_derivative_delete_candidate`, `_assets_dir`, `_build_image_derivative_target`, `_build_output_index_item`, `_build_remote_download_request`, `_classify_media_kind`, `_collect_output_derivative_delete_targets`, `_ensure_output_index_root`, `_extension_from_content_type`, `_ffprobe`, `_finish_save_output_from_url_owner`, `_generate_image_derivative_payload`, `_get_output_index_item`, `_get_output_url_dedupe_map`, `_handle_discard_staged_asset_upload`, `_handle_grid_tiles_crop`, `_handle_images_derivatives_ensure`, `_handle_output_files_delete`, `_handle_output_files_list`, `_handle_output_video_thumbnail`, `_handle_save_output`, `_handle_save_output_from_url`, `_handle_stage_asset_upload`, `_handle_upload`, `_hash_dedupe_key`, `_image_has_alpha`, `_image_variant_needs_alpha`, `_is_allowlisted_download_host`, `_is_path_inside`, `_is_retryable_download_error`, `_join_virtual_local_path`, `_json_err`, `_json_ok`, `_load_output_index`, `_lookup_saved_output_from_url`, `_normalize_output_image_ext`, `_normalize_posix_rel_path`, `_output_dir`, `_output_index_file`, `_output_index_item_to_media_payload`, `_parse_grid_count`, `_parse_image_quality`, `_parse_int`, `_parse_json_object`, `_prepare_grid_tile_for_save`, `_prune_output_index_for_directory`, `_quote_download_url_for_request`, `_read_output_media_dimensions`, `_remember_saved_output_from_url`, `_remove_output_index_references`, `_remove_partial_download`, `_reserve_unique_upload_file`, `_resolve_output_file_delete_path`, `_resolve_output_list_dir`, `_safe_filename`, `_save_grid_tile_image`, `_save_image_derivative_variant`, `_save_output_index`, `_uploads_dir`, `_user_dir`, `_validate_download_host`, `_wait_for_save_output_from_url_owner`, `_write_image_derivative_variant`, `_write_reserved_upload_file`, `_write_unique_upload_file`, `augment_saved_media_response`, `collect_image_derivative_payload`, `handle_get`, `handle_post`, `lambda`, `normalize_virtual_local_path`, `resolve_local_virtual_path`, `resolve_virtual_media_root`

## `backend.services.model_catalog_route_service`

`__init__`, `_cache_request_headers`, `_handle_catalog`, `_header_value`, `_json_err`, `_parse_query`, `handle_get`

## `backend.services.object_storage_route_service`

`__init__`, `_build_object_key`, `_build_object_request_url`, `_build_public_url`, `_canonical_uri`, `_content_length`, `_content_type`, `_default_resolve_host_addresses`, `_delete_best_effort`, `_execute_signed_request`, `_handle_test`, `_handle_upload`, `_hmac`, `_json_err`, `_json_ok`, `_normalize_config`, `_open_no_redirect`, `_parse_multipart_upload`, `_read_error_excerpt`, `_resolve_media_kind`, `_sha256_hex`, `_signed_request`, `_upload`, `_validate_remote_url`, `_verify_public_read`, `handle_post`, `redirect_request`

## `backend.services.outbound_http_transport`

`__init__`, `_build_outbound_ssl_context`, `_request`, `_reset_outbound_tls_state_for_tests`, `_resolve_certifi_ca_bundle`, `_resolve_environment_ca_bundles`, `build_opener`, `cert_verify`, `delete`, `exceptions`, `get`, `get_outbound_ssl_context`, `get_outbound_tls_status`, `get_requests_client`, `get_requests_session`, `head`, `init_poolmanager`, `is_loopback_http_url`, `options`, `patch`, `post`, `proxy_manager_for`, `put`, `request`, `urlopen`

## `backend.services.person_replacement_identity_service`

`__init__`, `_append_to_tracklet`, `_build_tracklets`, `_centroid`, `_clamp`, `_cluster_tracklets`, `_normalise_samples`, `_sample_sort_key`, `_similarity`, `_unit_vector`, `associate_person_embeddings`, `find`, `union`

## `backend.services.person_replacement_keyframe_worker_client`

`select`

## `backend.services.person_replacement_model_pack_route_service`

`__init__`, `_classify_person_orientation`, `_configured_model_sources`, `_configured_orientation_model_path`, `_configured_reid_model_sources`, `_decode_yolox_people`, `_detect_people`, `_detect_people_in_image`, `_download_from_sources`, `_download_to_file`, `_expand_detection_bbox`, `_extract_reid_embedding`, `_get_cv2`, `_get_network`, `_get_orientation_network`, `_get_reid_network`, `_identify_people`, `_install`, `_json_err`, `_json_ok`, `_manifest_path`, `_mark_installed_progress`, `_model_path`, `_new_progress`, `_normalise_bbox`, `_orientation_model_metadata`, `_pack_dir`, `_parse_json_body`, `_progress_snapshot`, `_read_image`, `_read_valid_manifest`, `_reid_model_path`, `_resolve_image_path`, `_resolve_person_orientation`, `_set_progress`, `_sha256`, `_source_label`, `_status_payload`, `handle_get`, `handle_post`, `select_video_keyframe`

## `backend.services.remote_proxy_route_service`

`__init__`, `_allow_image_task_probe_short_circuit`, `_binghuo_gate_denial_response`, `_build_apimart_presign_url`, `_collect_forwarded_task_headers`, `_collect_response_headers`, `_extract_bearer_token`, `_extract_chat_completion_text_parts`, `_extract_proxy_api_key`, `_extract_runninghub_workflow_id`, `_extract_task_id_from_text`, `_handle_apimart_official_image_upload`, `_handle_apimart_presigned_upload`, `_handle_apimart_upload_proxy`, `_handle_chat_proxy`, `_handle_completion_proxy`, `_handle_image_proxy`, `_handle_image_proxy_requests`, `_handle_image_proxy_urllib`, `_handle_local_media_upload_proxy`, `_handle_runninghub_task_action`, `_handle_runninghub_workflow_run`, `_handle_task_proxy`, `_handle_upload_proxy`, `_is_agnes_video_create_endpoint`, `_is_binghuo_generation_endpoint`, `_is_grsai_generate_endpoint`, `_is_grsai_query_endpoint`, `_is_public_upload_api_url`, `_is_runninghub_query_endpoint`, `_iter_local_media_multipart`, `_iter_sse_data_lines`, `_json_err`, `_json_ok`, `_normalize_apimart_base_url`, `_normalize_chat_completion_sse_response`, `_normalize_data_prefixed_json_text`, `_normalize_runninghub_instance_type`, `_parse_json_object`, `_parse_multipart_upload`, `_parse_query`, `_pop_request_timeout_seconds`, `_post_json_to_remote`, `_proxy_response`, `_read_apimart_upload_request`, `_read_json_request`, `_requests_module`, `_resolve_legacy_proxy_credentials`, `_resolve_runninghub_base_url`, `_sanitize_multipart_filename`, `_should_forward_task_proxy_header`, `_should_return_task_proxy_response_header`, `_urlopen_no_redirect`, `_validate_proxy_api_url`, `_vip_gate_denial_response`, `handle_get`, `handle_post`, `redirect_request`

## `backend.services.remote_url_guard`

`_is_blocked_ip_address`, `_is_numeric_ipv4_literal_variant`, `_normalize_host`, `_parse_ip_address`, `is_proxy_fake_ip_address`, `normalize_remote_proxy_url`, `resolve_host_addresses`

## `backend.services.request_body_stream`

`_stream_error`, `copy_request_body_to_file`

## `backend.services.resolved_media_files`

`prepare_resolved_media_file`

## `backend.services.runninghub_definition_service`

`fetch_runninghub_definition`

## `backend.services.smart_clip_route_service`

`__init__`, `_ffmpeg`, `_ffprobe`, `_ffprobe_duration_sec`, `_ffprobe_video_size`, `_handle_start`, `_handle_status`, `_json_err`, `_json_ok`, `_new_job_id`, `_output_dir`, `_parse_json_object`, `_require_scene_dependencies`, `_run_job`, `_run_process`, `_startupinfo`, `_update`, `_validate_src_path`, `cleanup`, `handle_get`, `handle_post`, `lambda`

## `backend.services.smart_clip_segment_planner`

`_run_detector_boundaries`, `_timecode_seconds`, `detect_black_intervals`, `equal_split`, `merge_segments_to_limit`, `normalize_smart_clip_fps`, `normalize_smart_clip_max_segment_duration`, `normalize_smart_clip_max_segments`, `normalize_smart_clip_output_mode`, `postprocess_segments`, `run_detect_adaptive_boundaries`, `run_detect_content_boundaries`, `split_segments_to_duration_limit`

## `backend.services.story_asset_local_extraction_route_service`

`__init__`, `_json_err`, `_json_ok`, `_parse_chunks`, `handle_post`

## `backend.services.story_asset_local_extraction_worker_client`

`__init__`, `_ensure_process`, `_python_candidates`, `_read_stdout`, `_reset_process`, `close`, `extract`, `resolve_python`, `worker_script`

## `backend.services.story_document_route_service`

`__init__`, `_content_type`, `_extract_document`, `_extract_docx`, `_extract_pdf`, `_extract_txt`, `_finalize_text`, `_get_pdf_reader_factory`, `_json_err`, `_json_ok`, `_looks_binary_text`, `_normalize_text`, `_parse_multipart_file`, `_safe_file_name`, `_validate_docx_archive`, `handle_post`

## `backend.services.storyboard3d_model_pack_route_service`

`__init__`, `_asset`, `_begin_install_progress`, `_classify_asset`, `_discovered_asset`, `_download_to_file`, `_expected_asset_count`, `_extract_selected_assets`, `_filename_tokens`, `_install`, `_json_err`, `_json_ok`, `_manifest_path`, `_mark_installed_progress`, `_new_progress`, `_pack_dir`, `_progress_snapshot`, `_public_asset`, `_public_manifest_asset`, `_read_valid_manifest`, `_safe_filename`, `_set_download_progress`, `_set_progress`, `_sha256`, `_status_payload`, `handle_get`, `handle_post`

## `backend.services.streaming_route_response`

`create_event_stream_response`, `send_event_stream_response`

## `backend.services.subscription_client`

`__init__`, `_emit_diagnostic`, `_extract_payload_dict`, `_fetch_status_payload`, `_log_subscription_diagnostic`, `_normalize_status`, `_request_binary`, `_request_json`, `_safe_error_metadata`, `activate_cdkey`, `evaluate_install_active`, `extract_device_id_from_request`, `extract_install_id_from_request`, `fetch_model_catalog`, `fetch_subscription_status`, `is_install_entitled_for_model`, `normalize_device_id`, `normalize_install_id`, `report_app_startup`, `subscription_required_payload`

## `backend.services.subscription_gate_manifest`

`_build_alias_map`, `_build_prefix_rules`, `_legacy_alias_tuple`, `_load_canonical_excludes`, `_load_subscription_gate_document`, `_load_subscription_gate_manifests`, `_normalize_gate_entry`, `_runninghub_model_id`, `_string_tuple`, `get_runninghub_subscription_workflow_ids`, `get_subscription_gate_active_only_model_ids`, `get_subscription_gate_manifest_path`, `get_subscription_gate_model_id_by_key`, `get_subscription_gate_model_ids`, `get_subscription_gate_model_name_map`, `iter_subscription_gate_manifests`, `normalize_subscription_gate_model_id`

## `backend.services.subscription_gate_service`

`__init__`, `_cache_key`, `_cache_vip_allow_decision`, `_check_vip_subscription_gate_uncached`, `_extract_device_id_from_request`, `_get_cached_vip_allow_decision`, `_is_install_entitled_for_model`, `_log_first_vip_gate_success`, `_mark_first_vip_gate_success_log`, `build_subscription_denial_payload`, `check_vip_subscription_gate`, `clear_vip_allow_cache`, `extract_catalog_model_entitlements`, `extract_entitled_model_ids`, `extract_expires_at`, `extract_install_id_from_request`, `normalize_vip_model_id`

## `backend.services.subscription_route_service`

`__init__`, `_activation_missing_payload`, `_extract_device_id`, `_handle_activate`, `_handle_authorization_clear`, `_handle_status`, `_json_err`, `_json_ok`, `_parse_query`, `_subscription_missing_payload`, `_subscription_unavailable_payload`, `_with_contact_defaults`, `handle_get`, `handle_post`

## `backend.services.video_matting_route_service`

`__init__`, `_download_remote_bytes`, `_find_required_items`, `_guess_filename`, `_handle_run`, `_is_runninghub_url_for_base`, `_json_err`, `_materialize_media_url`, `_normalize_instance_type`, `_normalize_runninghub_base_url`, `_parse_json_object`, `_post_runninghub_app`, `_proxy_response`, `_requests`, `_resolve_local_file`, `_upload_to_runninghub`, `_urlopen_no_redirect`, `handle_post`, `redirect_request`

## `backend.workers.person_replacement_keyframe_worker`

`_candidate_score`, `_finite_number`, `_frame_sharpness`, `_person_visibility_score`, `_write_jpeg`, `build_person_keyframe_sample_times`, `select_best_person_keyframe_candidate`, `select_person_keyframe`
