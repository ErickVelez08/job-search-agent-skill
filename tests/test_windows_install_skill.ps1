# Parses setup_windows.ps1 and exercises its skill-copy functions (no GUI):
# fresh install, keep without update, update from an older version, then an update that changes nothing.
$ErrorActionPreference = 'Stop'
$repo = Split-Path -Parent $PSScriptRoot
$installer = Join-Path $repo 'installer/setup_windows.ps1'

$tokens = $null; $errors = $null
$ast = [System.Management.Automation.Language.Parser]::ParseFile($installer, [ref]$tokens, [ref]$errors)
if ($errors.Count -gt 0) { $errors | ForEach-Object { Write-Error $_.Message }; exit 1 }

# Load only the helper functions, not the WPF window.
foreach ($name in 'Test-SkillFolderCurrent', 'Install-SkillFolder', 'Get-UniquePath') {
    $fn = $ast.Find({ param($n) $n -is [System.Management.Automation.Language.FunctionDefinitionAst] -and $n.Name -eq $name }, $true)
    if (-not $fn) { throw "Function $name not found in setup_windows.ps1" }
    . ([scriptblock]::Create($fn.Extent.Text))
}

function Assert($cond, $msg) { if (-not $cond) { throw "FAIL: $msg" } }

foreach ($skill in 'postular-empleos', 'job-search-assistant') {
    $src = Join-Path $repo "skills/$skill"
    $dest = Join-Path ([IO.Path]::GetTempPath()) ("skilltest-" + [guid]::NewGuid()) | Join-Path -ChildPath $skill

    Assert ((Install-SkillFolder -Source $src -Destination $dest).Status -eq 'installed') 'fresh install'
    Assert ((Install-SkillFolder -Source $src -Destination $dest).Status -eq 'kept') 'keep without update flag'

    Set-Content -LiteralPath (Join-Path $dest 'SKILL.md') -Value 'old version' -NoNewline
    $r = Install-SkillFolder -Source $src -Destination $dest -AllowUpdate $true
    Assert ($r.Status -eq 'updated' -and $r.Backup -eq 'SKILL.md.bak') 'update from older version'
    Assert ((Get-Content -LiteralPath (Join-Path $dest 'SKILL.md.bak') -Raw) -eq 'old version') 'backup holds replaced version'
    Assert (Test-SkillFolderCurrent -Source $src -Destination $dest) 'folder matches repo after update'

    Assert ((Install-SkillFolder -Source $src -Destination $dest -AllowUpdate $true).Status -eq 'current') 'second update changes nothing'
    Assert (@(Get-ChildItem -LiteralPath $dest -Filter '*.bak').Count -eq 1) 'single backup file'
    Assert (Test-Path -LiteralPath (Join-Path $dest 'references/onboarding.md')) 'references copied'
    Write-Host "ok: setup_windows.ps1 skill=$skill"
}
