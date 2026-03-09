# Installation for AI tools

A practical beginner guide for medical students to set up an AI coding environment on **Windows (WSL2 Ubuntu)** or **macOS**, with your choice of AI coding assistant: **OpenCode**, **Gemini CLI**, or **Claude Code**.

---

## Who this is for

- Medical students with little or no coding background
- Windows and macOS users who want a reliable coding workflow powered by AI
- Learners who want AI to help automate coding tasks

## Learning outcomes

By the end, you will be able to:

1. Set up a Linux-based terminal environment (WSL2 on Windows or native Terminal on macOS)
2. Set up Anaconda in your environment
3. Install and use one of three AI coding assistants (OpenCode, Gemini CLI, or Claude Code)
4. Use AI to write, debug, and explain bioinformatics code
5. (Optional) Install Oh My OpenCode for advanced multi-agent features (OpenCode users only)

---

## 0) Prerequisites

- Stable internet connection
- Admin access on your laptop or PC
- At least one AI subscription (see [comparison table](#c-1-comparison) below)

---

# Part A — Windows Setup (WSL2 Ubuntu)

## A-1) Install WSL2 + Ubuntu

Open **PowerShell as Administrator** and run:

```powershell
wsl --install -d Ubuntu
wsl --set-default-version 2
```

Restart your machine if prompted.

Verify:

```powershell
wsl -l -v
```

You should see Ubuntu with version `2`.

---

## A-2) First Ubuntu setup (inside WSL terminal)

Open Ubuntu from the Start Menu and run:

```bash
sudo apt update && sudo apt upgrade -y
sudo apt install -y curl wget git build-essential unzip ca-certificates
```

Verify:

```bash
git --version
curl --version
```

---

## A-3) Install Miniconda in WSL2

```bash
wget https://repo.anaconda.com/miniconda/Miniconda3-latest-Linux-x86_64.sh
bash Miniconda3-latest-Linux-x86_64.sh
```

Accept all defaults. Then reload your shell:

```bash
source ~/.bashrc
conda --version
```

Create the course environment:

```bash
conda create -n bio2AI-course python=3.11 -y
conda activate bio2AI-course
python --version
```

---

## A-4) Install Node.js + npm (WSL2)

Node.js is required for **OpenCode** and **Gemini CLI**. Claude Code does not require it, but installing Node.js is still recommended.

```bash
sudo apt install -y nodejs npm
node -v
npm -v
```

If versions are too old (Node < 18), install via nvm:

```bash
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.7/install.sh | bash
source ~/.bashrc
nvm install --lts
node -v
```

---

# Part B — macOS Setup

## B-1) Install Homebrew (if not installed)

Open **Terminal** and run:

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

Follow the on-screen instructions. Then verify:

```bash
brew --version
```

---

## B-2) Install base tools (macOS)

```bash
brew install git curl wget
git --version
curl --version
```

---

## B-3) Install Miniconda (macOS)

**Apple Silicon (M1/M2/M3):**

```bash
wget https://repo.anaconda.com/miniconda/Miniconda3-latest-MacOSX-arm64.sh
bash Miniconda3-latest-MacOSX-arm64.sh
```

**Intel Mac:**

```bash
wget https://repo.anaconda.com/miniconda/Miniconda3-latest-MacOSX-x86_64.sh
bash Miniconda3-latest-MacOSX-x86_64.sh
```

Accept all defaults. Then reload your shell:

```bash
source ~/.zshrc
conda --version
```

Create the course environment:

```bash
conda create -n bio2AI-course python=3.11 -y
conda activate bio2AI-course
python --version
```

---

## B-4) Install Node.js + npm (macOS)

Node.js is required for **OpenCode** and **Gemini CLI**. Claude Code does not require it, but installing Node.js is still recommended.

```bash
brew install node
node -v
npm -v
```

---

# Part C — Choose Your AI Coding Assistant

Pick **one** of the three options below. All three work on both WSL2 Ubuntu and macOS.

## C-1) Comparison

| | **OpenCode** | **Gemini CLI** | **Claude Code** |
|---|---|---|---|
| **Install command** | See [opencode.ai/docs](https://opencode.ai/docs) | `npm install -g @google/gemini-cli` | `curl -fsSL https://claude.ai/install.sh \| bash` |
| **Run command** | `opencode` | `gemini` | `claude` |
| **Supported models** | Claude, OpenAI, Gemini, and more | Gemini only | Claude only |
| **Free tier?** | Yes (MiniMax model) | Yes (Google account, 1k req/day) | No (requires Claude Pro $20/mo) |
| **Node.js required?** | Yes (+ Bun) | Yes (v18+) | No |
| **Auth method** | `opencode auth login` (OAuth per provider) | Google account OAuth or API key | Anthropic account OAuth |
| **Best for** | Multi-model flexibility | Free access, Google ecosystem | Claude-focused workflow |
| **Official docs** | [opencode.ai/docs](https://opencode.ai/docs) | [geminicli.com/docs](https://geminicli.com/docs/) | [docs.anthropic.com](https://docs.anthropic.com/en/docs/claude-code/getting-started) |

**Recommendation for beginners:**

- **No paid subscription?** Use **Gemini CLI** — free with a Google account
- **Claude Pro subscriber?** Use **Claude Code** — simplest setup, no Node.js needed
- **Multiple AI subscriptions?** Use **OpenCode** — use all models from one tool

---

## C-2) Option 1 — OpenCode

OpenCode supports multiple AI providers (Claude, OpenAI, Gemini, and more) from a single interface. It includes a free model (MiniMax) so you can start immediately.

**Official docs:** https://opencode.ai/docs

### Install Bun (prerequisite for OpenCode)

**WSL2 Ubuntu:**

```bash
curl -fsSL https://bun.sh/install | bash
source ~/.bashrc
bun --version
```

**macOS:**

```bash
curl -fsSL https://bun.sh/install | bash
source ~/.zshrc
bun --version
```

### Install OpenCode

Follow the official installation guide: https://opencode.ai/docs

After install, verify:

```bash
opencode --version
```

### Authenticate

```bash
opencode auth login
```

Authenticate each provider one at a time:

- **Anthropic** → Claude Pro/Max → complete OAuth in browser
- **OpenAI** → ChatGPT Plus → complete OAuth in browser
- **Google** → Gemini → complete OAuth in browser

### Verify

```bash
opencode
```

Type a test prompt:

```
Create a Python script that prints "Hello from bio2AI!"
```

### OpenCode Modes

| Mode | Description | How to Activate |
|---|---|---|
| **General** | Normal AI assistant — single prompt, single response | Just type a normal prompt |
| **Ultrawork** | Full orchestration — parallel agents, deep exploration | Add `ulw` or `ultrawork` to your prompt |
| **Plan** | Analysis only — no file changes, just planning | Press `Tab` during session |

---

## C-3) Option 2 — Gemini CLI

Gemini CLI gives you access to Google's Gemini models directly from the terminal. It has a **free tier** — no credit card required.

**Official docs:** https://geminicli.com/docs/

### Prerequisites

- Node.js v18+ (installed in Part A-4 or B-4)
- A Google account (free)

### Install

```bash
npm install -g @google/gemini-cli
```

Or run without installing:

```bash
npx @google/gemini-cli
```

### Authenticate

```bash
gemini
```

On first run, choose **"Login with Google"** — a browser window will open for OAuth.

Alternatively, use an API key:

```bash
export GEMINI_API_KEY="YOUR_API_KEY"
gemini
```

Get a free API key at: https://aistudio.google.com/apikey

### Verify

```bash
gemini
```

Type a test prompt:

```
Create a Python script that prints "Hello from bio2AI!"
```

**Free tier limits:** 60 requests/minute, 1,000 requests/day.

---

## C-4) Option 3 — Claude Code

Claude Code gives you Anthropic's Claude models directly in the terminal. It requires a **paid subscription** (Claude Pro, Max, Teams, or Enterprise).

**Official docs:** https://docs.anthropic.com/en/docs/claude-code/getting-started

### Prerequisites

- Claude Pro ($20/mo), Max, Teams, or Enterprise subscription
- No Node.js required (native installer)

### Install

```bash
curl -fsSL https://claude.ai/install.sh | bash
```

On macOS, you can also use Homebrew:

```bash
brew install --cask claude-code
```

### Authenticate

```bash
claude
```

On first run, a browser window opens for Anthropic account login (OAuth).

### Verify

```bash
claude --version
claude doctor    # full diagnostic check
```

Then start a session:

```bash
claude
```

Type a test prompt:

```
Create a Python script that prints "Hello from bio2AI!"
```

---

# Part D — Oh My OpenCode (Optional, Advanced)

> **OpenCode users only.** Skip this section if you chose Gemini CLI or Claude Code.
>
> This section is optional. Skip it if you are new to AI coding assistants. You can add OmO later after you are comfortable with OpenCode basics.

## D-1) Install Oh My OpenCode

For Claude + OpenAI + Gemini users:

```bash
npx -y oh-my-opencode install --no-tui --claude=yes --gemini=yes --openai=yes --copilot=no
```

If `oh-my-opencode: not found`, use:

```bash
npm install oh-my-opencode
./node_modules/.bin/oh-my-opencode install --no-tui --claude=yes --gemini=yes --openai=yes --copilot=no
```

Expected result:

- `~/.config/opencode/opencode.json` updated with plugin and provider config
- `~/.config/opencode/oh-my-opencode.json` created with agent model assignments

---

## D-2) Verify OmO

```bash
opencode --version
opencode
```

Inside OpenCode, run a test prompt:

```
Create a Python script that calculates BMI and explains categories.
```

If it responds correctly, your OmO setup is ready.

---

# Part E — Getting Started

## Writing Effective Prompts

All three AI CLI tools respond to natural language. For best results:

1. **Be specific** — Tell the AI exactly what you want
2. **Include context** — Mention file formats, tools, or constraints
3. **Request verification** — Ask for tests or confirmation

Example prompts (work in any CLI):

```
Create a Python script that calculates BMI from height (cm) and weight (kg).
Explain the result categories (underweight, normal, overweight, obese).

Write a function to read a FASTQ file and count the number of sequences.

Debug this Python code: [paste code]
```

## Tips for Beginners

- Start with simple tasks and gradually increase complexity
- Tell the AI to explain its reasoning
- Ask for comments in the code to understand what it does
- Request tests to verify correctness

---

# Part F — Troubleshooting

### Node.js or npm not found

**WSL2/Linux:**

```bash
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.7/install.sh | bash
source ~/.bashrc
nvm install --lts
```

**macOS:**

```bash
brew install node
```

### `opencode` command not found

- Re-open terminal
- Re-run shell init:
  - WSL2/Linux: `source ~/.bashrc`
  - macOS: `source ~/.zshrc`
- Check install path from [OpenCode docs](https://opencode.ai/docs)

### `gemini` command not found

```bash
npm install -g @google/gemini-cli
```

If permission error:

```bash
mkdir -p ~/.npm-global
npm config set prefix '~/.npm-global'
echo 'export PATH=~/.npm-global/bin:$PATH' >> ~/.bashrc   # or ~/.zshrc on macOS
source ~/.bashrc   # or source ~/.zshrc
npm install -g @google/gemini-cli
```

### `claude` command not found

Re-run the installer:

```bash
curl -fsSL https://claude.ai/install.sh | bash
```

Or run diagnostic:

```bash
claude doctor
```

### `oh-my-opencode: not found`

```bash
npm install oh-my-opencode
./node_modules/.bin/oh-my-opencode install --no-tui --claude=yes --gemini=yes --openai=yes --copilot=no
```

### Auth issues

- **OpenCode:** Re-run `opencode auth login`, confirm browser OAuth completed fully
- **Gemini CLI:** Re-run `gemini`, choose "Login with Google" again
- **Claude Code:** Re-run `claude`, complete browser OAuth

### WSL networking issues (Windows only)

Run in PowerShell as Administrator:

```powershell
wsl --update
wsl --shutdown
```

Then reopen Ubuntu.

### macOS permission issues

```bash
sudo chown -R $(whoami) /usr/local/lib/node_modules
```

---

## Safety and ethics note

This setup is for **education and productivity only**, not clinical diagnosis.
Always verify AI-generated outputs manually, especially for health-related content.

---

## Quick start

```bash
conda activate bio2AI-course

# Then start your chosen AI CLI:
opencode          # if you chose OpenCode
gemini            # if you chose Gemini CLI
claude            # if you chose Claude Code
```

Type a prompt like:

```
Create a Python script that calculates BMI from height (cm) and weight (kg).
Explain the result categories.
```

---

## License

This course is licensed under the [MIT License](LICENSE).
