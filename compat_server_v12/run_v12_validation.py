#!/usr/bin/env python3
from __future__ import annotations
import json,subprocess,sys
from pathlib import Path
HERE=Path(__file__).resolve().parent;ROOT=HERE.parent
steps=[
 ('frontend_inventory',[sys.executable,str(HERE/'scan_frontend_routes_v12.py')]),
 ('whole_app_coverage',[sys.executable,str(HERE/'build_whole_app_coverage_v12.py')]),
 ('http_contracts',[sys.executable,str(HERE/'run_contract_tests_v12.py')]),
 ('frontend_integration',[sys.executable,str(HERE/'run_frontend_integration_v12.py')]),
 ('workflow_replay',[sys.executable,str(HERE/'run_workflow_replay_v12.py')]),
 ('legacy_unit_tests',[sys.executable,'-m','pytest','-q',str(HERE/'tests'/'test_contracts.py')]),
 ('local_entitlement_tests',[sys.executable,'-m','pytest','-q',str(HERE/'tests'/'test_local_entitlements.py')]),
 ('first_run_user_settings_tests',[sys.executable,'-m','pytest','-q',str(HERE/'tests'/'test_first_run_user_settings.py')]),
 ('canvas_shortcuts_tests',[sys.executable,'-m','pytest','-q',str(HERE/'tests'/'test_canvas_shortcuts_v12.py')]),
 ('windows_image_path_tests',[sys.executable,'-m','pytest','-q',str(HERE/'tests'/'test_windows_image_paths.py')]),
 ('runninghub_transport_tests',[sys.executable,'-m','pytest','-q',str(HERE/'tests'/'test_runninghub_transport.py')]),
 ('provider_proxy_tests',[sys.executable,'-m','pytest','-q',str(HERE/'tests'/'test_provider_proxy_v12.py')]),
 ('output_download_tests',[sys.executable,'-m','pytest','-q',str(HERE/'tests'/'test_output_download_v12.py')]),
 ('secure_settings_tests',[sys.executable,'-m','pytest','-q',str(HERE/'tests'/'test_secure_settings_v12.py')]),
 ('person_replacement_migration_tests',[sys.executable,'-m','pytest','-q',str(HERE/'tests'/'test_person_replacement_migration_v12.py')]),
 ('person_replacement_api_tests',[sys.executable,'-m','pytest','-q',str(HERE/'tests'/'test_person_replacement_api_v12.py')]),
 ('orientation_model_cache_tests',[sys.executable,'-m','pytest','-q',str(HERE/'tests'/'test_orientation_model_cache_v12.py')]),
 ('web_media_task_tests',[sys.executable,'-m','pytest','-q',str(HERE/'tests'/'test_web_media_tasks_v12.py')]),
 ('web_voice_edit_tests',[sys.executable,'-m','pytest','-q',str(HERE/'tests'/'test_web_voice_edits_v12.py')]),
 ('frontend_unit_tests',['node','--test',str(HERE/'tests'/'frontend_startup_v12.test.mjs'),str(HERE/'tests'/'local_entitlements_v12.test.mjs'),str(HERE/'tests'/'config_secure_storage_v12.test.mjs'),str(HERE/'tests'/'image_default_provider_v12.test.mjs'),str(HERE/'tests'/'image_ratio_policy_v12.test.mjs'),str(HERE/'tests'/'requester_post_v12.test.mjs'),str(HERE/'tests'/'video_output_recovery_v12.test.mjs'),str(HERE/'tests'/'web_media_task_bridge_v12.test.mjs'),str(HERE/'tests'/'vip_badges_v12.test.mjs'),str(HERE/'tests'/'vip_runninghub_workflows_v12.test.mjs')]),
 ('inheritance',[sys.executable,str(HERE/'validate_inheritance_v12.py')]),
]
rows=[]
for name,cmd in steps:
    cp=subprocess.run(cmd,cwd=ROOT,capture_output=True,text=True,encoding='utf-8',errors='replace',timeout=180)
    rows.append({'name':name,'passed':cp.returncode==0,'returncode':cp.returncode,'stdoutTail':cp.stdout[-4000:],'stderrTail':cp.stderr[-2000:]})
    print(f"[{ 'PASS' if cp.returncode==0 else 'FAIL' }] {name}")
result={'passed':sum(x['passed'] for x in rows),'total':len(rows),'steps':rows}
(ROOT/'docs'/'V12_VALIDATION_SUMMARY.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf-8')
print(json.dumps({'passed':result['passed'],'total':result['total']},indent=2))
raise SystemExit(0 if result['passed']==result['total'] else 1)
