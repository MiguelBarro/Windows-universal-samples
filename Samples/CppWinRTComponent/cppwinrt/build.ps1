# build.ps1
# CertificatePath is only required for external modules
# It must fulfill the requirements impose by the Add-AppDevPackage.ps1 script
# Install the certificate requires running this script as administrator
Param(
    [ValidateSet("Debug", "Release", "RelWithDebInfo")]
    [String]$Config="Debug",

    [Switch]$OutProc = $false,

    [Parameter(Mandatory, ParameterSetName = "External")]
    [Switch]$External = $false,

    [Parameter(Mandatory, ParameterSetName = "External")]
    [String]$CertificatePath = $null
)

$ErrorActionPreference = "Stop"

if(-not (Get-Command msbuild -ErrorAction SilentlyContinue))
{
    $vswhere = "${Env:ProgramFiles(x86)}\Microsoft Visual Studio\Installer\vswhere.exe";
    & $vswhere -find **/Microsoft.VisualStudio.DevShell.dll | Import-Module;
    Enter-VsDevShell -SetDefaultWindowTitle -InstallPath (& $vswhere -property installationPath) -StartInPath $pwd -Arch amd64 -HostArch amd64
}
if ($pwd.Path -notmatch "Samples.CppWinRTComponent.cppwinrt")
{
    cd C:/localrepos/Windows-universal-samples/Samples/CppWinRTComponent/cppwinrt
}
Get-AppxPackage *CppWinRTComponent* | Remove-AppxPackage
Get-AppxPackage *Kitchen* | Remove-AppxPackage

clear
$type = if ($OutProc) { "-p:OutOfProcessComponent=true" } else { "" }
$package = if ($External) { "-p:ExternalServer=true" } else { "" }
msbuild -p:Platform=x64 -p:Configuration=$config -p:RestorePackagesConfig=true $type $package -t:"Restore;Build" CppWinRTComponent.slnx 

if (-not (Test-Path $Env:TMP/Execute-AppxRecipe.ps1))
{
    iwr -Uri https://gist.githubusercontent.com/MiguelBarro/6c993b519e1b2a0c2406357194f66489/raw/1d7a20861e43a07fbd501eb01971058730cb7756/Execute-AppxRecipe.ps1 -OutFile $Env:TMP/Execute-AppxRecipe.ps1
}

if ($external)
{ # registering the external server package

    Write-Error "Registering the external server package searching in $PSScriptRoot"

    $appxpath = gi "$PSScriptRoot/Server/AppPackages/CppWinRTComponent_server/CppWinRTComponent_server_1.0.0.0_x64_${config}_Test" `
                -ErrorAction SilentlyContinue
    if (-not $appxpath)
    {
        $appxpath = gi "$PSScriptRoot/AppPackages/CppWinRTComponent_server/CppWinRTComponent_server_1.0.0.0_${config}_Debug_Test" `
                    -ErrorAction SilentlyContinue
    }
    elseif (-not $appxpath)
    {
        $appxpath = gi "$PSScriptRoot/Server/AppPackages/CppWinRTComponent_server/CppWinRTComponent_server_1.0.0.0_x64_Test"
    }
    pushd $appxpath
    # Framework packages cannot be registered in developer mode like Add-AppxPackage does, fallback to proper install
    # Sign the package with the provided certificate
    signtool.exe sign /fd SHA256 /f $CertificatePath (gi *.appx).FullName 
    # Install
    & ./Install.ps1 -Force -SkipLoggingTelemetry -CertificatePath $CertificatePath
    popd
}

# registering C++/CX client
$params = @{
    AppxRecipePath = "$PSScriptRoot/x64/$config/CppWinRTComponent_client_cpp/CppWinRTComponent_client_cpp.build.appxrecipe"
    LayoutPath = "$PSScriptRoot/x64/$config/CppWinRTComponent_server/AppX"
    Force = $true
}
& $env:TMP/Execute-AppxRecipe.ps1 @params
pushd $params.LayoutPath
Add-AppxPackage -Register AppxManifest.xml
popd

# $publisherid = (Get-AppxPackage *CppWinRTComponent*).PublisherId
# cdbx64 -plmPackage Microsoft.SDKSamples.CppWinRTComponent.CPP_1.0.0.0_x64__$publisherid -plmApp Microsoft.SDKSamples.CppWinRTComponent.CPP
# explorer.exe shell:appsFolder\Microsoft.SDKSamples.CppWinRTComponent.CPP_$publisherid!Microsoft.SDKSamples.CppWinRTComponent.CPP
# start shell:appsFolder\Microsoft.SDKSamples.CppWinRTComponent.CPP_$publisherid!Microsoft.SDKSamples.CppWinRTComponent.CPP
# Start-Process shell:appsFolder\Microsoft.SDKSamples.CppWinRTComponent.CPP_$publisherid!Microsoft.SDKSamples.CppWinRTComponent.CPP
