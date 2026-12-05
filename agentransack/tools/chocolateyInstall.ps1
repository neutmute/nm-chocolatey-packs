$ErrorActionPreference = 'Stop';

#choco install checksum
#checksum -t=sha256 AgentRansack_x86_msi_nnnn.zip
#checksum -t=sha256 AgentRansack_x64_msi_nnnn.zip

#test with (depending if already installed):
#choco install agentransack -s .
#choco upgrade agentransack -s .

$packageName= 'AgentRansack'
$toolsDir   = $(Split-Path -parent $MyInvocation.MyCommand.Definition)
#download links can be found at https://www.mythicsoft.com/agentransack/download/
$url        = 'https://download.mythicsoft.com/flp/3568/uwf5zkn.ctz5MUW4abu/agentransack_x86_msi_3568.zip'
$url64      = 'https://download.mythicsoft.com/flp/3568/uwf5zkn.ctz5MUW4abu/agentransack_x64_msi_3568.zip'
$fileLocation = Join-Path $toolsDir 'agentransack_x86_3568.msi'
$fileLocation64 = Join-Path $toolsDir 'agentransack_x64_3568.msi'

$packageArgs = @{
  packageName   = $packageName
  fileType      = 'MSI'
  url           = $url
  url64         = $url64
  unzipLocation = $toolsDir
  file          = $fileLocation
  file64        = $fileLocation64

  silentArgs    = "/quiet"
  validExitCodes= @(0)

  softwareName  = 'AgentRansack'
  checksum      = 'e10d13a54fb88d9af818005fd1a30556785a8da6799163e96d69b68a961c1f78'
  checksumType  = 'sha256'
  checksum64    = '8edb4a4ddc49572e5c18a369699636aef9fdf65a7857247795d1b5f831e64326'
  checksumType64= 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
Install-ChocolateyInstallPackage @packageArgs
