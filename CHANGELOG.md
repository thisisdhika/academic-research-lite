# Changelog

All notable changes to this project are documented here. Format: [Keep a Changelog](https://keepachangelog.com/en/1.1.0/). Versioning: [SemVer](https://semver.org/).

## [1.0.2] - 2026-11-29

### Changed
- SKILL.md wording covers any AI chat or agent.
- README: setup for any AI agent.
- Docs are assistant-neutral; install guides grouped under one section.

## [1.0.1] - 2026-11-29

### Fixed
- SKILL.md frontmatter was invalid YAML (unquoted colon in `description`).

### Added
- README: Gemini Skills install guide.
- README: usage on ChatGPT Free and other chats (attach or paste SKILL.md).
- README: copy-paste quick-start prompts (English, Indonesian) and one-line Claude Code install.

## [1.0.0] - 2026-11-29

### Added
- `academic-research-lite` skill: 7-stage single-agent research workflow (scope, routing, gather, verify, synthesize, draft, self-review).
- Fallback-chain source routing, access ledger, verification levels.
- Tight-budget, draft-review, and quick-answer modes.
- `scripts/build-zip.sh` for claude.ai upload ZIP.
- Manual test prompts in `tests/test-prompts.md`.
