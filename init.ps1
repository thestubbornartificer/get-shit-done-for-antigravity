# GSD Workspace Initialization Script
# Copies all framework files to the parent directory and cleans up

Set-Location $PSScriptRoot
$DirName = Split-Path -Leaf (Get-Location)

Write-Host ""
Write-Host "╔═══════════════════════════════════════════════════════╗" -ForegroundColor Magenta
Write-Host "║         GSD ► INITIALIZING WORKSPACE                  ║" -ForegroundColor Magenta
Write-Host "╚═══════════════════════════════════════════════════════╝" -ForegroundColor Magenta
Write-Host ""

# Define all files and directories to copy
$ItemsToCopy = @(
    ".agents",
    ".gitignore",
    ".gemini",
    ".gsd",
    "adapters",
    "docs",
    "scripts",
    "PROJECT_RULES.md",
    "GSD-STYLE.md",
    "model_capabilities.yaml"
)

Write-Host "▶ Copying framework payload..." -ForegroundColor Cyan
foreach ($Item in $ItemsToCopy) {
    if (Test-Path ".\$Item") {
        Copy-Item -Path ".\$Item" -Destination ".." -Recurse -Force
        Write-Host "  - Copied $Item" -ForegroundColor DarkGray
    }
}
Write-Host ""

# Step out and clean up
Write-Host "▶ Cleaning up temporary folder..." -ForegroundColor Cyan
Set-Location ..

# Windows file lock workaround
$CmdArgs = '/c timeout /t 2 >nul & rmdir /s /q "' + $DirName + '"'
Start-Process -FilePath "cmd.exe" -ArgumentList $CmdArgs -WindowStyle Hidden
Write-Host ""

# Summary
Write-Host "╔═══════════════════════════════════════════════════════╗" -ForegroundColor Magenta
Write-Host "║                    SUMMARY                            ║" -ForegroundColor Magenta
Write-Host "╚═══════════════════════════════════════════════════════╝" -ForegroundColor Magenta
Write-Host ""

Write-Host "✅ Workspace initialized successfully with all framework files!" -ForegroundColor Green
exit 0