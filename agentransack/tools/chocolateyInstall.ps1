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
$url        = 'https://download.mythicsoft.com/flp/3569/jbn.rqn2nJ6pyw/agentransack_x86_msi_3569.zip'
$url64      = 'https://download.mythicsoft.com/flp/3569/jbn.rqn2nJ6pyw/agentransack_x64_msi_3569.zip'
$fileLocation = Join-Path $toolsDir 'agentransack_x86_3569.msi'
$fileLocation64 = Join-Path $toolsDir 'agentransack_x64_3569.msi'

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
  checksum      = '9d75ed4e9afe8d5ade8d5a87d235cea023eedc4186895c1a4b8960b117c49042'
  checksumType  = 'sha256'
  checksum64    = '4294f1b04e8f424196e93a7b0a7c24a8a6646621272a0b7a4d3d4024b93c061d'
  checksumType64= 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
Install-ChocolateyInstallPackage @packageArgs
