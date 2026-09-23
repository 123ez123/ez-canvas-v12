globalThis.location = { protocol: 'file:' };
globalThis.window = undefined;

const apiBase = new URL('../source/api/', import.meta.url);
const srcBase = new URL('../source/src/', import.meta.url);
const projects = await import(new URL('projectsV2Api.js', apiBase));
const runtime = await import(new URL('runtimeApi.js', apiBase));
const config = await import(new URL('configApi.js', apiBase));
const settings = await import(new URL('userSettingsApi.js', apiBase));
const shortcuts = await import(new URL('canvasShortcutsApi.js', apiBase));
const story = await import(new URL('storyWorkspaceApi.js', apiBase));
const storyDoc = await import(new URL('storyDocumentApi.js', apiBase));
const presets = await import(new URL('promptPresetsApi.js', apiBase));
const dreamina = await import(new URL('dreaminaGenApi.js', apiBase));
const dreaminaCli = await import(new URL('dreaminaCliApi.js', apiBase));
const personWorkspace = await import(new URL('personReplacementWorkspaceApi.js', apiBase));
const personPack = await import(new URL('personReplacementModelPackApi.js', apiBase));
const videoMeta = await import(new URL('videoMetaApi.js', apiBase));
const videoThumb = await import(new URL('videoThumbApi.js', apiBase));
const videoReverse = await import(new URL('videoReverseApi.js', apiBase));
const videoSeparate = await import(new URL('videoAudioSeparationApi.js', apiBase));
const storyboardFrames = await import(new URL('storyboardVideoFrameApi.js', apiBase));
const smartClip = await import(new URL('services/smartClipJobService.js', srcBase));
const providerTest = await import(new URL('providerConnectionTestApi.js', apiBase));
const requesterMod = await import(new URL('requester.js', apiBase));
const projectPackage = await import(new URL('projectPackageApi.js', apiBase));

const fixtureVideo = '/output/v11_fixture.mp4';
const fixtureImage = '/output/v11_fixture.png';
const stamp = Date.now();
const results = [];

async function step(module, name, fn, {weight=1, limitation=''}={}) {
  const started=Date.now();
  try {
    const value=await fn();
    results.push({module,name,passed:true,weight,durationMs:Date.now()-started,value});
    return value;
  } catch (e) {
    results.push({module,name,passed:false,weight,durationMs:Date.now()-started,error:String(e?.stack||e),limitation});
    return null;
  }
}
function assert(cond,msg){if(!cond)throw new Error(msg);}

// Startup / settings
await step('Startup & Settings','runtime-info',async()=>{const r=await runtime.fetchAppRuntimeInfoFromServer();assert(r.recoveryVersion==='V11','runtime version');return {version:r.version,recoveryVersion:r.recoveryVersion};});
await step('Startup & Settings','api-config-roundtrip',async()=>{await config.saveApiConfigToServer({marker:stamp,providers:{comfyui:{apiUrl:'127.0.0.1:8188'}}});config.clearApiConfig();const r=await config.fetchApiConfigFromServer();assert(r.marker===stamp,'config marker');return {marker:r.marker};});
await step('Startup & Settings','user-settings-roundtrip',async()=>{await settings.saveUserSettingsToServer({marker:stamp,theme:'dark'});const r=await settings.fetchUserSettingsFromServer();assert(r.marker===stamp,'settings marker');return r;});
await step('Startup & Settings','shortcuts-roundtrip',async()=>{await shortcuts.saveCanvasShortcuts({save:'Cmd+S',undo:'Cmd+Z'},11);const r=await shortcuts.fetchCanvasShortcuts();assert(r.revision===11,'shortcut revision');return r;});
await step('Startup & Settings','prompt-preset-roundtrip',async()=>{await presets.savePromptPresetToServer({nodeType:'ai-image',title:'V11 preset',template:'cinematic portrait'});const r=await presets.fetchPromptPresetsFromServer();assert(r&&typeof r==='object','preset response');return {keys:Object.keys(r).slice(0,6)};});

