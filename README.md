# interview-skill

A local-first interview preparation skill set for coding interviews, recommender/search/ads algorithm learning, resume deep dives, mock interviews, and Obsidian-style knowledge capture.

The design is inspired by the low-friction loop of `leetcode-skill`: decide what to do, force active recall, write durable notes, and schedule spaced repetition.

## Goals

- **Zero-decision start**: `/iv-go` tells you what to practice today.
- **Forced understanding**: `/iv-done` asks Socratic follow-ups before writing notes.
- **Active recall**: `/iv-review` hides the answer first, then grades against your notes.
- **Realistic mock practice**: `/iv-mock` runs one-question-at-a-time mock interviews.
- **Knowledge capture**: `/iv-capture` saves useful discussion into a local knowledge base.

## Skills

| Command | When to use | What it does |
|---|---|---|
| `/iv-go` | You are ready to prepare but do not know what to do | Reads plan, task pool, review table, weak points; chooses today's tasks |
| `/iv-done` | You finished a problem, topic, resume story, or mock | Asks targeted questions, writes notes, registers spaced review |
| `/iv-review` | You want to review old material | Active recall first, compare against notes, update review interval |
| `/iv-mock` | You want a mock interview | Coding, ML system design, project deep dive, behavioral, or mixed mode |
| `/iv-capture` | You want to quickly save current discussion | Saves to project notes, global concepts/references, or raw inbox |

## Data directory

By default, data is initialized at:

```text
~/interview-prep/
├── interview-prep.md
├── _面试计划.md
├── _任务池.md
├── _复习表.md
├── _薄弱项.md
├── algorithms/
├── rec-sys/
├── resume/
├── mock/
├── templates/
└── skills/
```

You can place it inside an Obsidian vault or project wiki by setting:

```bash
export INTERVIEW_DATA_DIR="/path/to/your/vault/projects/interview-prep"
```

## Install

```bash
git clone git@github.com:dylan47zz/interview-skill.git
cd interview-skill
bash install.sh
```

The installer copies skills into `~/.codex/skills` by default and initializes the data directory without overwriting existing ledgers.

To install into Claude Code instead:

```bash
SKILLS_DIR="$HOME/.claude/skills" bash install.sh
```

To initialize data inside an Obsidian vault:

```bash
INTERVIEW_DATA_DIR="/path/to/your/vault/projects/interview-prep" bash install.sh
```

## Workflow

```text
/iv-go
  ↓
study / solve / prepare
  ↓
/iv-done
  ↓
/iv-review
  ↓
/iv-mock
```

## Knowledge organization

Recommended locations if you use an Obsidian vault:

- Project process data: `projects/interview-prep/`
- Reusable concepts: `concepts/`
- External article or paper summaries: `references/`
- Temporary captures: `_raw/`

## License

MIT
