# =============================================================================
# PAPYRUS - scripts/init-git.ps1
# Initialise le repo Git local + Git LFS + remote GitHub.
# Lancer depuis la racine du projet : .\scripts\init-git.ps1
# Prerequis : Git >= 2.40, Git LFS installe (https://git-lfs.com).
# NOTE: fichier en ASCII pur pour compatibilite PowerShell 5.1 (Windows default).
# =============================================================================

[CmdletBinding()]
param(
    [string]$RemoteUrl = "",
    [string]$DefaultBranch = "main",
    [string]$DevBranch = "develop",
    [switch]$SkipFirstCommit
)

$ErrorActionPreference = "Stop"

function Write-Step($msg)  { Write-Host "[>] $msg" -ForegroundColor Cyan }
function Write-Ok($msg)    { Write-Host "[OK] $msg" -ForegroundColor Green }
function Write-Warn2($msg) { Write-Host "[!] $msg" -ForegroundColor Yellow }

# ---- Sanity checks ----------------------------------------------------------
Write-Step "Verification de Git"
$gitVersion = (git --version) 2>$null
if (-not $gitVersion) { throw "Git introuvable. Installe-le : https://git-scm.com" }
Write-Ok $gitVersion

Write-Step "Verification de Git LFS"
$lfsVersion = (git lfs version) 2>$null
if (-not $lfsVersion) { throw "Git LFS introuvable. Installe-le : https://git-lfs.com puis relance." }
Write-Ok $lfsVersion

# ---- Git LFS hook global (idempotent) ---------------------------------------
Write-Step "Activation Git LFS (git lfs install)"
git lfs install | Out-Null
Write-Ok "Git LFS active."

# ---- Init repo local --------------------------------------------------------
if (-not (Test-Path ".git")) {
    Write-Step "git init (branche initiale : $DefaultBranch)"
    git init --initial-branch=$DefaultBranch | Out-Null
    Write-Ok "Repo Git initialise."
} else {
    Write-Warn2 "Repo Git deja present - skip git init."
}

# ---- Config locale recommandee ----------------------------------------------
Write-Step "Configuration locale du repo"
git config core.autocrlf false
git config core.eol lf
git config core.longpaths true
git config push.autoSetupRemote true
git config pull.rebase true
Write-Ok "core.autocrlf=false, core.eol=lf, core.longpaths=true, pull.rebase=true"

# ---- (Optionnel) Outil de merge YAML Unity ----------------------------------
$unityYamlMergeCandidates = @(
    "C:\Program Files\Unity\Hub\Editor\*\Editor\Data\Tools\UnityYAMLMerge.exe",
    "C:\Program Files\Unity\Editor\Data\Tools\UnityYAMLMerge.exe"
)
$unityYamlMerge = $null
foreach ($glob in $unityYamlMergeCandidates) {
    $match = Get-ChildItem -Path $glob -ErrorAction SilentlyContinue | Sort-Object FullName -Descending | Select-Object -First 1
    if ($match) { $unityYamlMerge = $match.FullName; break }
}
if ($unityYamlMerge) {
    Write-Step "UnityYAMLMerge detecte : $unityYamlMerge"
    git config merge.unityyamlmerge.name "Unity SmartMerge (UnityYAMLMerge)"
    $driverCmd = '"' + $unityYamlMerge + '" merge -p --force --fallback none %O %B %A %A'
    git config merge.unityyamlmerge.driver $driverCmd
    git config merge.unityyamlmerge.recursive "binary"
    Write-Ok "Merge driver unityyamlmerge configure."
} else {
    Write-Warn2 "UnityYAMLMerge non trouve - a configurer une fois Unity installe."
}

# ---- Premier commit ---------------------------------------------------------
if (-not $SkipFirstCommit) {
    Write-Step "Staging des fichiers initiaux"
    git add .gitignore .gitattributes README.md CLAUDE.md scripts/init-git.ps1
    $hasChanges = (git status --porcelain) -ne $null
    if ($hasChanges) {
        Write-Step "Commit initial"
        $commitMsg = "chore: bootstrap projet (CLAUDE.md, gitignore, gitattributes, README, init script)"
        git commit -m $commitMsg | Out-Null
        Write-Ok "Commit initial cree."
    } else {
        Write-Warn2 "Rien a committer - skip."
    }
}

# ---- Branche develop --------------------------------------------------------
$branches = git branch --format='%(refname:short)'
if ($branches -notcontains $DevBranch) {
    Write-Step "Creation de la branche $DevBranch"
    git branch $DevBranch | Out-Null
    Write-Ok "Branche $DevBranch creee."
} else {
    Write-Warn2 "Branche $DevBranch deja presente - skip."
}

# ---- Remote GitHub ----------------------------------------------------------
if ($RemoteUrl -ne "") {
    $existingRemote = (git remote) -split "`n"
    if ($existingRemote -contains "origin") {
        Write-Warn2 "Remote 'origin' deja present - update URL."
        git remote set-url origin $RemoteUrl
    } else {
        git remote add origin $RemoteUrl
    }
    Write-Ok "Remote origin = $RemoteUrl"

    Write-Step "Push initial vers $RemoteUrl ($DefaultBranch + $DevBranch)"
    git push -u origin $DefaultBranch
    git push -u origin $DevBranch
    Write-Ok "Push termine."
} else {
    Write-Warn2 "Aucun -RemoteUrl fourni. Pour lier a GitHub plus tard :"
    Write-Host "    git remote add origin https://github.com/<user>/papyrus.git" -ForegroundColor DarkGray
    Write-Host "    git push -u origin $DefaultBranch" -ForegroundColor DarkGray
    Write-Host "    git push -u origin $DevBranch" -ForegroundColor DarkGray
}

Write-Host ""
Write-Ok "Init Git termine. 'git status' pour verifier, puis ouvrir Unity."
