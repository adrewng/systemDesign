<# Equivalent to: kubectl scale deployment k8s-pod --replicas=5 #>
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '_Common.ps1')
Assert-Kubectl
kubectl scale deployment k8s-pod --replicas=5
