globalThis.location = { protocol: 'file:' };
globalThis.window = undefined;
const base = new URL('../source/api/', import.meta.url);
const cli = await import(new URL('dreaminaCliApi.js', base));
const gen = await import(new URL('dreaminaGenApi.js', base));
const person = await import(new URL('personReplacementModelPackApi.js', base));
const results = [];
async function test(name, fn) {
  try { const value = await fn(); results.push({name, passed:true, value}); }
  catch (e) { results.push({name, passed:false, error:String(e?.stack || e)}); }
}
await test('frontend:dreamina-status', async () => {
  const r = await cli.fetchDreaminaCliStatusFromServer();
  if (!('loggedIn' in r)) throw new Error('missing loggedIn');
  return {loggedIn:r.loggedIn, hasRuntime:!!r.runtime};
});
await test('frontend:dreamina-runtime', async () => {
  const r = await cli.fetchDreaminaCliLoginRuntimeFromServer();
  if (!r || typeof r !== 'object') throw new Error('invalid runtime');
  return {phase:r.phase || ''};
});
await test('frontend:person-model-status', async () => {
  const r = await person.getPersonReplacementModelPackStatus();
  if (r.packId !== 'person-replacement-model-pack') throw new Error('pack mismatch');
  return {packId:r.packId, installed:r.installed, modelCount:r.models.length};
});
await test('frontend:dreamina-submit-text2image', async () => {
  const r = await gen.submitDreaminaText2Image({prompt:'V9 legacy contract test', generateNum:1});
  if (!r?.submitId) throw new Error('missing submitId');
  return {submitId:r.submitId,status:r.status,recoveryStub:r.recoveryStub};
});
await test('frontend:dreamina-query', async () => {
  const sub = await gen.submitDreaminaText2Image({prompt:'V9 legacy query contract test'});
  const r = await gen.queryDreaminaResult(sub.submitId,{autoDownload:false,retries:0});
  if (!r?.submitId) throw new Error('missing submitId');
  return {submitId:r.submitId,genStatus:r.genStatus};
});
const out = {passed:results.filter(x=>x.passed).length,total:results.length,results};
console.log(JSON.stringify(out,null,2));
if (out.passed !== out.total) process.exitCode=1;
