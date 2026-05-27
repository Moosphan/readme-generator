# README Generator Skill

[中文](#中文) | [English](#english)

## 中文

`readme-generator` 是一个面向 Codex 和 Claude Code 的 README 生成与重写 skill。
它会先分析代码库证据，再按项目类型、任务模式和文档密度生成更准确的
`README.md`，同时尽量避免徽章、安装命令、API 示例等常见“幻觉”问题。

### 适用场景

- 从零生成新的 README
- 重构现有 README
- 只生成某一个章节，例如 Quick Start 或 API
- 把复杂 README 精简成极简版
- 为开源发布整理更专业的 README

### 主要能力

- 先建证据画像，再写 README
- 区分 `greenfield`、`refactor`、`partial`、`release`
- 区分 `minimal`、`standard`、`extended`
- 对“README 太复杂了”这类反馈自动切换到精简模式
- 明确约束徽章、安装命令、URL 和 API 说明必须有证据支持

### 仓库结构

```text
.
├── README.md
├── install-codex.sh
├── install-claude-code.sh
└── readme-generator/
    ├── SKILL.md
    └── references/
```

### 一键安装到 Codex

方式 1：直接执行仓库安装脚本

```bash
curl -fsSL https://raw.githubusercontent.com/Moosphan/readme-generator/main/install-codex.sh | bash
```

方式 2：使用 Codex 自带的 GitHub skill installer

```bash
python3 "${CODEX_HOME:-$HOME/.codex}/skills/.system/skill-installer/scripts/install-skill-from-github.py" \
  --repo Moosphan/readme-generator \
  --path readme-generator
```

安装后重启 Codex。

### 一键安装到 Claude Code

```bash
curl -fsSL https://raw.githubusercontent.com/Moosphan/readme-generator/main/install-claude-code.sh | bash
```

安装后重启 Claude Code。

Claude Code 个人 skills 默认安装到 `~/.claude/skills/`。

### 手动安装

#### Codex

复制 `readme-generator/` 到：

```text
~/.codex/skills/readme-generator/
```

#### Claude Code

复制 `readme-generator/` 到：

```text
~/.claude/skills/readme-generator/
```

### 使用方式

安装后可直接用自然语言触发，例如：

- “帮我重写这个项目的 README”
- “README 太复杂了，改成极简版”
- “只生成 Quick Start 和安装说明”
- “为这个开源项目整理一版正式 README”

## English

`readme-generator` is a README authoring skill for Codex and Claude Code.
It analyzes repository evidence first, then generates or rewrites a more accurate
`README.md` based on project type, task mode, and documentation density, while
reducing common hallucinations around badges, install commands, API examples,
and unsupported claims.

### Use cases

- Generate a new README from scratch
- Refactor an existing README
- Generate only one section, such as Quick Start or API
- Simplify an overly detailed README into a minimal version
- Prepare a more release-ready README for open source projects

### Capabilities

- evidence-first README writing
- supports `greenfield`, `refactor`, `partial`, and `release`
- supports `minimal`, `standard`, and `extended`
- automatically treats “the README is too complex” as a simplification request
- enforces evidence-backed badges, install commands, URLs, and API descriptions

### Repository layout

```text
.
├── README.md
├── install-codex.sh
├── install-claude-code.sh
└── readme-generator/
    ├── SKILL.md
    └── references/
```

### One-click install for Codex

Option 1: use the repo installer script

```bash
curl -fsSL https://raw.githubusercontent.com/Moosphan/readme-generator/main/install-codex.sh | bash
```

Option 2: use Codex's built-in GitHub skill installer

```bash
python3 "${CODEX_HOME:-$HOME/.codex}/skills/.system/skill-installer/scripts/install-skill-from-github.py" \
  --repo Moosphan/readme-generator \
  --path readme-generator
```

Restart Codex after installation.

### One-click install for Claude Code

```bash
curl -fsSL https://raw.githubusercontent.com/Moosphan/readme-generator/main/install-claude-code.sh | bash
```

Restart Claude Code after installation.

Claude Code personal skills are typically installed under `~/.claude/skills/`.

### Manual install

#### Codex

Copy `readme-generator/` to:

```text
~/.codex/skills/readme-generator/
```

#### Claude Code

Copy `readme-generator/` to:

```text
~/.claude/skills/readme-generator/
```

### Example prompts

- "Rewrite this repository README"
- "This README is too long. Make it minimal."
- "Generate only Quick Start and installation."
- "Prepare a release-ready README for this open source project."
