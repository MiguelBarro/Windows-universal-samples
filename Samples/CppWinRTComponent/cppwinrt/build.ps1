# build.ps1
Param(
    [ValidateSet("Debug", "Release", "RelWithDebInfo")]
    [String]$config="Debug",
    [Boolean]$outproc = $false
)

$ErrorActionPreference = "Stop"

if(-not (Get-Command msbuild -ErrorAction SilentlyContinue))
{
    $vswhere = "${Env:ProgramFiles(x86)}\Microsoft Visual Studio\Installer\vswhere.exe";
    & $vswhere -find **/Microsoft.VisualStudio.DevShell.dll | Import-Module;
    Enter-VsDevShell -SetDefaultWindowTitle -InstallPath (& $vswhere -property installationPath) -StartInPath $pwd -Arch amd64 -HostArch amd64
}
if ($pwd.Path -notmatch "Samples.CppWinRTComponent.cppwinrt") { cd C:/localrepos/Windows-universal-samples/Samples/CppWinRTComponent/cppwinrt }
Get-AppxPackage *CppWinRTComponent* | Remove-AppxPackage
clear
$type = $outproc ? "-p:OutOfProcessComponent=true" : ""
msbuild -p:Platform=x64 -p:Configuration=$config -p:RestorePackagesConfig=true $type -t:"Restore;Build" CppWinRTComponent.slnx 
if (-not (Test-Path $Env:TMP/Execute-AppxRecipe.ps1))
{
    iwr -Uri https://gist.githubusercontent.com/MiguelBarro/6c993b519e1b2a0c2406357194f66489/raw/1d7a20861e43a07fbd501eb01971058730cb7756/Execute-AppxRecipe.ps1 -OutFile $Env:TMP/Execute-AppxRecipe.ps1
}
# registering C++/CX client
$params = @{
    AppxRecipePath = "$PSScriptRoot/x64/$config/CppWinRTComponent_client_cpp/CppWinRTComponent_client_cpp.build.appxrecipe"
    LayoutPath = "$PSScriptRoot/x64/$config/AppX"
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
