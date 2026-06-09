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


## Customize for your target

This repository ships with a concrete default target: **DPA ads recall / coarse ranking / generative ads algorithms** plus **LeetCode Hot 100 by topic**.

Treat that as a demo, not a constraint. The skills are meant to be customized by an agent for your own interview goal: backend, infra, frontend, LLM systems, data science, product analytics, quant, robotics, or any other track.

### What to tell the agent

Give the agent four things:

1. **Target role** — the exact job family and interview focus.
2. **Coding plan** — problem source and grouping rule.
3. **Domain knowledge** — the topics that matter for your target role.
4. **Resume projects** — the projects you want to defend in interviews.

### Demo prompt: customize for DPA ads algorithms

```text
I want to customize this interview-skill for my target.

Target role:
- DPA ads recall / coarse ranking / generative ads algorithms.

Coding plan:
- Prioritize LeetCode Hot 100.
- Group by topic.
- Each day should focus on exactly one topic, not mixed random problems.

Domain knowledge:
- Generative recommendation / generative ads retrieval.
- Transformer fundamentals and applications to sequence modeling, candidate generation, and ranking.
- DPA ads characteristics: product catalog, dynamic creatives, conversion goals, advertiser ROI.
- Recall and coarse ranking: targeting, P2U retrieval, cold-start retrieval, sample construction, calibration, latency, and funnel consistency.

Resume projects:
- Ads targeting / coarse ranking.
- Content cold-start retrieval.
- Content-to-user P2U retrieval for creator-side recommendation systems.
- Cold-start consumption KP.
- Coarse ranking.

Please update:
- templates/_面试计划.md
- templates/_任务池.md
- skills/iv-go/SKILL.md
- skills/iv-done/SKILL.md
- skills/iv-mock/SKILL.md

Keep the generic workflow, but make task selection, Socratic questions, and mock interview prompts match the target role.
```

### Demo prompt: customize for backend engineering

```text
I want to customize this interview-skill for backend engineering interviews.

Target role:
- Senior backend engineer focused on distributed systems and high-throughput services.

Coding plan:
- Prioritize NeetCode 150.
- Group by arrays/hashmap, two pointers, stack, binary search, trees, graphs, heap, intervals, dynamic programming.
- Each day should focus on exactly one topic.

Domain knowledge:
- Distributed systems: consistency, replication, partitioning, consensus, idempotency.
- Databases: indexing, transactions, isolation, query planning, sharding.
- System design: rate limiting, queues, caches, observability, backpressure.
- Production operations: SLOs, incident response, capacity planning.

Resume projects:
- High-throughput API gateway.
- Event-driven pipeline.
- Cache consistency project.
- Database migration or sharding project.

Please adapt the plan, task pool, review prompts, and mock interview prompts for this backend target.
```

### Files an agent usually edits

| File | Why edit it |
|---|---|
| `templates/_面试计划.md` | Target role, timeline, module weights, daily rhythm |
| `templates/_任务池.md` | Coding topics, domain topics, resume projects, mock scenarios |
| `skills/iv-go/SKILL.md` | How daily tasks are selected |
| `skills/iv-done/SKILL.md` | What Socratic follow-ups are asked after practice |
| `skills/iv-mock/SKILL.md` | What mock interview modes and questions are emphasized |

After customization, reinstall or rerun with your chosen data directory:

```bash
INTERVIEW_DATA_DIR="/path/to/your/interview-prep" bash install.sh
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
