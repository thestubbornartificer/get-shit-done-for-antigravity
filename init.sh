#!/bin/bash
# GSD Workspace Initialization Script
# Copies all framework files to the parent directory and cleans up

cd "$(dirname "$0")" || exit
dir_name="$(basename "$PWD")"

echo ""
echo "╔═══════════════════════════════════════════════════════╗"
echo "║         GSD ► INITIALIZING WORKSPACE                  ║"
echo "╚═══════════════════════════════════════════════════════╝"
echo ""

# Define all files and directories to copy
items=(
    ".agents"
    ".gitignore"
    ".gemini"
    ".gsd"
    "adapters"
    "docs"
    "scripts"
    "PROJECT_RULES.md"
    "GSD-STYLE.md"
    "model_capabilities.yaml"
)

echo "▶ Copying framework payload..."
for item in "${items[@]}"; do
    if [ -e "$item" ]; then
        cp -r "$item" ../
        echo "  - Copied $item"
    fi
done
echo ""

# Step out and clean up
echo "▶ Cleaning up temporary folder..."
cd ..
rm -rf "$dir_name"
echo ""

# Summary
echo "╔═══════════════════════════════════════════════════════╗"
echo "║                    SUMMARY                            ║"
echo "╚═══════════════════════════════════════════════════════╝"
echo ""
echo "✅ Workspace initialized successfully with all framework files!"
exit 0