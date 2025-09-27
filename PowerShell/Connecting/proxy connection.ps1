get-installedmodule


#works - need to set proxy to allow authentication 
[System.Net.ServicePointManager]::SecurityProtocol = [system.Net.SecurityProtocolType]::Tls12
[system.net.webrequest]::defaultwebproxy = new-object system.net.webproxy('http://10.100.48.241:80')
[system.net.webrequest]::defaultwebproxy.credentials = [System.Net.CredentialCache]::DefaultNetworkCredentials
[system.net.webrequest]::defaultwebproxy.BypassProxyOnLocal = $true


Register-PSRepository -Name “PSGallery” -SourceLocation "https://www.powershellgallery.com/api/v2/" -InstallationPolicy Trusted 
Register-PSRepository -Default
Set-PSRepository -Name PSGallery -InstallationPolicy Trusted

get-PSRepository


Get-Module -Name PowerShellGet -ListAvailable


Unregister-PSRepository -Name PSGallery


Install-Module -Name MicrosoftPowerBIMgmt

Install-Module -Name MicrosoftPowerBIMgmt -Force