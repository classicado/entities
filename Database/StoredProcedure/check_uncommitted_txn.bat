@echo off
setlocal ENABLEDELAYEDEXPANSION

REM ===== Params & defaults =====
set "ROOT=%~1"
if "%ROOT%"=="" set "ROOT=%CD%"
set "REPORT=%ROOT%\trans_check_report.csv"
set "TMPPS=%TEMP%\check_trans_%RANDOM%.ps1"

echo Scanning: %ROOT%
echo Report   : %REPORT%

REM ===== Create PowerShell script =====
> "%TMPPS%" (
  echo param(
  echo   [string]$Root,
  echo   [string]$Report
  echo ^)
  echo ^
  echo function Strip-Comments {
  echo param([string]$Text)
  echo   # remove /* ... */ block comments
  echo   $t = [regex]::Replace($Text, '/\*.*?\*/', '', [System.Text.RegularExpressions.RegexOptions]::Singleline)
  echo   # remove -- line comments
  echo   $t = [regex]::Replace($t, '(?m)--.*$', '')
  echo   return $t
  echo }
  echo ^
  echo function Count-Matches {
  echo param([string]$Text, [string]$Pattern)
  echo   return ([regex]::Matches($Text, $Pattern, [System.Text.RegularExpressions.RegexOptions]::IgnoreCase)).Count
  echo }
  echo ^
  echo $items = Get-ChildItem -Path $Root -Recurse -Include *.sql -File -ErrorAction SilentlyContinue
  echo "File,BeginCount,CommitCount,RollbackCount,NetBegins,ImplicitTransactionsOn,Suspect,Sample" ^| Set-Content -LiteralPath $Report
  echo foreach ($f in $items) {
  echo   $raw = Get-Content -LiteralPath $f.FullName -Raw -ErrorAction SilentlyContinue
  echo   if ($null -eq $raw) { continue }
  echo   $c = Strip-Comments $raw
  echo   $begin    = Count-Matches $c '\bbegin\s+(?:distributed\s+)?tran(?:saction)?\b'
  echo   $commit   = Count-Matches $c '\bcommit\s+tran(?:saction)?\b'
  echo   $rollback = Count-Matches $c '\brollback\s+tran(?:saction)?\b'
  echo   $net = $begin - ($commit + $rollback)
  echo   $implicit = [regex]::IsMatch($c, '\bset\s+implicit_transactions\s+on\b', [System.Text.RegularExpressions.RegexOptions]::IgnoreCase)
  echo   $suspect = ($net -gt 0) -or ($implicit -and $commit -eq 0 -and $rollback -eq 0)
  echo   $sample = ''
  echo   if ($begin -gt 0) {
  echo     $m = [regex]::Match($c, '(?is).{0,80}\bbegin\s+(?:distributed\s+)?tran(?:saction)?\b.{0,80}')
  echo     if ($m.Success) { $sample = $m.Value.Replace("`n",' ').Replace("`r",' ') }
  echo   }
  echo   $csvLine = '"' + $f.FullName.Replace('"','''') + '",' ^
  echo     + $begin + ',' + $commit + ',' + $rollback + ',' + $net + ',' ^
  echo     + ($implicit) + ',' + ($suspect) + ',"' + ($sample -replace '"','''') + '"'
  echo   Add-Content -LiteralPath $Report -Value $csvLine
  echo   if ($suspect) {
  echo     Write-Host ("[SUSPECT] {0} (Begin={1}; Commit={2}; Rollback={3}; Net={4})" -f $f.FullName,$begin,$commit,$rollback,$net)
  echo   }
  echo }
  echo Write-Host "Done. Report: $Report"
)

REM ===== Run it =====
powershell -NoProfile -ExecutionPolicy Bypass -File "%TMPPS%" -Root "%ROOT%" -Report "%REPORT%"
set "EXITCODE=%ERRORLEVEL%"

REM ===== Cleanup temp PS script (optional) =====
del /q "%TMPPS%" 2>nul

exit /b %EXITCODE%
