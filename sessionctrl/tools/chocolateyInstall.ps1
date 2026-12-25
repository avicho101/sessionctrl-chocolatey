$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'msi'
  url64bit       = 'https://github.com/avicho101/SessionCTRL/releases/download/v0.114.5/SessionCTRL-0.114.5-x64.msi'
  checksum64     = '1d7684e76015800a6a4ef6bd4ec4ac0b983f1efebc0bf9301bec53aa591e876e'
  checksumType64 = 'sha256'
  silentArgs     = "/qn /norestart /l*v `"$($env:TEMP)\\$($env:ChocolateyPackageName).$($env:ChocolateyPackageVersion).MsiInstall.log`""
  validExitCodes = @(0, 3010, 1641)
  softwareName   = 'SessionCTRL*'
}

Install-ChocolateyPackage @packageArgs
