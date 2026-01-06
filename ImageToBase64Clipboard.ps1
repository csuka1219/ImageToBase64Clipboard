param(
  [Parameter(Mandatory=$true)]
  [string]$Path
)

$fullPath = (Resolve-Path -LiteralPath $Path).Path
$bytes  = [System.IO.File]::ReadAllBytes($fullPath)
$base64 = [System.Convert]::ToBase64String($bytes)

$base64 | clip.exe