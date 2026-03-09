#!/usr/bin/env bash
set -euo pipefail

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

info()  { echo -e "${GREEN}[OK]${NC} $1"; }
warn()  { echo -e "${YELLOW}[!!]${NC} $1"; }
fail()  { echo -e "${RED}[FAIL]${NC} $1"; exit 1; }
step()  { echo -e "\n${GREEN}==>${NC} $1"; }

detect_platform() {
    case "$(uname -s)" in
        Linux*)
            if grep -qi microsoft /proc/version 2>/dev/null; then
                PLATFORM="wsl2"
            else
                PLATFORM="linux"
            fi
            SHELL_RC="$HOME/.bashrc"
            ;;
        Darwin*)
            PLATFORM="macos"
            ARCH="$(uname -m)"
            SHELL_RC="$HOME/.zshrc"
            ;;
        *) fail "Unsupported platform: $(uname -s)" ;;
    esac
    info "Platform detected: $PLATFORM $([ -n "${ARCH:-}" ] && echo "($ARCH)" || true)"
}

install_system_packages() {
    step "Installing system packages..."
    if [[ "$PLATFORM" == "wsl2" || "$PLATFORM" == "linux" ]]; then
        sudo apt update -qq
        sudo apt install -y -qq curl wget git build-essential unzip ca-certificates
    elif [[ "$PLATFORM" == "macos" ]]; then
        if ! command -v brew &>/dev/null; then
            /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
        fi
        brew install git curl wget
    fi
    info "System packages installed"
}

install_miniconda() {
    if command -v conda &>/dev/null; then info "Conda already installed: $(conda --version)"; return; fi
    step "Installing Miniconda..."
    local installer=""
    case "$PLATFORM" in
        wsl2|linux) installer="Miniconda3-latest-Linux-x86_64.sh" ;;
        macos)
            if [[ "$ARCH" == "arm64" ]]; then installer="Miniconda3-latest-MacOSX-arm64.sh"
            else installer="Miniconda3-latest-MacOSX-x86_64.sh"; fi ;;
    esac
    wget -q "https://repo.anaconda.com/miniconda/$installer" -O /tmp/miniconda.sh
    bash /tmp/miniconda.sh -b -p "$HOME/miniconda3"
    rm /tmp/miniconda.sh
    eval "$("$HOME/miniconda3/bin/conda" shell.bash hook)"
    "$HOME/miniconda3/bin/conda" init bash 2>/dev/null || true
    [[ "$PLATFORM" == "macos" ]] && "$HOME/miniconda3/bin/conda" init zsh 2>/dev/null || true
    info "Miniconda installed"
}

create_conda_env() {
    step "Creating conda environment: bio2AI-course..."
    eval "$("$HOME/miniconda3/bin/conda" shell.bash hook)" 2>/dev/null || true
    conda create -n bio2AI-course python=3.11 -y -q
    info "Conda environment 'bio2AI-course' created"
}

install_node() {
    if command -v node &>/dev/null; then
        local v; v=$(node -v | sed 's/v//' | cut -d. -f1)
        if [[ "$v" -ge 18 ]]; then info "Node.js already installed: $(node -v)"; return; fi
    fi
    step "Installing Node.js..."
    if [[ "$PLATFORM" == "wsl2" || "$PLATFORM" == "linux" ]]; then
        curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.7/install.sh | bash
        export NVM_DIR="$HOME/.nvm"; [ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"
        nvm install --lts
    elif [[ "$PLATFORM" == "macos" ]]; then
        brew install node
    fi
    info "Node.js installed: $(node -v)"
}

choose_ai_cli() {
    step "Choose your AI coding assistant..."
    echo ""
    echo "  1) OpenCode  — Multi-model (Claude, OpenAI, Gemini). Free tier (MiniMax)."
    echo "  2) Gemini CLI — Google Gemini models. Free with Google account."
    echo "  3) Claude Code — Anthropic Claude models. Requires paid subscription."
    echo ""
    read -rp "  Enter choice (1/2/3): " cli_choice
    case "$cli_choice" in
        1) SELECTED_CLI="opencode"; install_opencode ;;
        2) SELECTED_CLI="gemini"; install_gemini_cli ;;
        3) SELECTED_CLI="claude"; install_claude_code ;;
        *) warn "Invalid choice. You can install manually later. See: 01-installation/README.md" ;;
    esac
}

