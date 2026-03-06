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
    step "Creating conda environment: opencode-course..."
    eval "$("$HOME/miniconda3/bin/conda" shell.bash hook)" 2>/dev/null || true
    conda create -n opencode-course python=3.11 -y -q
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

install_bun() {
    if command -v bun &>/dev/null; then info "Bun already installed: $(bun --version)"; return; fi
    step "Installing Bun..."
    curl -fsSL https://bun.sh/install | bash
    source "$SHELL_RC" 2>/dev/null || true
    info "Bun installed"
}

install_opencode() {
    if command -v opencode &>/dev/null; then info "OpenCode already installed: $(opencode --version)"; return; fi
    step "Installing OpenCode..."
    warn "OpenCode must be installed manually. See: https://opencode.ai/docs"
}

install_omo() {
    if ! command -v opencode &>/dev/null; then warn "Skipping OmO — OpenCode not found."; return; fi
    step "Oh My OpenCode (optional, for advanced users)..."
    echo ""
    echo "  OmO adds multi-agent orchestration features."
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
    echo "    2. Activate env:   conda activate opencode-course"
    echo "    3. Authenticate:   opencode auth login"
    echo "    4. Start coding:   opencode"
    echo "    5. Try:            opencode, then type a prompt like: Create a hello world Python script"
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
    install_bun
    install_opencode
    install_omo
    print_summary
}
main "$@"
