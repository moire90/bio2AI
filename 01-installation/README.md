# Installation for AI tools

A practical beginner guide for medical students to set up an AI coding environment on **Windows (WSL2 Ubuntu)** or **macOS**, using Anaconda, OpenCode, and Oh My OpenCode (OmO).

---

## Instructor

**Sin-Hua Moi**
Assistant Professor, Graduate Institute of Clinical Medicine, College of Medicine
Kaohsiung Medical University

---

## Who this is for

- Medical students with little or no coding background
- Windows and macOS users who want a reliable coding workflow powered by AI agents
- Learners who want AI agents to help automate coding tasks

## Learning outcomes

By the end, you will be able to:

1. Set up a Linux-based terminal environment (WSL2 on Windows or native Terminal on macOS)
2. Set up Anaconda in your environment
3. Install and verify OpenCode
4. Authenticate AI provider accounts (Claude, OpenAI, Gemini)
5. Use OpenCode to write, debug, and explain bioinformatics code
6. (Optional) Install Oh My OpenCode for advanced multi-agent features

---

## 0) Prerequisites

- Active subscriptions:
  - Claude Pro/Max
  - ChatGPT Plus
  - Google AI Pro
- A GitHub account
- Stable internet connection
- Admin access on your laptop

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
conda create -n opencode-course python=3.11 -y
conda activate opencode-course
python --version
```

---

## A-4) Install Node.js + npm (WSL2)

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

## A-5) Install Bun (WSL2)

```bash
curl -fsSL https://bun.sh/install | bash
source ~/.bashrc
bun --version
```

---

## A-6) Install OpenCode (WSL2)

Follow the official docs: https://opencode.ai/docs

After install, verify:

```bash
opencode --version
```

Target: version 1.0.150 or newer.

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
conda create -n opencode-course python=3.11 -y
conda activate opencode-course
python --version
```

---

## B-4) Install Node.js + npm (macOS)

```bash
brew install node
node -v
npm -v
```

---

## B-5) Install Bun (macOS)

```bash
curl -fsSL https://bun.sh/install | bash
source ~/.zshrc
bun --version
```

---

## B-6) Install OpenCode (macOS)

Follow the official docs: https://opencode.ai/docs

After install, verify:

```bash
opencode --version
```

Target: version 1.0.150 or newer.

---

# Part C — Oh My OpenCode (Optional, Advanced)

> This section is optional. Skip it if you are new to AI coding assistants. You can add OmO later after you are comfortable with OpenCode basics.

## C-1) Install Oh My OpenCode (Optional)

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

## C-2) Authenticate model providers

Run:

```bash
opencode auth login
```

Authenticate each provider one at a time:

- **Anthropic** → Claude Pro/Max → complete OAuth in browser
- **OpenAI** → ChatGPT Plus → complete OAuth in browser
- **Google** → Gemini / Antigravity OAuth → complete OAuth in browser

Confirm each provider succeeds before moving to the next.

---

## C-3) Verify setup

```bash
opencode --version
opencode
```

Inside OpenCode, run a small test prompt:

```
Create a Python script that calculates BMI and explains categories.
```

If it responds correctly, your environment is ready.

---

## C-4) Getting Started with OpenCode

### Understanding OpenCode Modes

OpenCode works in different modes depending on how you want to work:

| Mode | Description | How to Activate |
|---|---|---|
| **General** | Normal AI assistant — single prompt, single response | Just type a normal prompt |
| **Ultrawork** | Full orchestration — parallel agents, deep exploration, relentless execution | Add `ulw` or `ultrawork` to your prompt |
| **Plan** | Analysis only — no file changes, just planning | Press `Tab` during session |

### Switching Between Modes

#### General Mode (Default)

Just prompt normally without any special keywords:

```
Create a Python script that calculates BMI.
```

#### Ultrawork Mode (For Complex Tasks)

Add `ulw` or `ultrawork` to your prompt:

```
ulw Create a WGS pipeline script with BWA alignment and GATK variant calling
```

This triggers:
- Parallel agent execution
- Deep codebase exploration
- Relentless execution until task is complete

#### Plan Mode (For Analysis)

Press `Tab` during a session to enter Plan mode:
- AI can read and analyze files
- Cannot write or edit files
- Useful for creating plans before execution

After planning, run `/start-work` to execute with full orchestration.

### Quick Reference

| Task Type | Recommended Mode |
|---|---|
| Simple code, quick fix | General (normal prompt) |
| Complex pipeline, multi-file | Ultrawork (`ulw` prefix) |
| Analyze code, create plan | Plan mode (press `Tab`) |

### Writing Effective Prompts

OpenCode responds to natural language. For best results:

1. **Be specific** — Tell OpenCode exactly what you want
2. **Include context** — Mention file formats, tools, or constraints
3. **Request verification** — Ask for tests or confirmation

Example prompts:

```
Create a Python script that calculates BMI from height (cm) and weight (kg).
Explain the result categories (underweight, normal, overweight, obese).

Write a function to read a FASTQ file and count the number of sequences.

Debug this Python code: [paste code]
```

### Tips for Beginners

- Start with simple tasks and gradually increase complexity
- Tell OpenCode to explain its reasoning
- Ask for comments in the code to understand what it does
- Request tests to verify correctness

---

## C-5) Troubleshooting

### `oh-my-opencode: not found`

```bash
npm install oh-my-opencode
./node_modules/.bin/oh-my-opencode install --no-tui --claude=yes --gemini=yes --openai=yes --copilot=no
```

### `opencode` command not found

- Re-open terminal
- Re-run shell init:
  - WSL2/Linux: `source ~/.bashrc`
  - macOS: `source ~/.zshrc`
- Check install path from OpenCode docs

### Auth issues

- Re-run `opencode auth login`
- Confirm browser OAuth completed fully
- Retry provider-by-provider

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

## C-6) Safety and ethics note

This setup is for **education and productivity only**, not clinical diagnosis.
Always verify AI-generated outputs manually, especially for health-related content.

---

## Quick start

```bash
conda activate opencode-course
opencode
```

Then type a prompt like:

```
Create a Python script that calculates BMI from height (cm) and weight (kg).
Explain the result categories.
```

---

## License

This course is licensed under the [MIT License](LICENSE).