install_opencode() {
    step "Installing OpenCode..."
    if command -v opencode &>/dev/null; then info "OpenCode already installed: $(opencode --version)"; return; fi
    (set -o pipefail; curl -fsSL https://opencode.ai/install | bash)
    if [[ -x "$HOME/.opencode/bin/opencode" ]]; then
        export PATH="$HOME/.opencode/bin:$PATH"
        touch "$SHELL_RC"
        if ! grep -Fqx 'export PATH="$HOME/.opencode/bin:$PATH"' "$SHELL_RC" 2>/dev/null; then
            printf '\nexport PATH="$HOME/.opencode/bin:$PATH"\n' >> "$SHELL_RC"
        fi
    fi
    hash -r
    if command -v opencode &>/dev/null; then
        info "OpenCode installed: $(opencode --version)"
    else
        warn "OpenCode install completed, but command not available in current shell yet."
        warn "Run: source $SHELL_RC"
        warn "Then verify: opencode --version"
    fi
}

install_gemini_cli() {
    step "Installing Gemini CLI..."
    if command -v gemini &>/dev/null; then info "Gemini CLI already installed"; return; fi
    if ! command -v node &>/dev/null; then fail "Node.js is required for Gemini CLI. Install Node.js first."; fi
    local v; v=$(node -v | sed 's/v//' | cut -d. -f1)
    if [[ "$v" -lt 18 ]]; then fail "Node.js v18+ required for Gemini CLI. Current: $(node -v)"; fi
    npm install -g @google/gemini-cli
    info "Gemini CLI installed. Run 'gemini' to authenticate with your Google account."
}

install_claude_code() {
    step "Installing Claude Code..."
    if command -v claude &>/dev/null; then info "Claude Code already installed: $(claude --version 2>/dev/null || echo 'installed')"; return; fi
    curl -fsSL https://claude.ai/install.sh | bash
    info "Claude Code installed. Run 'claude' to authenticate with your Anthropic account."
    warn "Requires Claude Pro ($20/mo), Max, Teams, or Enterprise subscription."
}

install_omo() {
    if ! command -v opencode &>/dev/null; then info "Skipping OmO — OpenCode not installed (only for OpenCode users)."; return; fi
    step "Oh My OpenCode (optional, for advanced OpenCode users)..."
    echo ""
    echo "  OmO adds multi-agent orchestration features to OpenCode."
    echo "  Recommended after you are comfortable with OpenCode basics."
    echo ""
    read -rp "  Install OmO now? (y/n): " install_omo
    if [[ ! "$install_omo" =~ ^[Yy] ]]; then
        info "Skipped OmO. You can add it later."
        return
    fi
    echo ""
    echo "  Which AI subscriptions do you have?"
    read -rp "  Claude Pro/Max? (y/n): " has_claude
    read -rp "  ChatGPT Plus?   (y/n): " has_openai
    read -rp "  Google AI Pro?  (y/n): " has_gemini
    local cf="no" of="no" gf="no"
    [[ "$has_claude" =~ ^[Yy] ]] && cf="yes"
    [[ "$has_openai" =~ ^[Yy] ]] && of="yes"
    [[ "$has_gemini" =~ ^[Yy] ]] && gf="yes"
    npx -y oh-my-opencode install --no-tui --claude="$cf" --gemini="$gf" --openai="$of" --copilot=no
    info "Oh My OpenCode installed"
}

print_summary() {
    echo ""
    echo "============================================="
    echo "  bio2AI Environment Setup Complete"
    echo "============================================="
    echo "  Next steps:"
    echo "    1. Reload shell:   source $SHELL_RC"
    echo "    2. Activate env:   conda activate bio2AI-course"
    echo "    3. Start your AI CLI:"
    if [[ "${SELECTED_CLI:-}" == "opencode" ]]; then
        echo "       - OpenCode:    opencode auth login && opencode"
    elif [[ "${SELECTED_CLI:-}" == "gemini" ]]; then
        echo "       - Gemini CLI:  gemini"
    elif [[ "${SELECTED_CLI:-}" == "claude" ]]; then
        echo "       - Claude Code: claude"
    else
        echo "       - OpenCode:    opencode auth login && opencode"
        echo "       - Gemini CLI:  gemini"
        echo "       - Claude Code: claude"
    fi
    echo "    4. Try a prompt:  Create a hello world Python script"
    echo "  Course: https://github.com/moire90/bio2AI"
    echo "============================================="
}

main() {
    echo "=========================================="
    echo "  bio2AI — Environment Installer"
    echo "  Instructor: Sin-Hua Moi"
    echo "  Kaohsiung Medical University"
    echo "=========================================="
    detect_platform
    install_system_packages
    install_miniconda
    create_conda_env
    install_node
    choose_ai_cli
    install_omo
    print_summary
}
main "$@"
