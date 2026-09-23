globalThis.location = { protocol: 'file:' };
globalThis.window = undefined;
const apiBase = new URL('../source/api/', import.meta.url);
const srcBase = new URL('../source/src/', import.meta.url);
const cli = await import(new URL('dreaminaCliApi.js', apiBase));
const gen = await import(new URL('dreaminaGenApi.js', apiBase));
const person = await import(new URL('personReplacementModelPackApi.js', apiBase));
const projects = await import(new URL('projectsV2Api.js', apiBase));
const settings = await import(new URL('userSettingsApi.js', apiBase));
const smart = await import(new URL('services/smartClipJobService.js', srcBase));
const prSmart = await import(new URL('modules/personReplacement/personReplacementSmartClipService.js', srcBase));
const results = [];
async function test(name, fn) {
  try { const value = await fn(); results.push({name, passed:true, value}); }
  catch (e) { results.push({name, passed:false, error:String(e?.stack || e)}); }
}
const stamp = Date.now();
const projectName = `V9 Frontend ${stamp}`;
const assetId = `asset-v9-${stamp}`;

await test('frontend:dreamina-status', async () => {
  const r = await cli.fetchDreaminaCliStatusFromServer();
  if (!('loggedIn' in r)) throw new Error('missing loggedIn');
  return {loggedIn:r.loggedIn, hasRuntime:!!r.runtime};
});
await test('frontend:dreamina-submit-query', async () => {
  const sub = await gen.submitDreaminaText2Image({prompt:'V9 contract test', generateNum:1});
  const r = await gen.queryDreaminaResult(sub.submitId,{autoDownload:false,retries:0});
  if (!r?.submitId) throw new Error('missing submitId');
  return {submitId:r.submitId,genStatus:r.genStatus};
});
await test('frontend:person-model-status', async () => {
  const r = await person.getPersonReplacementModelPackStatus();
  if (r.packId !== 'person-replacement-model-pack') throw new Error('pack mismatch');
  return {packId:r.packId, installed:r.installed};
});
await test('frontend:user-settings-roundtrip', async () => {
  await settings.saveUserSettingsToServer({theme:'dark', marker:stamp});
  const r = await settings.fetchUserSettingsFromServer();
  if (r.marker !== stamp || r.theme !== 'dark') throw new Error('settings mismatch');
  return r;
});
await test('frontend:project-save-load-list', async () => {
  const payload = {projectName,activeCanvasId:'canvas_1',canvases:[{id:'canvas_1',name:'V9',nodes:[{id:'node-1',type:'note'}],edges:[]}]};
  const saved = await projects.saveV2ProjectToServer(payload);
  if (!saved?.filename) throw new Error('missing filename');
  const loaded = await projects.fetchV2ProjectFromServer(saved.filename);
  const list = await projects.fetchV2ProjectsFromServer();
  if (!loaded?.canvases?.length) throw new Error('project not loaded');
  if (!list.some(x => x.filename === saved.filename)) throw new Error('project absent from list');
  return {filename:saved.filename,count:list.length};
});
await test('frontend:project-rename-delete', async () => {
  const oldName = `${projectName}.aicanvas`;
  const renamed = `${projectName} Renamed`;
  const r = await projects.renameV2ProjectOnServer(oldName, renamed);
  if (!r?.success) throw new Error('rename failed');
  const ok = await projects.deleteV2ProjectFromServer(`${renamed}.aicanvas`);
  if (!ok) throw new Error('delete failed');
  return {renamed:r.filename,deleted:ok};
});
await test('frontend:asset-save-list-delete', async () => {
  const saved = await projects.saveAssetToServer({id:assetId,name:'V9 Asset',category:'character',updatedAt:stamp});
  if (!saved?.success) throw new Error('asset save failed');
  const page = await projects.fetchAssetsFromServer({category:'character',limit:20,offset:0});
  if (!page?.items?.some(x=>x.id===assetId)) throw new Error('asset not listed');
  const ok = await projects.deleteAssetFromServer(assetId);
  if (!ok) throw new Error('asset delete failed');
  return {listed:page.items.length,deleted:ok};
});
await test('frontend:output-save-list-delete', async () => {
  const saved = await projects.saveOutputToServer(new Blob(['hello-v9'],{type:'text/plain'}),{ext:'txt',kind:'text'});
  if (!saved?.localPath) throw new Error('output save failed');
  const page = await projects.fetchOutputFilesFromServer({limit:20,offset:0});
  if (!page?.items?.some(x=>x.localPath===saved.localPath)) throw new Error('output not listed');
  const stat = await projects.statLocalMediaOnServer(saved.localPath);
  if (!stat.exists) throw new Error('HEAD stat failed');
  const del = await projects.deleteOutputFilesFromServer({localPaths:[saved.localPath]});
  if (!del?.deleted?.length) throw new Error('output delete failed');
  return {localPath:saved.localPath,sizeBytes:stat.sizeBytes,deleted:del.deleted.length};
});
await test('frontend:smart-clip-job', async () => {
  const r = await smart.runSmartClipJob({src:'output/smartclip-test.mp4',options:{maxSegments:4,fps:24,outputMode:'analysis'},pollIntervalMs:10});
  if (r.segments.length !== 4) throw new Error(`unexpected segments: ${r.segments.length}`);
  return {jobId:r.jobId,count:r.segments.length,outputMode:r.outputMode};
});
await test('frontend:person-replacement-smart-clip', async () => {
  const r = await prSmart.runPersonReplacementSmartClip({source:'output/smartclip-test.mp4',options:{maxSegments:2,fps:24}});
  if (!r.ok || r.shotBundles.length !== 2) throw new Error(`person replacement smart clip failed: ${r.status}`);
  if (!r.shotBundles.every(x=>x.keyframeRef)) throw new Error('missing keyframe refs');
  return {status:r.status,count:r.shotBundles.length,refs:r.shotBundles.map(x=>x.keyframeRef)};
});

const out = {passed:results.filter(x=>x.passed).length,total:results.length,results};
console.log(JSON.stringify(out,null,2));
if (out.passed !== out.total) process.exitCode=1;
