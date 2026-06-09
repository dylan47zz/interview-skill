#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_DIR="${SKILLS_DIR:-$HOME/.codex/skills}"
DATA_DIR="${INTERVIEW_DATA_DIR:-$HOME/interview-prep}"
TODAY="$(date +%Y-%m-%d)"

echo "==> Installing interview skills to $SKILLS_DIR"
mkdir -p "$SKILLS_DIR"
for skill in iv-go iv-done iv-review iv-mock iv-capture; do
  rm -rf "$SKILLS_DIR/$skill"
  cp -R "$REPO_DIR/skills/$skill" "$SKILLS_DIR/"
  echo "    ✓ $skill"
done

echo "==> Ensuring interview data directory at $DATA_DIR"
mkdir -p "$DATA_DIR/algorithms" "$DATA_DIR/rec-sys" "$DATA_DIR/resume" "$DATA_DIR/mock" "$DATA_DIR/templates" "$DATA_DIR/skills"

for template in knowledge-note.md algorithm-note.md resume-project.md mock-review.md; do
  if [ -e "$DATA_DIR/templates/$template" ]; then
    echo "    • templates/$template exists, skipped"
  else
    cp "$REPO_DIR/templates/$template" "$DATA_DIR/templates/$template"
    echo "    ✓ templates/$template"
  fi
done

for ledger in _面试计划.md _任务池.md _复习表.md _薄弱项.md; do
  if [ -e "$DATA_DIR/$ledger" ]; then
    echo "    • $ledger exists, skipped"
  else
    sed "s/<YYYY-MM-DD>/$TODAY/g" "$REPO_DIR/templates/$ledger" > "$DATA_DIR/$ledger"
    echo "    ✓ $ledger"
  fi
done

if [ ! -e "$DATA_DIR/interview-prep.md" ]; then
  cat > "$DATA_DIR/interview-prep.md" <<MSG
---
title: Interview Prep
category: project
tags:
  - interview
created: $TODAY
updated: $TODAY
status: active
summary: 面试准备项目空间，管理刷题、搜广推知识、简历深挖、模拟面试和间隔复习。
---

# Interview Prep

## 工作流

/iv-go → 学习/刷题/准备 → /iv-done → /iv-review → /iv-mock

## 台账

- [[_面试计划]]
- [[_任务池]]
- [[_复习表]]
- [[_薄弱项]]
MSG
  echo "    ✓ interview-prep.md"
fi

cat <<MSG

✅ interview-skill installed.

Skills directory: $SKILLS_DIR
Data directory:   $DATA_DIR

To keep using this data directory, add this to your shell profile:
  export INTERVIEW_DATA_DIR="$DATA_DIR"

Start with /iv-go.
MSG
