#!/usr/bin/env python3
"""Generate bio2AI course introduction presentation."""

from pptx import Presentation
from pptx.util import Inches, Pt
from pptx.enum.text import PP_ALIGN
from pptx.dml.color import RGBColor

# Colors
DARK_BLUE = RGBColor(0, 51, 102)
LIGHT_BLUE = RGBColor(0, 102, 153)
ACCENT = RGBColor(0, 153, 204)
WHITE = RGBColor(255, 255, 255)
GRAY = RGBColor(128, 128, 128)

prs = Presentation()
prs.slide_width = Inches(13.333)
prs.slide_height = Inches(7.5)

def add_title_slide(title, subtitle=None):
    slide_layout = prs.slide_layouts[6]  # blank
    slide = prs.slides.add_slide(slide_layout)
    
    # Title
    title_box = slide.shapes.add_textbox(Inches(0.5), Inches(2.5), Inches(12.333), Inches(1.5))
    tf = title_box.text_frame
    p = tf.paragraphs[0]
    p.text = title
    p.font.size = Pt(48)
    p.font.bold = True
    p.font.color.rgb = DARK_BLUE
    p.alignment = PP_ALIGN.CENTER
    
    if subtitle:
        sub_box = slide.shapes.add_textbox(Inches(0.5), Inches(4), Inches(12.333), Inches(1))
        tf = sub_box.text_frame
        p = tf.paragraphs[0]
        p.text = subtitle
        p.font.size = Pt(24)
        p.font.color.rgb = GRAY
        p.alignment = PP_ALIGN.CENTER
    
    return slide

def add_content_slide(title, bullets=None, two_col=None):
    slide_layout = prs.slide_layouts[6]
    slide = prs.slides.add_slide(slide_layout)
    
    # Title
    title_box = slide.shapes.add_textbox(Inches(0.5), Inches(0.3), Inches(12.333), Inches(0.8))
    tf = title_box.text_frame
    p = tf.paragraphs[0]
    p.text = title
    p.font.size = Pt(36)
    p.font.bold = True
    p.font.color.rgb = DARK_BLUE
    
    if bullets:
        content_box = slide.shapes.add_textbox(Inches(0.7), Inches(1.3), Inches(11.5), Inches(5.5))
        tf = content_box.text_frame
        tf.word_wrap = True
        for i, bullet in enumerate(bullets):
            if i == 0:
                p = tf.paragraphs[0]
            else:
                p = tf.add_paragraph()
            p.text = "• " + bullet
            p.font.size = Pt(22)
            p.font.color.rgb = RGBColor(50, 50, 50)
            p.space_after = Pt(12)
    
    if two_col:
        left_box = slide.shapes.add_textbox(Inches(0.7), Inches(1.3), Inches(5.8), Inches(5.5))
        tf = left_box.text_frame
        tf.word_wrap = True
        p = tf.paragraphs[0]
        p.text = two_col[0]
        p.font.size = Pt(20)
        p.font.bold = True
        p.font.color.rgb = DARK_BLUE
        p.space_after = Pt(10)
        for bullet in two_col[1]:
            p = tf.add_paragraph()
            p.text = "• " + bullet
            p.font.size = Pt(18)
            p.space_after = Pt(8)
        
        right_box = slide.shapes.add_textbox(Inches(6.8), Inches(1.3), Inches(5.8), Inches(5.5))
        tf = right_box.text_frame
        tf.word_wrap = True
        p = tf.paragraphs[0]
        p.text = two_col[2]
        p.font.size = Pt(20)
        p.font.bold = True
        p.font.color.rgb = DARK_BLUE
        p.space_after = Pt(10)
        for bullet in two_col[3]:
            p = tf.add_paragraph()
            p.text = "• " + bullet
            p.font.size = Pt(18)
            p.space_after = Pt(8)
    
    return slide

# ========== SLIDES ==========

# Slide 1: Title
add_title_slide(
    "bio2AI: From Biology to AI",
    "A Hands-On Bioinformatics Course for Medical Students\nKaohsiung Medical University"
)

# Slide 2: Instructor
add_content_slide(
    "Instructor",
    [
        "Sin-Hua Moi (莫心華)",
        "Assistant Professor",
        "Graduate Institute of Clinical Medicine, College of Medicine",
        "Kaohsiung Medical University, Taiwan",
        "Email: moire90@users.noreply.github.com"
    ]
)

# Slide 3: Course Overview
add_content_slide(
    "What is bio2AI?",
    [
        "A practical bioinformatics course powered by AI coding assistants",
        "Designed for medical students with no coding background",
        "Learn to build NGS analysis pipelines with AI assistance",
        "Apply machine learning to genomic data",
        "Choose your AI tool: OpenCode, Gemini CLI, or Claude Code"
    ]
)

