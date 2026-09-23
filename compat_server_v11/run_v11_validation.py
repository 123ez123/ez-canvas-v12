#!/usr/bin/env python3
from __future__ import annotations
import json,subprocess,sys
from pathlib import Path
HERE=Path(__file__).resolve().parent;ROOT=HERE.parent
steps=[
 ('frontend_inventory',[sys.executable,str(HERE/'scan_frontend_routes_v11.py')]),
 ('whole_app_coverage',[sys.executable,str(HERE/'build_whole_app_coverage_v11.py')]),
 ('http_contracts',[sys.executable,str(HERE/'run_contract_tests_v11.py')]),
 ('frontend_integration',[sys.executable,str(HERE/'run_frontend_integration_v11.py')]),
 ('workflow_replay',[sys.executable,str(HERE/'run_workflow_replay_v11.py')]),
 ('legacy_unit_tests',[sys.executable,'-m','pytest','-q',str(HERE/'tests'/'test_contracts.py')]),
 ('inheritance',[sys.executable,str(HERE/'validate_inheritance_v11.py')]),
]
rows=[]
for name,cmd in steps:
    cp=subprocess.run(cmd,cwd=ROOT,capture_output=True,text=True,timeout=180)
    rows.append({'name':name,'passed':cp.returncode==0,'returncode':cp.returncode,'stdoutTail':cp.stdout[-4000:],'stderrTail':cp.stderr[-2000:]})
    print(f"[{ 'PASS' if cp.returncode==0 else 'FAIL' }] {name}")
result={'passed':sum(x['passed'] for x in rows),'total':len(rows),'steps':rows}
(ROOT/'docs'/'V11_VALIDATION_SUMMARY.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf-8')
print(json.dumps({'passed':result['passed'],'total':result['total']},indent=2))
raise SystemExit(0 if result['passed']==result['total'] else 1)