// Project + canvas persistence
let savedProject;
await step('Project & Canvas','project-save-load-canvas',async()=>{
  const payload={projectName:`V11 Workflow ${stamp}`,activeCanvasId:'canvas_main',canvases:[{id:'canvas_main',name:'Main Canvas',viewport:{x:120,y:80,zoom:0.8},nodes:[{id:'txt1',type:'SourceTextNode',x:100,y:120,data:{text:'V11 test'}},{id:'img1',type:'SourceImageNode',x:500,y:120,data:{src:fixtureImage}}],edges:[{id:'e1',source:'txt1',target:'img1'}]}]};
  savedProject=await projects.saveV2ProjectToServer(payload);assert(savedProject?.filename,'filename missing');
  const loaded=await projects.fetchV2ProjectFromServer(savedProject.filename);assert(loaded?.canvases?.[0]?.nodes?.length===2,'nodes not preserved');assert(loaded.canvases[0].edges.length===1,'edge not preserved');return {filename:savedProject.filename,nodes:2,edges:1};
});
await step('Project & Canvas','project-list-rename-reload',async()=>{const list=await projects.fetchV2ProjectsFromServer();assert(list.length>=1,'project list empty');const rn=await projects.renameV2ProjectOnServer(savedProject.filename,`V11 Renamed ${stamp}`);const loaded=await projects.fetchV2ProjectFromServer(rn.filename||savedProject.filename);assert(loaded,'renamed project missing');return {count:list.length,rename:rn};});

// Project package staging uses the original recovered projectPackageApi.js.
await step('Project Package','stage-discard-aicpkg',async()=>{const pkg=new File([new Uint8Array([80,75,3,4,86,49,49])],'v11-test.aicpkg',{type:'application/octet-stream'});const staged=await projectPackage.stageProjectPackageFile(pkg);assert(staged?.stageId&&staged?.path,'package stage failed');const discarded=await projectPackage.discardStagedProjectPackage(staged.stageId);assert(discarded?.removed===true,'package discard failed');return {stageId:staged.stageId,sizeBytes:staged.sizeBytes,removed:discarded.removed};});

// Asset system
const assetId=`asset_v11_${stamp}`;
await step('Assets','asset-save-list',async()=>{const r=await projects.saveAssetToServer({id:assetId,name:'V11 Image Asset',type:'image',category:'character',localPath:fixtureImage,createdAt:stamp});const list=await projects.fetchAssetsFromServer();const items=Array.isArray(list)?list:list.items||[];assert(items.some(x=>x.id===assetId),'asset not listed');return {saved:r?.success!==false,count:items.length};});
await step('Assets','asset-categories-roundtrip',async()=>{await projects.saveAssetCategoriesToServer(['character','scene'],{displayNames:{character:'角色',scene:'场景'},parents:{}});const r=await projects.fetchAssetCategorySettingsFromServer();assert(r.categories.includes('character'),'category missing');return r;});
await step('Assets','asset-thumbnail',async()=>{const dataUrl='data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mP8/x8AAusB9Y9ZQmcAAAAASUVORK5CYII=';const r=await projects.saveAssetThumbToServer({assetId,dataUrl});assert(r?.success!==false,'thumb save failed');return r;});
await step('Assets','image-derivatives',async()=>{const r=await projects.ensureImageDerivativesToServer({localPath:fixtureImage});assert(r?.success!==false,'derivatives failed');return r;});
await step('Assets','grid-crop',async()=>{const r=await projects.cropGridTilesToServer({localPath:fixtureImage,cols:2,rows:2,ext:'jpg'});const tiles=r?.tiles||r?.data?.tiles||[];assert(Array.isArray(tiles)&&tiles.length===4,'expected 4 tiles');return {tiles:tiles.length};});

