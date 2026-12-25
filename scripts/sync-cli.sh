#!/bin/bash
set -e

REPO_DIR="$(cd "$(dirname "$0")/.." && pwd)"
SKILLS_SRC="$REPO_DIR/skills"

# 同步目标：Claude Code、Gemini CLI、Antigravity、通用 Agents 目录
TARGET_ROOTS=(
  "$HOME/.claude/skills"
  "$HOME/.gemini/skills"
  "$HOME/.gemini/config/skills"
  "$HOME/.agents/skills"
)

for ROOT in "${TARGET_ROOTS[@]}"; do
  mkdir -p "$ROOT"
  LINKED=0
  SKIPPED=0

  for SKILL_DIR in "$SKILLS_SRC"/*/; do
    [ -d "$SKILL_DIR" ] || continue
    SKILL_NAME="$(basename "$SKILL_DIR")"
    TARGET="$ROOT/$SKILL_NAME"

    if [ -L "$TARGET" ]; then
      unlink "$TARGET"
      ln -s "${SKILL_DIR%/}" "$TARGET"
      LINKED=$((LINKED + 1))
    elif [ -e "$TARGET" ]; then
      echo "⚠️  跳过已存在的非软链接目录/文件: $TARGET"
      SKIPPED=$((SKIPPED + 1))
    else
      ln -s "${SKILL_DIR%/}" "$TARGET"
      LINKED=$((LINKED + 1))
    fi
  done

  echo "✅ 已同步至 ${ROOT}（链接 ${LINKED} 个技能，跳过 ${SKIPPED} 个）"
done
