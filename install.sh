#!/usr/bin/env bash
# ==============================================================================
# ⚛️ PLASMABASH AUTOMATED INSTALLATION PIPELINE
# Safe Core Injection & Environment Mapping
# ==============================================================================

# Dynamic Path Variables Identification
TARGET_DIR="$HOME/.plasmabash"
SOURCE_CONFIG="config.sh"

printf "\033[01;35m⚛️ Initializing Plasmabash Micro-Engine Pipeline Deployment...\033[00m\n"

# 1. Environment Directory Deployment Matrix
if [ ! -d "$TARGET_DIR" ]; then
    mkdir -p "$TARGET_DIR"
fi

# Copy Core Engine Source safely
if [ -f "$SOURCE_CONFIG" ]; then
    cp "$SOURCE_CONFIG" "$TARGET_DIR/config.sh"
    printf "\033[01;32m✓ Core runtime engine loaded into target directory: %s\033[00m\n" "$TARGET_DIR"
else
    printf "\033[01;31m❌ Installation Break: Source config.sh missing in local path!\033[00m\n"
    exit 1
fi

# 2. Advanced Multi-Shell Architecture Patching (Zero Bloat Injections)
patch_profile() {
    local target_profile="$1"
    if [ -f "$target_profile" ]; then
        # Check if already patched to prevent duplicate matrix tracking
        if ! grep -q "PLASMABASH" "$target_profile"; then
            printf "\n# --- PLASMABASH RUNTIME PROFILE INJECTION MATRIX ---\nif [ -f \"\$HOME/.plasmabash/config.sh\" ]; then\n    source \"\$HOME/.plasmabash/config.sh\"\nfi\n" >> "$target_profile"
            printf "\033[01;36m✓ Environment successfully patched into native source: %s\033[00m\n" "$target_profile"
        else
            printf "\033[01;33mℹ️ Notice: Targeting environment profile '%s' already contains Plasmabash engine tracking.\033[00m\n" "$target_profile"
        fi
    fi
}

# Scan and deploy to available shell profiles safely
patch_profile "$HOME/.bashrc"
patch_profile "$HOME/.zshrc"

printf "\n\033[01;32m🚀 PLASMABASH DEPLOYMENT SUCCESSFUL!\033[00m\n"
printf "Please activate your new workspace core by running: \033[01;33msource ~/.zshrc\033[00m (or restart terminal)\n"
