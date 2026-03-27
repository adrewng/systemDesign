<#
.SYNOPSIS
  Applies deployment.yaml and service.yaml from the repository root.
#>
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '_Common.ps1')
Assert-Kubectl

$deployment = Join-Path $RepoRoot 'deployment.yaml'
$service = Join-Path $RepoRoot 'service.yaml'

kubectl apply -f $deployment
kubectl apply -f $service
