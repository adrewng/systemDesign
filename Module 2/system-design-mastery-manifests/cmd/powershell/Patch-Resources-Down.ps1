<#
.SYNOPSIS
  Scales CPU/memory requests and limits down (half of patch-up / back to deployment baseline) via patch-down.yaml.
#>
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '_Common.ps1')
Assert-Kubectl

$patchFile = Join-Path $PSScriptRoot 'patch-down.yaml'
if (-not (Test-Path -LiteralPath $patchFile)) {
    throw "Patch file not found: $patchFile"
}

kubectl patch deployment k8s-pod --patch-file $patchFile
