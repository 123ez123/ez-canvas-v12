#!/usr/bin/env python3
"""Replay safe contract cases against original native and V10 compatibility backends.

Designed for the original Apple Silicon Mac where the preserved native backend can run.
The script intentionally avoids mutation-heavy/provider-billing cases by default.
"""
from __future__ import annotations
import argparse,json,sys
from pathlib import Path
import requests

DEFAULT_CASES = Path(__file__).with_name("safe_contract_cases.json")

def normalize(headers, status, body):
    content_type=(headers.get('content-type') or '').split(';',1)[0].strip().lower()
    try: parsed=body.json() if 'json' in content_type else body.text
    except Exception: parsed=body.text
    return {'status':status,'contentType':content_type,'body':parsed}

def call(base, case):
    method=case['method']; path=case['path']; kwargs={'timeout':case.get('timeout',15)}
    if 'json' in case:kwargs['json']=case['json']
    if 'headers' in case:kwargs['headers']=case['headers']
    r=requests.request(method,base.rstrip('/')+path,**kwargs)
    return normalize(r.headers,r.status_code,r)

def diff(a,b):
    return {'sameStatus':a['status']==b['status'],'sameContentType':a['contentType']==b['contentType'],'sameBody':a['body']==b['body']}

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--native',default='http://127.0.0.1:8777');ap.add_argument('--recovered',default='http://127.0.0.1:8778');ap.add_argument('--cases',default=str(DEFAULT_CASES));ap.add_argument('--out',default='native_diff_results_v10.json');args=ap.parse_args()
    cases=json.loads(Path(args.cases).read_text(encoding='utf-8'))
    results=[]
    for case in cases:
        row={'name':case['name'],'method':case['method'],'path':case['path']}
        try:row['native']=call(args.native,case)
        except Exception as exc:row['nativeError']=repr(exc)
        try:row['recovered']=call(args.recovered,case)
        except Exception as exc:row['recoveredError']=repr(exc)
        if 'native' in row and 'recovered' in row:row['diff']=diff(row['native'],row['recovered'])
        results.append(row)
    Path(args.out).write_text(json.dumps(results,ensure_ascii=False,indent=2),encoding='utf-8')
    matched=sum(1 for r in results if r.get('diff',{}).get('sameStatus') and r.get('diff',{}).get('sameContentType') and r.get('diff',{}).get('sameBody'))
    print(f'{matched}/{len(results)} exact matches; wrote {args.out}')
if __name__=='__main__':main()
