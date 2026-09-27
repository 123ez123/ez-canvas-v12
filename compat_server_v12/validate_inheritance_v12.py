from __future__ import annotations
import hashlib,json,subprocess
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
BASE=ROOT.parent/'SHUO_Canvas_Source_Recovery_V11'
DOCS=ROOT/'docs'
INTENTIONAL_SOURCE_CHANGES={
    'server.py', 'package.json',
    'api/configApi.js',
    'api/imageRatioPolicy.js',
    'api/localMediaTaskApi.js',
    'api/requester.js',
    'src/components/SourceVideoNode.js',
    'src/components/video-node/taskOrchestrationModule.js',
    'src/components/video-node/videoOutputRecoveryEligibility.js',
    'src/modules/canvasProjectOperations.js',
    'src/modules/featureSelectionMemory.js',
    'src/modules/canvasCommands/graphCommands.js',
    'src/manifests/video/modelApi/vendorVideoModelApiShared.js',
    'src/modules/app/projectLifecycle.js',
    'src/modules/subscriptionAccess.js',
    'src/modules/localEntitlements.js',
    'src/modules/app/appPanels.js',
    'src/modules/audioVoicePanel.js',
    'src/modules/VideoComposeController.js',  # Web Voice Studio composition capability check
    'src/modules/personReplacement/replacementStudioAccess.js',
    'src/modules/runninghubAiApp/RunningHubAiAppManager.js',
    'style.css',
    'styles/shell/local-unrestricted.css',
    'index.html',
    'src/components/nodeToolbar/actionMenu.js',
    'src/components/nodeToolbar/videoActions/hdAction.js',
    'src/components/shared/modelProviderProfileControl.js',
    'src/components/shared/nodeModelMenu.js',
    'src/manifests/image/modelApi/grsaiImageModelApiManifests.js',
    'src/manifests/image/modelApi/sharedImageModelApiFields.js',
    'src/manifests/video/dreamina/dreaminaVideoManifest.js',
    'src/manifests/video/runninghub/runningHubVideoHdVipManifest.js',
    'src/modules/nanoBananaModeRules.js',
    'src/modules/storyWorkspace/storyWorkspace.js',
    'src/modules/workspaceModeCoordinator.js',
}

def file_hash(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def inventory(base,sub):
    root=base/sub
    return {p.relative_to(root).as_posix():file_hash(p) for p in root.rglob('*') if p.is_file() and '__pycache__' not in p.parts and '.pytest_cache' not in p.parts}

def git_lines(*args):
    output=subprocess.check_output(['git','-c','core.quotepath=false',*args],cwd=ROOT,encoding='utf-8')
    return [line for line in output.splitlines() if line]

v12s=inventory(ROOT,'source'); v12r=inventory(ROOT,'runtime')
if (BASE/'source').is_dir() and (BASE/'runtime').is_dir():
    baseline='V11'
    v11s=inventory(BASE,'source'); v11r=inventory(BASE,'runtime')
    common=set(v11s)&set(v12s)
    unexpected_changed=sorted(x for x in common if v11s[x]!=v12s[x] and x not in INTENTIONAL_SOURCE_CHANGES)
    missing=sorted(set(v11s)-set(v12s)); added=sorted(set(v12s)-set(v11s))
    unexpected_added=sorted(x for x in added if x not in INTENTIONAL_SOURCE_CHANGES)
    runtime_identical=v11r==v12r
    baseline_count=len(v11s)
else:
    # A distributed V12 checkout may not have a sibling V11 tree. Use its
    # checked-in V12 revision as the concrete source/runtime preservation baseline.
    baseline='V12 git HEAD'
    tracked=set(git_lines('ls-tree','-r','--name-only','HEAD','--','source'))
    changed=set(git_lines('diff','--name-only','HEAD','--','source','runtime'))
    untracked=set(git_lines('ls-files','--others','--exclude-standard','--','source','runtime'))
    missing=sorted(x.removeprefix('source/') for x in changed if x.startswith('source/') and not (ROOT/x).exists())
    added=sorted(x.removeprefix('source/') for x in untracked if x.startswith('source/'))
    unexpected_added=sorted(x for x in added if x not in INTENTIONAL_SOURCE_CHANGES)
    unexpected_changed=sorted(x.removeprefix('source/') for x in changed if x.startswith('source/') and (ROOT/x).exists() and x.removeprefix('source/') not in INTENTIONAL_SOURCE_CHANGES)
    runtime_identical=not any(x.startswith('runtime/') for x in changed|untracked)
    baseline_count=len(tracked)
out={
 'version':'V12','baseline':baseline,
 'sourceFilesBaseline':baseline_count,'sourceFilesV12':len(v12s),
 'intentionalSourceChanges':sorted(INTENTIONAL_SOURCE_CHANGES),
 'unexpectedChangedSourceFiles':unexpected_changed,'missingSourceFiles':missing,'addedSourceFiles':added,
 'unexpectedAddedSourceFiles':unexpected_added,
 'preservedSourceExceptIntentional':not unexpected_changed and not missing and not unexpected_added,
 'runtimeIdentical':runtime_identical,'runtimeFiles':len(v12r),
}
(DOCS/'V12_INHERITANCE_VALIDATION.json').write_text(json.dumps(out,ensure_ascii=False,indent=2),encoding='utf-8')
print(json.dumps(out,ensure_ascii=False,indent=2))
raise SystemExit(0 if out['preservedSourceExceptIntentional'] and out['runtimeIdentical'] else 1)
