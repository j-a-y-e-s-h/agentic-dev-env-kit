param()

$ErrorActionPreference = 'Stop'

$report = [ordered]@{
    Ruff    = 'FAIL'
    Mypy    = 'SKIP'
    Semgrep = 'FAIL'
}

try {
    ruff check .
    $report.Ruff = 'PASS'
} catch {
    Write-Host $_.Exception.Message -ForegroundColor Red
}

$pythonFiles = Get-ChildItem -Path . -Recurse -File -Include *.py -ErrorAction SilentlyContinue |
    Where-Object { $_.FullName -notmatch '\\(\.venv|venv|env|node_modules|\.git)\\' }

if ($pythonFiles) {
    try {
        mypy .
        $report.Mypy = 'PASS'
    } catch {
        Write-Host $_.Exception.Message -ForegroundColor Red
        $report.Mypy = 'FAIL'
    }
}

try {
    semgrep scan --config auto --quiet --error .
    $report.Semgrep = 'PASS'
} catch {
    Write-Host $_.Exception.Message -ForegroundColor Red
}

$report.GetEnumerator() | ForEach-Object {
    [pscustomobject]@{
        Check  = $_.Key
        Status = $_.Value
    }
} | Format-Table -AutoSize

if ($report.Values -contains 'FAIL') {
    exit 1
}