# Slide 4: Learning Outcomes
add_content_slide(
    "Learning Outcomes",
    [
        "Set up a Linux-based terminal environment (WSL2 or macOS)",
        "Install and use Anaconda for package management",
        "Install and configure AI coding assistants",
        "Write effective prompts for bioinformatics tasks",
        "Build complete NGS pipelines: WGS, RNA-seq, DEA, GSEA",
        "Apply machine learning to TCGA/CCLE genomic data"
    ]
)

# Slide 5: Course Roadmap
add_content_slide(
    "Course Modules",
    [
        "Module 1: Environment Setup — WSL2/macOS, Anaconda, AI CLI tools",
        "Module 2: NGS Basics — FASTQ format, Quality Control, Linux commands",
        "Module 3: WGS Pipeline — FASTQ → Alignment → Variant Calling → VCF",
        "Module 4: RNA-seq Pipeline — FASTQ → Alignment → Quantification",
        "Module 5: DEA & GSEA — Differential Expression Analysis",
        "Module 6: ML for NGS — Machine Learning on TCGA/CCLE data"
    ]
)

# Slide 6: Why AI for Bioinformatics?
add_content_slide(
    "Why Use AI Coding Assistants?",
    [
        "AI helps write, debug, and explain code",
        "Accelerates learning curve for beginners",
        "Reduces time to build working pipelines",
        "Provides real-time explanations and suggestions",
        "Students focus on biology, not syntax errors"
    ]
)

# Slide 7: AI CLI Comparison
add_content_slide(
    "Choose Your AI Coding Assistant",
    [
        "OpenCode — Multi-model (Claude, OpenAI, Gemini). Free tier available.",
        "Gemini CLI — Google Gemini models. Free with Google account (1k req/day).",
        "Claude Code — Anthropic Claude models. Requires paid subscription ($20/mo).",
        "All three work on WSL2 Ubuntu and macOS",
        "Pick the one that fits your needs and budget"
    ]
)

# Slide 8: AI CLI Details - OpenCode
add_content_slide(
    "Option 1: OpenCode",
    [
        "Install: See https://opencode.ai/docs",
        "Run: opencode",
        "Supports: Claude, OpenAI, Gemini, MiniMax (free)",
        "Auth: opencode auth login",
        "Best for: Users with multiple AI subscriptions"
    ]
)

# Slide 9: AI CLI Details - Gemini CLI
add_content_slide(
    "Option 2: Gemini CLI",
    [
        "Install: npm install -g @google/gemini-cli",
        "Run: gemini",
        "Requires: Node.js v18+, Google account",
        "Auth: Login with Google (free OAuth) or API key",
        "Best for: Free access, Google ecosystem users"
    ]
)

# Slide 10: AI CLI Details - Claude Code
add_content_slide(
    "Option 3: Claude Code",
    [
        "Install: curl -fsSL https://claude.ai/install.sh | bash",
        "Run: claude",
        "Requires: Claude Pro/Max/Teams/Enterprise subscription",
        "Auth: Browser OAuth with Anthropic account",
        "Best for: Claude-focused workflow"
    ]
)

# Slide 11: Environment Setup - Overview
add_content_slide(
    "Environment Setup: Overview",
    [
        "Windows: Install WSL2 + Ubuntu",
        "macOS: Use native Terminal",
        "Both: Install Miniconda, create bio2AI-course environment",
        "Install Node.js (for OpenCode and Gemini CLI)",
        "Install your chosen AI CLI tool"
    ]
)

# Slide 12: Windows Setup (WSL2)
add_content_slide(
    "Windows: WSL2 Setup",
    [
        "Open PowerShell as Administrator:",
        "  wsl --install -d Ubuntu",
        "  wsl --set-default-version 2",
        "Restart if prompted, then open Ubuntu terminal",
        "Run: sudo apt update && sudo apt upgrade -y",
        "Install tools: curl wget git build-essential unzip ca-certificates"
    ]
)

# Slide 13: macOS Setup
add_content_slide(
    "macOS Setup",
    [
        "Install Homebrew (if needed):",
        "  /bin/bash -c \"$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)\"",
        "Install tools: brew install git curl wget",
        "Download and install Miniconda:",
        "  Apple Silicon: Miniconda3-latest-MacOSX-arm64.sh",
        "  Intel: Miniconda3-latest-MacOSX-x86_64.sh"
    ]
)

# Slide 14: Miniconda & Environment
add_content_slide(
    "Miniconda & Environment",
    [
        "After Miniconda installation:",
        "  source ~/.bashrc  (Linux/WSL2)",
        "  source ~/.zshrc   (macOS)",
        "Create course environment:",
        "  conda create -n bio2AI-course python=3.11 -y",
        "  conda activate bio2AI-course",
        "Verify: python --version"
    ]
)

