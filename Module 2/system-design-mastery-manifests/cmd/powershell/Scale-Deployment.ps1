<#
.SYNOPSIS
  Scales deployment k8s-pod to the given replica count.
.EXAMPLE
  .\Scale-Deployment.ps1 -Replicas 5
  .\Scale-Deployment.ps1 -Replicas 1
#>
param(
    [Parameter(Mandatory = $true)]
    [int] $Replicas
)

$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '_Common.ps1')
Assert-Kubectl

kubectl scale deployment k8s-pod --replicas=$Replicas