// Story workspace
await step('Story Workspace','workspace-roundtrip',async()=>{const ws={version:1,title:'V11 Story',worldview:'AI city',characters:[{id:'c1',name:'阿呜'}],scenes:[{id:'s1',title:'街道'}],marker:stamp};await story.saveStoryWorkspaceToServer(ws);const r=await story.fetchStoryWorkspaceFromServer();assert(r.marker===stamp,'story workspace mismatch');return {characters:r.characters?.length||0,scenes:r.scenes?.length||0};});
await step('Story Workspace','document-txt-extract',async()=>{const f=new File(['第一场\n阿呜走进街道。\n妈妈：早点回来。'],'v11-script.txt',{type:'text/plain'});const r=await storyDoc.extractStoryDocumentText(f);assert(r.text.includes('阿呜'),'text extract mismatch');return {characters:r.characterCount,extension:r.extension};});

// AI image/video orchestration (provider is deterministic offline reconstruction)
await step('AI Image','dreamina-status',async()=>{const r=await dreaminaCli.fetchDreaminaCliStatusFromServer();assert('loggedIn' in r,'missing login state');return {loggedIn:r.loggedIn,recoveryStub:r.recoveryStub};});
await step('AI Image','text-to-image-submit-query',async()=>{const s=await dreamina.submitDreaminaText2Image({prompt:'V11 cinematic character portrait',generateNum:1});assert(s?.submitId,'image submitId');const q=await dreamina.queryDreaminaResult(s.submitId,{autoDownload:false,retries:0});assert(q?.genStatus==='success','image query status');return {submitId:s.submitId,status:q.genStatus,recoveryStub:q.recoveryStub};},{limitation:'offline provider stub; live Dreamina not exercised'});
await step('AI Video','text-to-video-submit-query',async()=>{const s=await dreamina.submitDreaminaText2Video({prompt:'V11 camera orbit test',duration:5,ratio:'16:9'});assert(s?.submitId,'video submitId');let q=null; for(let i=0;i<20;i++){q=await dreamina.queryDreaminaResult(s.submitId,{autoDownload:false,retries:0}); if(q?.genStatus==='success'||q?.genStatus==='failed') break; await new Promise(r=>setTimeout(r,25));} assert(q?.genStatus==='success','video query status: '+String(q?.genStatus||q?.queueStatus||''));return {submitId:s.submitId,status:q.genStatus,recoveryStub:q.recoveryStub,queueStatus:q.queueStatus};},{limitation:'offline provider stub; live Dreamina not exercised'});

// Media processing
await step('Media Processing','video-meta',async()=>{const r=await videoMeta.fetchVideoMetaFromServer(fixtureVideo);assert(Number(r.duration)>0,'duration missing');return {duration:r.duration,width:r.width,height:r.height};});
await step('Media Processing','first-frame',async()=>{const r=await videoThumb.fetchVideoFirstFrameThumbFromServer(fixtureVideo);assert(r?.posterLocalPath||r?.thumbLocalPath||r?.localPath||r?.url,'frame missing');return r;});
await step('Media Processing','storyboard-frames',async()=>{const r=await storyboardFrames.extractStoryboardVideoFramesFromServer(fixtureVideo,{maxFrames:3,exactCount:true});assert(r.frames.length>=2,'frames missing');return {frames:r.frames.length};});
await step('Media Processing','reverse-video',async()=>{const r=await videoReverse.reverseVideo({src:fixtureVideo});assert(r.localPath,'reverse output missing');return {localPath:r.localPath};});
await step('Media Processing','separate-audio-video',async()=>{const r=await videoSeparate.separateVideoAudio({src:fixtureVideo});assert(r.video?.localPath&&r.audio?.localPath,'separate outputs missing');return {video:r.video.localPath,audio:r.audio.localPath};});
await step('Media Processing','smart-clip-keyframes',async()=>{const r=await smartClip.runSmartClipJob({src:fixtureVideo,options:{maxSegments:2,fps:24,outputMode:'keyframes'},pollIntervalMs:20,wait:ms=>new Promise(res=>setTimeout(res,Math.min(ms,20)))});const segs=r?.segments||r?.clips||r?.results||[];assert(Array.isArray(segs)&&segs.length>=2,'smart clip segments missing');return {segments:segs.length,status:r.status||'ready'};});