# Slide 15: Quick Start
add_content_slide(
    "Quick Start",
    [
        "Clone the course repository:",
        "  git clone https://github.com/moire90/bio2AI.git",
        "  cd bio2AI",
        "Run the installer:",
        "  bash 01-installation/install.sh",
        "Or follow manual guide: 01-installation/README.md"
    ]
)

# Slide 16: NGS Overview
add_content_slide(
    "NGS Pipeline Overview",
    [
        "NGS (Next-Generation Sequencing) generates massive genomic data",
        "Raw data: FASTQ files (sequencing reads + quality scores)",
        "Quality Control: FastQC, Trimmomatic",
        "Alignment: BWA (WGS), STAR (RNA-seq)",
        "Variant Calling: GATK (SNPs, indels)",
        "Annotation: Ensembl VEP"
    ]
)

# Slide 17: Module 2 - NGS Basics
add_content_slide(
    "Module 2: NGS Basics",
    [
        "Learn FASTQ file format and structure",
        "Understand quality scores (Phred scale)",
        "Run FastQC for quality assessment",
        "Basic Linux commands for file handling",
        "Practice with real RNA-seq sample data",
        "Use AI to explain concepts and code"
    ]
)

# Slide 18: Module 3 - WGS Pipeline
add_content_slide(
    "Module 3: Whole Genome Sequencing",
    [
        "FASTQ → Alignment (BWA-MEM)",
        "Sort & Index (SAMtools)",
        "Mark Duplicates (Picard)",
        "Variant Calling (GATK HaplotypeCaller)",
        "VCF file generation",
        "Variant Annotation (Ensembl VEP)"
    ]
)

# Slide 19: Module 4 - RNA-seq Pipeline
add_content_slide(
    "Module 4: RNA Sequencing",
    [
        "FASTQ → Alignment (STAR)",
        "Quantification (featureCounts, salmon)",
        "Generate count matrices",
        "Handle paired-end data",
        "Quality control at each step",
        "Compare with WGS workflow differences"
    ]
)

# Slide 20: Module 5 - DEA & GSEA
add_content_slide(
    "Module 5: DEA & GSEA",
    [
        "Differential Expression Analysis (DEA)",
        "Statistical methods: DESeq2, edgeR",
        "Gene Set Enrichment Analysis (GSEA)",
        "Pathway databases: KEGG, GO terms",
        "Visualization: volcano plots, heatmaps",
        "Interpret biological significance"
    ]
)

# Slide 21: Module 6 - ML for NGS
add_content_slide(
    "Module 6: Machine Learning for NGS",
    [
        "Introduction to ML concepts",
        "Apply ML to TCGA/CCLE genomic data",
        "Classification and regression tasks",
        "Feature selection from genomic data",
        "Model evaluation and validation",
        "Ethical considerations in genomic ML"
    ]
)

# Slide 22: Sample Data
add_content_slide(
    "Sample Data Resources",
    [
        "RNA-seq sample: Available via Google Drive",
        "  See data/README.md for download instructions",
        "WGS sample: Coming soon",
        "Practice with real biomedical datasets",
        "Learn data management and storage",
        "Understand data formats and conventions"
    ]
)

# Slide 23: Tips for Beginners
add_content_slide(
    "Tips for Success",
    [
        "Start with simple tasks, increase complexity gradually",
        "Tell AI to explain its reasoning",
        "Ask for comments in code to understand what it does",
        "Request tests to verify correctness",
        "Don't panic at error messages — ask AI for help",
        "Practice with real biological questions"
    ]
)

# Slide 24: Safety & Ethics
add_content_slide(
    "Safety & Ethics Note",
    [
        "This course is for education and productivity only",
        "NOT for clinical diagnosis",
        "Always verify AI-generated outputs manually",
        "Respect data privacy and ethics",
        "Understand limitations of genomic analyses",
        "Stay updated on AI and bioinformatics best practices"
    ]
)

# Slide 25: Resources & Support
add_content_slide(
    "Resources & Support",
    [
        "Course Repository: https://github.com/moire90/bio2AI",
        "OpenCode Docs: https://opencode.ai/docs",
        "Gemini CLI Docs: https://geminicli.com/docs/",
        "Claude Code Docs: https://docs.anthropic.com/en/docs/claude-code",
        "Anaconda Docs: https://docs.anaconda.com/",
        "Ask AI assistants for help with any questions!"
    ]
)

# Slide 26: Thank You
add_title_slide(
    "Thank You!",
    "Questions?\nLet's get started with bio2AI!"
)

# Save
output_path = "/mnt/d/opencode/bio2AI/bio2AI_Course_Intro.pptx"
prs.save(output_path)
print(f"Saved: {output_path}")
