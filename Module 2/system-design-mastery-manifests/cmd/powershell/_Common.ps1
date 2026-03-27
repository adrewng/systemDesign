# Shared: repo root (parent of cmd/)
$script:RepoRoot = (Resolve-Path (Join-Path $PSScriptRoot '..\..')).Path

function Assert-Kubectl {
    if (-not (Get-Command kubectl -ErrorAction SilentlyContinue)) {
        throw 'kubectl is not on PATH. Install kubectl and ensure your kubeconfig is set.'
    }
}
