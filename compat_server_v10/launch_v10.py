#!/usr/bin/env python3
from __future__ import annotations
import argparse, os
import uvicorn

def main():
    p=argparse.ArgumentParser(description='Launch SHUO Canvas recovered V10 backend')
    p.add_argument('--host',default='127.0.0.1')
    p.add_argument('--port',type=int,default=None)
    p.add_argument('--drop-in',action='store_true',help='Use original backend port 8777 so recovered renderer can connect without source changes')
    p.add_argument('--state-dir',default='')
    a=p.parse_args()
    if a.state_dir: os.environ['SHUO_V10_STATE_DIR']=a.state_dir
    port=a.port if a.port is not None else (8777 if a.drop_in else 8778)
    uvicorn.run('app:app',host=a.host,port=port,log_level='info')
if __name__=='__main__':main()
