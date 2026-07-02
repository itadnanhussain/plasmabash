#!/usr/bin/env bash
# ==============================================================================
# ⚛️ PLASMABASH — Highly-Optimized High-Energy Bash Configuration Matrix
# Core Engineered by: Adnan Hussain
# Platform Support: Linux / macOS / WSL (Zero Architecture Bloat)
# ==============================================================================

# --- 1. CORE NEON IDENTITY PROMPT (Hyper-Fast Render Matrix) ---
export PS1="\[\033[01;35m\]⚛️ \[\033[01;36m\]adnan\[\033[00m\]:\[\033[01;34m\]\w\[\033[01;33m\] \[\033[01;32m\]❯❯❯ \[\033[00m\]"

# --- 2. FAST SYSTEM ALIAS SHORTCUTS ---
alias cls="clear && ls -lAh --color=auto"
alias ..="cd .."
alias ...="cd ../.."
alias ....="cd ../../.."

# --- 3. TELEMETRY & SYSTEM CORES (Optimized Engine Vitals) ---
alias vitals='printf "\n\033[01;35m⚛️ --- PLASMABASH ACTIVE SYSTEM VITALS ---\033[00m\n\n \033[01;34m💾 STORAGE STATE:\033[00m\n"; df -h / | tail -n 1 | awk '\''{print "   Total: " $2 " | Used: " $3 " (" $5 ") | Free: " $4}'\''; printf "\n \033[01;36m⚙️ INFRASTRUCTURE STATE:\033[00m\n"; uptime | awk '\''{print "   Up Time: " $3 " " $4 " | Load Average: " $10 " " $11 " " $12}'\'' | sed '\''s/,//g'\'' ; printf "\n"'

# --- 4. ADVANCED COMPETITIVE PROGRAMMING COMPILER ENGINE (Zero-Crash Wrapper) ---
gcompile() {
    if [ -z "$1" ]; then
        printf "\033[01;31m❌ Error: Target script path missing.\033[00m\nUsage: gcompile <filename.cpp>\n"
        return 1
    fi
    
    if [ ! -f "$1" ]; then
        printf "\033[01;31m❌ Error: Targeted file '%s' not found.\033[00m\n" "$1"
        return 1
    fi
    
    local output_bin="${1%.*}"
    printf "\033[01;33m⚡ Compiling standard production tree binary via GCC pipeline...\033[00m\n"
    
    if g++ -O3 -Wall -Wextra "$1" -o "$output_bin"; then
        printf "\033[01;32m✓ Execution Matrix Built Successfully! Run via: ./%s\033[00m\n" "$output_bin"
    else
        printf "\033[01;31m❌ Pipeline Break: Compilation process aborted due to syntactical breaks.\033[00m\n"
        return 1
    fi
}

# --- 5. CRYPTOGRAPHIC INSTANT KEY SECURITY UTILITY ---
gen() {
    local strength=${1:-16}
    if command -v openssl >/dev/null 2>&1; then
        openssl rand -hex "$strength"
    else
        head /dev/urandom | tr -dc 'a-f0-7' | head -c "$((strength * 2))"; echo ""
    fi
}

# --- 6. AGGRESSIVE GIT PIPELINE SHORTCUTS ---
alias gadd="git add ."
gpush() {
    local commit_msg="${1:-"chore: production tree sync via plasmabash macro"}"
    git commit -m "$commit_msg" && git push
}
