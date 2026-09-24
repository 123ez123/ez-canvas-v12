param(
    [switch]$NoBrowser
)

$ErrorActionPreference = 'Stop'
$workspaceRoot = Split-Path -Parent $PSCommandPath
$serverDirectory = Join-Path $workspaceRoot 'compat_server_v12'
$healthUrl = 'http://127.0.0.1:8779/api/v2/_recovery/health'
$canvasUrl = 'http://127.0.0.1:8779/'

function Test-EzCanvasServer {
    try {
        $health = Invoke-RestMethod -Uri $healthUrl -TimeoutSec 2
        return $health.success -eq $true -and $health.recoveryVersion -eq 'V12'
    } catch {
        return $false
    }
}

function Find-PythonExecutable {
    $python = Get-Command python.exe -ErrorAction SilentlyContinue
    if ($python) { return $python.Source }
    $python = Get-Command python -ErrorAction SilentlyContinue
    if ($python) { return $python.Source }
    throw '未找到 Python。请安装 Python 3 后再次启动 EZ Canvas。'
}

try {
    if (-not (Test-Path (Join-Path $serverDirectory 'launch_v12.py'))) {
        throw "找不到 V12 启动文件：$serverDirectory"
    }

    if (-not (Test-EzCanvasServer)) {
        $python = Find-PythonExecutable
        Start-Process -FilePath $python -ArgumentList @('launch_v12.py', '--host', '127.0.0.1', '--port', '8779') -WorkingDirectory $serverDirectory -WindowStyle Hidden
        $ready = $false
        foreach ($attempt in 1..80) {
            Start-Sleep -Milliseconds 250
            if (Test-EzCanvasServer) {
                $ready = $true
                break
            }
        }
        if (-not $ready) {
            throw 'EZ Canvas 本地服务启动超时。请检查 Python 和项目文件是否完整。'
        }
    }

    if (-not $NoBrowser) {
        Start-Process $canvasUrl
    }
} catch {
    Add-Type -AssemblyName PresentationFramework
    [System.Windows.MessageBox]::Show($_.Exception.Message, 'EZ Canvas 启动失败', 'OK', 'Error') | Out-Null
    exit 1
}
