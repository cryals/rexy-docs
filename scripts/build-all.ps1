$ErrorActionPreference = "Stop"
$RepoRoot = Split-Path -Parent $PSScriptRoot
Push-Location $RepoRoot
try {
    $PublicDir = Join-Path $RepoRoot "public"
    if (Test-Path $PublicDir) {
        Remove-Item -Recurse -Force $PublicDir
    }
    New-Item -ItemType Directory -Path $PublicDir | Out-Null

    Write-Host "Building User Portal -> public/users"
    mkdocs build --strict --config-file (Join-Path $RepoRoot "user-portal/mkdocs.yml") --site-dir ../public/users

    Write-Host "Building Developer Portal -> public/developers"
    mkdocs build --strict --config-file (Join-Path $RepoRoot "dev-portal/mkdocs.yml") --site-dir ../public/developers

    Copy-Item (Join-Path $RepoRoot "landing/index.html") (Join-Path $PublicDir "index.html")
    New-Item -ItemType File -Path (Join-Path $PublicDir ".nojekyll") -Force | Out-Null

    Write-Host "Dual-portal build complete at $PublicDir"
} finally {
    Pop-Location
}
