# git_install.ps1 - Windows 版本，对应同目录下的 git_install.sh
# 推荐直接双击同目录的 git_install.bat 一键运行

$ErrorActionPreference = 'Stop'

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$ConfigDir = Join-Path $ScriptDir 'git'
$HomeDir   = $env:USERPROFILE

Write-Host "Start configure git"

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    throw "未找到 git，请先安装 Git for Windows 并将其加入 PATH"
}

$Files = @{
    'gitconfig'    = '.gitconfig'
    'git_template' = '.git_template'
    'git_ignore'   = '.git_ignore'
}

# 覆盖前备份已有文件（对应 sh 中的 rm -rf，这里额外留一份 .bak）
foreach ($src in $Files.Keys) {
    $target = Join-Path $HomeDir $Files[$src]
    if (Test-Path -LiteralPath $target) {
        $backup = "$target.bak"
        Copy-Item -LiteralPath $target -Destination $backup -Force
        Write-Host "Backup: $target -> $backup"
    }
}

# 清理旧配置（对应 rm -rf ${HOME}/.gitconfig ${HOME}/.git_template）
foreach ($name in @('.gitconfig', '.git_template')) {
    $target = Join-Path $HomeDir $name
    if (Test-Path -LiteralPath $target) {
        Remove-Item -LiteralPath $target -Force
    }
}

# 复制配置文件（对应 cp $(pwd)/git/... ${HOME}/...）
foreach ($src in $Files.Keys) {
    Copy-Item -LiteralPath (Join-Path $ConfigDir $src) `
              -Destination (Join-Path $HomeDir $Files[$src]) -Force
}

# 清除代理、设置大 postBuffer（对应 git_install.sh 最后三行）
& git config --global --unset http.proxy 2>$null
& git config --global --unset https.proxy 2>$null
& git config --global http.postBuffer 1048576000

Write-Host "End configure git"
