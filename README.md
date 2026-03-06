# OpenCode + Oh My OpenCode Course (WSL2 Ubuntu + Anaconda)

A practical beginner guide for medical students to set up an AI coding environment on Windows using WSL2 Ubuntu, Anaconda, OpenCode, and Oh My OpenCode (OmO).

## Who this is for

- Medical students with little or no coding background
- Windows users who want a reliable Linux-based coding workflow
- Learners who want AI agents to help automate coding tasks

## Learning outcomes

By the end, you will be able to:

1. Install Ubuntu on WSL2
2. Set up Anaconda in WSL2
3. Install and verify OpenCode
4. Install and configure Oh My OpenCode
5. Authenticate Claude/OpenAI/Google providers
6. Use OmO efficiently with `ulw` and planner mode

---

## 0) Prerequisites

- Windows 11 (or Windows 10 with WSL2 support)
- Stable internet connection
- Admin access on your laptop
- Active subscriptions:
  - Claude Pro/Max
  - ChatGPT Plus
  - Google AI Pro
- A GitHub account

---

## 1) Install WSL2 + Ubuntu (Windows PowerShell as Administrator)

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

## 2) First Ubuntu setup (inside WSL terminal)

Open Ubuntu and run:

```bash
sudo apt update && sudo apt upgrade -y
sudo apt install -y curl wget git build-essential unzip ca-certificates
```

Check tools:

```bash
git --version
curl --version
```

---

## 3) Install Anaconda (or Miniconda) in WSL2

### Option A (recommended): Miniconda

```bash
wget https://repo.anaconda.com/miniconda/Miniconda3-latest-Linux-x86_64.sh
bash Miniconda3-latest-Linux-x86_64.sh
```

Accept defaults, then reload shell:

```bash
source ~/.bashrc
conda --version
```

### Create course environment

```bash
conda create -n opencode-course python=3.11 -y
conda activate opencode-course
python --version
```

---

## 4) Install Node.js + npm (required for npx)

```bash
sudo apt install -y nodejs npm
node -v
npm -v
```

If versions are too old, install newer Node LTS with nvm.

---

## 5) Install Bun (recommended by OmO docs)

```bash
curl -fsSL https://bun.sh/install | bash
source ~/.bashrc
bun --version
```

---

## 6) Install OpenCode

Follow official docs: https://opencode.ai/docs

After install, verify:

```bash
opencode --version
```

Target: modern version (1.0.150+ or newer).

---

## 7) Install Oh My OpenCode (OmO)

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

- `~/.config/opencode/opencode.json` updated
- `~/.config/opencode/oh-my-opencode.json` created

---

## 8) Authenticate model providers

Run:

```bash
opencode auth login
```

Authenticate each provider:

- Anthropic (Claude Pro/Max)
- OpenAI (ChatGPT Plus)
- Google (Gemini / Antigravity OAuth)

Complete one provider at a time and confirm success before moving on.

---

## 9) Verify setup

```bash
opencode --version
opencode
```

Inside OpenCode, run a small test prompt:

- Create a Python script that calculates BMI and explains categories.

---

## 10) Use OmO efficiently

### A) Use the magic keyword

Include `ulw` (or `ultrawork`) in prompts to trigger stronger orchestration behavior.

Example:

- `ulw Build a CLI BMI calculator with unit tests and README.`

### B) Use planner mode for complex tasks

- Press `Tab` to enter Prometheus planner mode
- Let it produce a plan
- Run `/start-work` to execute with orchestration

### C) Prompt style that works best

Use this structure:

1. Goal
2. Constraints
3. Deliverables
4. Verification

Example:

- `ulw Build a flashcard app for anatomy revision in Python. Use SQLite, include tests, and write user instructions.`

### D) Keep context clean

- Work inside one project folder
- Keep tasks focused
- Ask for incremental commits and summaries

---

## 11) Practice exercises for medical students

1. BMI Tool
   - Input: height, weight
   - Output: BMI + category + caution note
2. Drug Dose Helper (educational only)
   - Weight-based dosage calculator with clear warnings
3. Exam Revision Generator
   - Convert notes into Q and A flashcards
4. Clinical Case Summarizer
   - Summarize text into SOAP format (non-diagnostic, educational)

---

## 12) Troubleshooting

### `oh-my-opencode: not found`

```bash
npm install oh-my-opencode
./node_modules/.bin/oh-my-opencode install --no-tui --claude=yes --gemini=yes --openai=yes --copilot=no
```

### `opencode` command not found

- Re-open terminal
- Check install path from OpenCode docs
- Re-run shell init (`source ~/.bashrc`)

### Auth issues

- Re-run `opencode auth login`
- Confirm browser OAuth completed
- Retry provider-by-provider

### WSL networking issues

```powershell
wsl --update
wsl --shutdown
```

---

## 13) Safety and ethics note

This setup is for education and productivity, not clinical diagnosis.
Always verify outputs manually, especially for health-related content.

---

## 14) Quick start (1 minute)

```bash
conda activate opencode-course
opencode
```

Then prompt:

- `ulw Create a study planner for my physiology exam this month.`
