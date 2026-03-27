<#
.SYNOPSIS
  Scales CPU/memory requests and limits up (x2 vs deployment baseline) via patch-up.yaml.
#>
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '_Common.ps1')
Assert-Kubectl

$patchFile = Join-Path $PSScriptRoot 'patch-up.yaml'
if (-not (Test-Path -LiteralPath $patchFile)) {
    throw "Patch file not found: $patchFile"
}

kubectl patch deployment k8s-pod --patch-file $patchFile
