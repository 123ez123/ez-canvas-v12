from fastapi import FastAPI, Request
from fastapi.responses import JSONResponse, Response
app=FastAPI()
@app.get('/system_stats')
def stats(): return {'system':{'comfyui_version':'V11-mock','os':'mock'},'devices':[]}
@app.get('/queue')
def queue(): return {'queue_running':[],'queue_pending':[]}
@app.post('/prompt')
async def prompt(req:Request):
    body=await req.json(); return {'prompt_id':'v11-mock-prompt','number':1,'node_errors':{},'echoClient':body.get('client_id','')}
@app.get('/history/{prompt_id}')
def history(prompt_id:str): return {prompt_id:{'status':{'status_str':'success','completed':True,'messages':[]},'outputs':{'1':{'images':[{'filename':'v11.png','subfolder':'','type':'output'}]}}}}
@app.get('/view')
def view(filename:str='',subfolder:str='',type:str='output'): return Response(content=b'\x89PNG\r\n\x1a\n',media_type='image/png')
@app.post('/upload/image')
async def upload(req:Request): return {'name':'v11-upload.png','subfolder':'','type':'input'}
