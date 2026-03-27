<#
.SYNOPSIS
  Forwards local port 3000 to svc/k8s-pod:3000 (ClusterIP service).
  Blocks until Ctrl+C.
#>
param(
    [int] $LocalPort = 3000,
    [int] $ServicePort = 3000
)

$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '_Common.ps1')
Assert-Kubectl

kubectl port-forward "svc/k8s-pod" "${LocalPort}:${ServicePort}"
