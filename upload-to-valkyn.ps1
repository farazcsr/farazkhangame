# Secure Valkyn upload launcher.
# Prompts for the token with hidden input, keeps it only in this process's
# environment, runs the upload helper, then clears it.
$ErrorActionPreference = 'Stop'
$projectRoot = 'C:\farazkhangame'
$helper = Join-Path $projectRoot 'agent\valkyn-upload.mjs'

if (-not (Test-Path -LiteralPath $helper)) {
  throw "Upload helper not found: $helper"
}

Set-Location -LiteralPath $projectRoot
Write-Host 'Valkyn upload: enter the token below. Input is hidden and is not saved.' -ForegroundColor Cyan
$secureToken = Read-Host 'Valkyn token' -AsSecureString
$bstr = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($secureToken)

try {
  $plainToken = [Runtime.InteropServices.Marshal]::PtrToStringUni($bstr)
  if ([string]::IsNullOrWhiteSpace($plainToken)) {
    throw 'No token was entered. Upload cancelled.'
  }

  $env:VALKYN_TOKEN = $plainToken.Trim()
  $plainToken = $null

  & node $helper --keep-source
  if ($LASTEXITCODE -ne 0) {
    throw "Upload failed with exit code $LASTEXITCODE."
  }
}
finally {
  Remove-Item Env:VALKYN_TOKEN -ErrorAction SilentlyContinue
  if ($bstr -ne [IntPtr]::Zero) {
    [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($bstr)
  }
}
