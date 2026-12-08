# Research Notes Tree installer for Windows.
#   irm https://raw.githubusercontent.com/bangyou0912/obsidian-research-notes-tree/main/install.ps1 | iex
# Asks which of your Obsidian vaults to use (or set $env:OBSIDIAN_VAULT first). Run it again to update.
$ErrorActionPreference = 'Stop'

$repo = 'bangyou0912/obsidian-research-notes-tree'
$id = 'thesis-tree'
$base = "https://github.com/$repo/releases/latest/download"
$files = 'main.js', 'manifest.json', 'styles.css'

# Messages are in Chinese when the Windows display language is Chinese, in English otherwise.
$zh = (Get-UICulture).Name -like 'zh*'
function T($a, $b) { if ($zh) { $a } else { $b } }

function Fail($msg) { Write-Host ((T '安裝失敗：' 'Install failed: ') + $msg) -ForegroundColor Red; throw $msg }

$vault = $env:OBSIDIAN_VAULT
if (-not $vault) {
    # Obsidian keeps the list of known vaults in obsidian.json.
    $config = Join-Path $env:APPDATA 'obsidian\obsidian.json'
    if (-not (Test-Path $config)) { Fail (T '找不到 Obsidian 的 vault 清單。請先執行 $env:OBSIDIAN_VAULT = "C:\path\to\vault" 再重跑。' 'Could not find the list of vaults kept by Obsidian. Run $env:OBSIDIAN_VAULT = "C:\path\to\vault" first, then run this again.') }
    $json = Get-Content $config -Raw -Encoding UTF8 | ConvertFrom-Json
    $vaults = @($json.vaults.PSObject.Properties | ForEach-Object { $_.Value.path } | Where-Object { $_ -and (Test-Path (Join-Path $_ '.obsidian')) })
    if ($vaults.Count -eq 0) { Fail (T 'Obsidian 的清單裡沒有可用的 vault。請先執行 $env:OBSIDIAN_VAULT = "C:\path\to\vault" 再重跑。' 'The list kept by Obsidian has no usable vault. Run $env:OBSIDIAN_VAULT = "C:\path\to\vault" first, then run this again.') }
    if ($vaults.Count -eq 1) {
        $vault = $vaults[0]
    } else {
        Write-Host (T '要裝到哪一個 vault？' 'Which vault should it be installed into?')
        for ($i = 0; $i -lt $vaults.Count; $i++) { Write-Host "  $($i + 1)) $($vaults[$i])" }
        $choice = Read-Host (T '輸入編號' 'Enter a number')
        $n = 0
        if (-not [int]::TryParse($choice, [ref]$n) -or $n -lt 1 -or $n -gt $vaults.Count) { Fail (T "「$($choice)」不是有效的編號。" "'$($choice)' is not a valid number.") }
        $vault = $vaults[$n - 1]
    }
}

if (-not (Test-Path (Join-Path $vault '.obsidian'))) { Fail (T "「$($vault)」不是 Obsidian vault（裡面沒有 .obsidian 資料夾）。" "'$($vault)' is not an Obsidian vault (it has no .obsidian folder).") }

$dest = Join-Path $vault ".obsidian\plugins\$id"
$tmp = Join-Path ([IO.Path]::GetTempPath()) ("thesis-tree-" + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Force $tmp | Out-Null
try {
    Write-Host (T '下載 Research Notes Tree…' 'Downloading Research Notes Tree…')
    foreach ($f in $files) {
        try { Invoke-WebRequest "$base/$f" -OutFile (Join-Path $tmp $f) -UseBasicParsing }
        catch { Fail (T "下載 $($f) 失敗，請檢查網路後再試一次。" "Could not download $($f). Check your connection and try again.") }
    }
    # Only touch the vault once every file has arrived. data.json (your settings) is left alone.
    New-Item -ItemType Directory -Force $dest | Out-Null
    foreach ($f in $files) { Move-Item -Force (Join-Path $tmp $f) (Join-Path $dest $f) }
} finally {
    Remove-Item -Recurse -Force $tmp -ErrorAction SilentlyContinue
}

# Mark the plugin as enabled so it is on after Obsidian restarts.
$list = Join-Path $vault '.obsidian\community-plugins.json'
$enabled = @()
if (Test-Path $list) {
    $parsed = Get-Content $list -Raw -Encoding UTF8 | ConvertFrom-Json
    if ($parsed) { $enabled = @($parsed) }
}
if ($enabled -notcontains $id) {
    $enabled += $id
    $body = "[`n" + (($enabled | ForEach-Object { '  ' + (ConvertTo-Json ([string]$_)) }) -join ",`n") + "`n]`n"
    # no BOM: Obsidian reads this file as plain UTF-8 JSON
    [IO.File]::WriteAllText($list, $body, (New-Object Text.UTF8Encoding $false))
}

$version = (Get-Content (Join-Path $dest 'manifest.json') -Raw -Encoding UTF8 | ConvertFrom-Json).version
Write-Host ''
Write-Host (T "已安裝 Research Notes Tree $($version) 到：$($vault)" "Installed Research Notes Tree $($version) into: $($vault)")
Write-Host (T '請重新啟動 Obsidian。如果外掛沒有出現，到設定 → 第三方外掛程式開啟社群外掛，並啟用 Research Notes Tree。' 'Restart Obsidian. If the plugin does not appear, go to Settings → Community plugins, turn on community plugins, and enable Research Notes Tree.')