// ComfyUI protocol bridge against a local deterministic mock. This validates the recovered proxy contract, not a user's live ComfyUI installation.
await step('ComfyUI Protocol','connection-probe',async()=>{const r=await providerTest.testProviderConnection('comfyui',{apiUrl:'http://127.0.0.1:8188'},{target:'local'});assert(r?.ok===true,'ComfyUI probe failed');return {ok:r.ok,label:r.label,steps:r.steps?.map(x=>({id:x.id,ok:x.ok}))};},{limitation:'validated against local mock; live ComfyUI installation not exercised'});
await step('ComfyUI Protocol','prompt-history-proxy',async()=>{const p=await requesterMod.requester({url:'/api/v2/comfyui/prompt',method:'POST',provider:'local',headers:{'Content-Type':'application/json'},body:JSON.stringify({baseUrl:'http://127.0.0.1:8188',prompt:{'1':{class_type:'EmptyLatentImage',inputs:{}}},clientId:'v11'})});const pid=p.prompt_id||p.data?.prompt_id;assert(pid,'mock prompt id missing');const h=await requesterMod.requester({url:'/api/v2/comfyui/history?baseUrl='+encodeURIComponent('http://127.0.0.1:8188')+'&promptId='+encodeURIComponent(pid),method:'GET',provider:'local'});assert(h?.[pid]||h?.data?.[pid],'history missing');return {promptId:pid,history:true};},{limitation:'validated against local mock; live ComfyUI installation not exercised'});

// Person replacement workflow shell
await step('Person Replacement','workspace-roundtrip',async()=>{const ws={version:1,sourceVideo:fixtureVideo,selectedAssetId:assetId,shots:[{id:'shot1',start:0,end:1}],marker:stamp};await personWorkspace.saveReplacementStudioWorkspaceToServer(ws);const r=await personWorkspace.fetchReplacementStudioWorkspaceFromServer();assert(r.marker===stamp,'person workspace mismatch');return {shots:r.shots?.length||0};});
await step('Person Replacement','model-pack-status',async()=>{const r=await personPack.getPersonReplacementModelPackStatus();assert(r.packId==='person-replacement-model-pack','pack id');return {installed:r.installed,missing:r.missing?.length||0};},{limitation:'actual ONNX inference requires model pack'});

// Output / persistence
await step('Outputs','save-binary-output',async()=>{const blob=new Blob([new Uint8Array([1,2,3,4,5])],{type:'application/octet-stream'});const r=await projects.saveOutputToServer(blob,{ext:'bin',kind:'v11-test'});assert(r?.localPath,'saved output path missing');return r;});
await step('Outputs','output-list',async()=>{const r=await projects.fetchOutputFilesFromServer();assert(Array.isArray(r.items),'output list missing');return {count:r.items.length};});

// Cleanup project/asset, but leave generated output fixtures for evidence in temp state only.
await step('Project & Canvas','project-delete',async()=>{const list=await projects.fetchV2ProjectsFromServer();const target=list.find(x=>String(x.name||x.projectName||'').includes('V11 Renamed')) || list.find(x=>x.filename===savedProject?.filename);if(target?.filename){const ok=await projects.deleteV2ProjectFromServer(target.filename);assert(ok,'delete project failed');return {deleted:target.filename};}return {deleted:null};});
await step('Assets','asset-delete',async()=>{const ok=await projects.deleteAssetFromServer(assetId);assert(ok,'asset delete failed');return {deleted:assetId};});

const modules={};
for(const r of results){if(!modules[r.module])modules[r.module]={passedWeight:0,totalWeight:0,passed:0,total:0,failures:[]};const m=modules[r.module];m.total++;m.totalWeight+=r.weight;if(r.passed){m.passed++;m.passedWeight+=r.weight;}else m.failures.push({name:r.name,error:r.error,limitation:r.limitation||''});}
for(const m of Object.values(modules)){m.scorePercent=Math.round((m.passedWeight/Math.max(1,m.totalWeight))*1000)/10;}
const summary={version:'V11',passed:results.filter(x=>x.passed).length,total:results.length,passPercent:Math.round(results.filter(x=>x.passed).length/results.length*1000)/10,modules,results};
console.log(JSON.stringify(summary,null,2));
if(summary.passed!==summary.total)process.exitCode=1;
