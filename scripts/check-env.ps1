param()

$ErrorActionPreference = 'Stop'

function Get-CommandInfo {
    param(
        [Parameter(Mandatory = $true)][string]$Name,
        [scriptblock]$VersionScript = $null,
        [scriptblock]$ExtraCheck = $null
    )

    $cmd = Get-Command $Name -ErrorAction SilentlyContinue
    $installed = $null -ne $cmd
    $version = ''
    $notes = ''

    if ($installed -and $VersionScript) {
        try {
            $version = (& $VersionScript).ToString().Trim()
        } catch {
            $notes = $_.Exception.Message
        }
    }

    if ($installed -and $ExtraCheck) {
        try {
            $extra = & $ExtraCheck
            if ($extra) {
                if ($notes) { $notes += ' ' }
                $notes += ($extra | Out-String).Trim()
            }
        } catch {
            if ($notes) { $notes += ' ' }
            $notes += $_.Exception.Message
        }
    }

    [pscustomobject]@{
        Tool     = $Name
        Installed = if ($installed) { 'PASS' } else { 'FAIL' }
        Version  = $version
        Status   = if ($installed) { 'Available' } else { 'Missing' }
        Notes    = $notes
    }
}

$results = @()

$results += Get-CommandInfo -Name 'serena' -VersionScript { serena --version }
$results += Get-CommandInfo -Name 'codex' -VersionScript { codex --version }
$results += Get-CommandInfo -Name 'ctx7' -VersionScript { ctx7 --version }
$results += Get-CommandInfo -Name 'rg' -VersionScript { rg --version | Select-Object -First 1 }
$results += Get-CommandInfo -Name 'ast-grep' -VersionScript { ast-grep --version }
$results += Get-CommandInfo -Name 'ruff' -VersionScript { ruff --version }
$results += Get-CommandInfo -Name 'pylint' -VersionScript { pylint --version | Select-Object -First 1 }
$results += Get-CommandInfo -Name 'mypy' -VersionScript { mypy --version }
$results += Get-CommandInfo -Name 'semgrep' -VersionScript { semgrep --version }

$table = $results | Select-Object Tool, Installed, Version, Status, Notes
$table | Format-Table -AutoSize

$failures = $table | Where-Object { $_.Installed -eq 'FAIL' }
if ($failures) {
    exit 1
}
