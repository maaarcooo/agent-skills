# Agent Skills

A collection of skills for Claude.ai, Claude Code, ChatGPT, and Codex, covering document processing, study material generation, PDF extraction, discussion workflows, and session continuity.

## Overview

Skills are grouped by target platform. Each platform directory contains independently installable skill packages and may adapt shared workflows to the conventions of that platform.

## Skills Overview

### Claude.ai Skills

| Skill | Purpose | Current Version | Status |
|-------|---------|-----------------|--------|
| [extracting-pdfs](#extracting-pdfs) | Extract and clean PDF content to markdown | - | Active |
| [flashcard-generator](#flashcard-generator) | Generate flashcard decks from study materials | flashcard-v3.15 | Active |
| [quiz-generator](#quiz-generator) | Generate multiple choice quizzes for NeuroCards from study materials, and edit them | quiz-v2.3 | Active |
| [revision-notes-generator](#revision-notes-generator) | Create concise revision notes from study materials | notes-v3.6 | Active |
| [handoff](#handoff) | Create structured handoff documents for session continuity | - | Active |
| [discuss](#discuss) | Discuss and clarify direction before starting work | - | Active |
| [learn](#learn) | Support conceptual learning and understanding | - | Active |

### Claude Code Skills

| Skill | Purpose | Status |
|-------|---------|--------|
| [discuss (Claude Code)](#discuss-claude-code) | `/discuss` command for clarifying direction before work | Active |
| [handoff (Claude Code)](#handoff-claude-code) | `/handoff` slash command for session handoff | Active |
| [resume](#resume) | `/resume` slash command to continue from a handoff | Active |
| [long-run](#long-run) | `/long-run` for an unattended run of hours or days on an app | Active |
| [app-style](#app-style) | The shared look and UI standard for my SwiftUI apps | Active |

### ChatGPT Skills

| Skill | Purpose | Status |
|-------|---------|--------|
| [flashcard-generator (ChatGPT)](#chatgpt-skills) | Generate flashcard decks from study materials | Active |
| [handoff (ChatGPT)](#chatgpt-skills) | Create structured session handoffs | Active |
| [learn (ChatGPT)](#chatgpt-skills) | Support conceptual learning and understanding | Active |
| [quiz-generator (ChatGPT)](#chatgpt-skills) | Generate multiple choice quizzes for NeuroCards from study materials, and edit them | Active |
| [revision-notes-generator (ChatGPT)](#chatgpt-skills) | Create concise revision notes from study materials | Active |

### Codex Skills

| Skill | Purpose | Status |
|-------|---------|--------|
| [discuss (Codex)](#codex-skills) | Discuss and clarify direction before implementation | Active |
| [handoff (Codex)](#codex-skills) | Capture task state for continuation | Active |
| [resume (Codex)](#codex-skills) | Resume work from a handoff document | Active |

### Archived Skills

| Skill | Purpose | Status |
|-------|---------|--------|
| [pdf-extract](#pdf-extract) | PDF extraction (development version) | Archived |
| [pdf-to-markdown-converter](#pdf-to-markdown-converter) | Legacy PDF conversion | Archived |

## Project Structure

```
agent-skills/
├── README.md
├── claude-ai-skills/                  # Skills for Claude.ai
│   ├── flashcard-generator/
│   ├── discuss/
│   ├── extracting-pdfs/
│   ├── handoff/
│   ├── learn/
│   ├── quiz-generator/
│   └── revision-notes-generator/
├── claude-code-skills/                 # Claude Code slash commands
│   ├── app-style/
│   ├── discuss/
│   ├── handoff/
│   ├── long-run/
│   └── resume/
├── chatgpt-skills/                    # Skills exported from ChatGPT
│   ├── flashcard-generator/
│   ├── handoff/
│   ├── learn/
│   ├── quiz-generator/
│   └── revision-notes-generator/
├── codex-skills/                      # Skills for Codex
│   ├── discuss/
│   ├── handoff/
│   └── resume/
└── archive/
    └── claude-ai/                    # Archived Claude.ai skills
        ├── pdf-extract/
        └── pdf-to-markdown-converter/
```

## Claude.ai Skills

### Extracting PDFs

The primary skill for extracting PDF content to clean, organized markdown. Uses a 5-step workflow (Extract, Analyse, Clean, Organise, Output) with dual extraction methods, comprehensive image handling, and reference guides for common challenges.

> **Full documentation:** See [`claude-ai-skills/extracting-pdfs/README.md`](claude-ai-skills/extracting-pdfs/README.md) for the complete workflow, CLI usage, dependencies, and reference guide details.

**Sample prompt:**

```
<pathname>
Use "extracting-pdfs" skill to convert this pdf into a markdown file.
```

---

### Flashcard Generator

Generate study flashcards from PDF or Markdown content. Card design follows evidence-based principles with six specialised card types, built-in interference checking, coverage guidance prioritised by examinability, and LaTeX equation support (KaTeX-compatible). The foundation of each deck is marked Core, which NeuroCards puts first among new cards.

**Current version:** `flashcard-v3.15`

> **Full documentation:** See [`claude-ai-skills/flashcard-generator/README.md`](claude-ai-skills/flashcard-generator/README.md) for design principles, card types, output format, and card design rules.

**Sample prompt for claude.ai:**

```
Create a flashcard deck from the attached study materials using the "flashcard-generator" skill.
Output the deck as a .txt file, and named it after the topic title.
```

**Sample prompt for Claude API:**

```
Create a flashcard deck from the attached study materials using the "flashcard-generator" skill.
Output only the file as the skill's Output Format gives it: the two opening
#separator and #tags lines, then the flashcard lines, "Question | Answer" or
"Question | Answer | Core", one per line. Do not include any other preamble,
headers, explanations, markdown formatting, or code fences. The raw output
will be saved directly to a text file.
```

---

### Quiz Generator

Generate multiple choice questions from PDF or Markdown content, as a quiz file that NeuroCards imports. Keeps the accuracy pass of the flashcard generator and replaces the card rules with rules for questions and their choices: questions answered at a glance, up to four short choices whose wrong ones come from neighbouring ideas with at most one tempting slip, no "all of the above", and a short explanation where the answer is not plain recall. It asks only about what is worth remembering for the exam.

Given a quiz file exported from NeuroCards, it also changes what you ask for and returns the whole file, with every other question copied word for word so NeuroCards keeps their review history.

**Current version:** `quiz-v2.3`

> **Full documentation:** See [`claude-ai-skills/quiz-generator/README.md`](claude-ai-skills/quiz-generator/README.md) for the question rules, output format and final check.

**Sample prompt for claude.ai:**

```
Create a multiple choice quiz from the attached study materials using the "quiz-generator" skill.
Output the quiz as a .toml file named after the source file.
```

---

### Revision Notes Generator

Generate concise, accurate revision notes from PDF or Markdown study materials. Covers a 5-step process from reading through verification to structured markdown output, with writing guidelines prioritising conciseness, completeness, and accuracy.

**Current version:** `notes-v3.6`

> **Full documentation:** See [`claude-ai-skills/revision-notes-generator/README.md`](claude-ai-skills/revision-notes-generator/README.md) for writing guidelines, output format, and the full process.

**Sample prompts:**

```
Use "revision-notes-generator" skill to create revision notes of the study materials.
```

```
Create revision notes from the attached study materials using the "revision-notes-generator" skill.
Title the notes after the topic in the source, and output a .md file named after the source file (e.g. Physics_Chapter_5.pdf → Physics_Chapter_5.md).
```

---

### Handoff

Create structured handoff documents for seamless continuity across Claude conversations. When a session ends, the handoff captures the full working state — objective, decisions with rationale, failed approaches, and next steps — so a fresh conversation can continue without re-explanation.

The skill adapts its structure and depth to the type of work (research, writing, planning, building, learning, problem-solving) and the complexity of the session.

> **Full documentation:** See [`claude-ai-skills/handoff/README.md`](claude-ai-skills/handoff/README.md) for work types, depth tiers, document structure, and usage instructions.

---

### Discuss

Pause before starting work to clarify requirements, surface assumptions, and agree on direction.

---

### Learn

Support requests for intellectual understanding with explanations adapted to the learner and topic.

---

## Claude Code Skills

Slash commands designed for the Claude Code CLI. These are installed at user-level (`~/.claude/skills/`) and invoked with `/command` syntax. `long-run` and `app-style` are linked there rather than copied (`ln -s "$PWD/claude-code-skills/long-run" ~/.claude/skills/long-run`), so edits made while they're in use land here.

---

### Discuss (Claude Code)

A `/discuss` command that pauses implementation so requirements and direction can be clarified first.

---

### Handoff (Claude Code)

A `/handoff` slash command for Claude Code that generates structured handoff documents optimised for coding sessions. Captures implementation decisions, failed approaches, error messages, and file-level state that the codebase alone does not preserve. Each handoff references the previous one, creating a traceable handover chain across sessions.

> **Full documentation:** See [`claude-code-skills/handoff/README.md`](claude-code-skills/handoff/README.md) for work types, depth tiers, the handover chain, and installation instructions.

---

### Resume

A `/resume` slash command that loads a handoff document and gets you productive immediately. Companion to `/handoff` — it finds the most recent handoff (or a specific one you name), reads it, reviews the key files listed in it, and continues from the next step.

> **Full documentation:** See [`claude-code-skills/resume/README.md`](claude-code-skills/resume/README.md) for usage and the handoff/resume workflow.

---

### Long Run

A `/long-run <goal>` command for an unattended run of hours or days on an app: overnight, through the next day, or longer. The agent agrees a plan with you, then works through it alone without stopping for time. It finds each fix's cause, builds it, checks it by eye in the simulator or the Mac app, and commits it. Fresh tester subagents go through each device, and every finding is verified before it's fixed. A running report in `docs/` lets the run resume after a usage limit, and ends as the morning report. It never pushes or uploads, and it never touches the owner's own copy of an app.

Each project keeps its own facts (schemes, simulators, test bundle ID, tests, what's off limits, languages, release steps) in a "Long run" section of its `CLAUDE.md`. The skill writes that section on the first run if it's missing. `scripts/` has a simulator build, a sandboxed Mac test build under its own bundle ID, and archive-and-upload. `references/` has the project-file template, the tester brief and the report outline.

---

### App Style

The look my SwiftUI apps share, and the standard every screen is held to. Content scrolls under the bar through a progressive blur (the soft scroll edge effect), never a colour scrim or a hard edge. Tab pages and Settings have large titles on the left, and two bar buttons share a capsule no wider than their icons. Every screen is checked in every size, theme, text size and language. Code samples come from Refrain, Timebound and NeuroCards. It loads for any UI work in those apps, and new preferences about the look are added here so they reach every app.

---

## ChatGPT Skills

The `chatgpt-skills/` directory contains the skill packages uploaded to and exported from ChatGPT, including the generated `agents/openai.yaml` metadata and icons.

The collection currently includes Flashcard Generator, Handoff, Learn, and Revision Notes Generator.

---

## Codex Skills

The `codex-skills/` directory contains Codex adaptations of the coding workflow skills. They are installed under `~/.codex/skills/` and can be invoked by name, such as `$handoff` and `$resume`.

The collection currently includes Discuss, Handoff, and Resume.

---

## Archived Skills

The following Claude.ai skills have been moved to `archive/claude-ai/`. They are preserved for reference but are no longer actively maintained.

---

### PDF Extract

> **Location:** `archive/claude-ai/pdf-extract/`

The development/original version of the PDF extraction skill. Contains the core Python extraction script.

> **Note:** For production use, see [extracting-pdfs](#extracting-pdfs) which is the current active version.

**Features:**

- Same extraction capabilities as extracting-pdfs
- Contains `extract_pdf.py` script (1,500+ lines)
- Full reference documentation included

---

### PDF to Markdown Converter

> **Location:** `archive/claude-ai/pdf-to-markdown-converter/`

The original PDF conversion skill using visual PDF understanding.

> **Status:** Deprecated. Superseded by the more sophisticated `extracting-pdfs` skill.

## Design Philosophy

- **Extract everything** — No hardcoded cleanup rules during extraction
- **Preserve raw content** — Keep data intact for intelligent post-processing
- **Rich metadata** — Provide comprehensive context for document understanding
- **Manual over automated** — Complex decisions handled manually for better results
- **Atomic flashcards** — One fact per card for effective learning
- **Accuracy first** — Verify and correct information in study materials
- **Structured continuity** — Capture working state, not conversation summaries, so sessions can resume without re-explanation

## Technologies

- **Python 3** — Core scripting language
- **PyMuPDF (fitz)** — Low-level PDF reading and image extraction
- **PyMuPDF4LLM** — Enhanced markdown formatting with table support
- **YAML/JSON** — Metadata formats
- **Markdown** — Output format

## Versioning

This repository uses per-skill version labels. The current study-generation labels are `flashcard-v3.15` for `flashcard-generator`, `quiz-v2.3` for `quiz-generator` and `notes-v3.6` for `revision-notes-generator`. See [Releases](../../releases) for version history.

## License

This work is licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) - you're free to share and adapt with attribution.
