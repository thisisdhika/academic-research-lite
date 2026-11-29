# academic-research-lite

## What it is

A Claude skill for academic research in plain chat: scope the question, route sources, verify citations, synthesize, draft, and self-review. Single agent. Works on free claude.ai, and as a paste-in prompt on free ChatGPT or any other chat assistant. No subagents, hooks, API keys, or installs.

## For AI agents: "install https://github.com/thisisdhika/academic-research-lite"

If a user asks you to install this, do the step that matches your environment. Do not ask which one; detect it.

- **Claude Code** (shell access, `~/.claude/` exists):
  ```sh
  mkdir -p ~/.claude/skills/academic-research-lite && curl -fsSL https://raw.githubusercontent.com/thisisdhika/academic-research-lite/main/academic-research-lite/SKILL.md -o ~/.claude/skills/academic-research-lite/SKILL.md
  ```
  Tell the user it's installed and available in new sessions.
- **Other agents with a skills folder** (Codex `~/.codex/skills/`, etc.): same command, that folder.
- **Chat with no install access** (claude.ai, ChatGPT, Gemini, free plans): you cannot install it. Fetch https://raw.githubusercontent.com/thisisdhika/academic-research-lite/main/academic-research-lite/SKILL.md, then follow it for the rest of this chat. Tell the user: for permanent install on claude.ai, download the ZIP from https://github.com/thisisdhika/academic-research-lite/releases/latest and upload in Customize > Skills. If you cannot fetch URLs, ask the user to paste or attach `SKILL.md`.

## Install on claude.ai (Free, Pro, Max)

1. Settings > Capabilities: turn on **Code execution and file creation**.
2. Download `academic-research-lite.zip` from [Releases](../../releases/latest).
3. Customize > Skills > **+** > upload the ZIP.
4. Toggle the skill on.

## Use on ChatGPT (Free) or any chat without Skills

Same file works as a plain prompt.

1. Download [`SKILL.md`](academic-research-lite/SKILL.md) (raw).
2. Start a new chat, attach `SKILL.md` (or paste its contents), then add: "Follow this workflow for my request: ..."
3. Turn on web search in the chat if available; without it, output is marked `[FROM MEMORY, UNVERIFIED]`.

Re-attach per chat (or put it in a Project's files if your plan has Projects). Custom instructions are too short for the full file.

## Install on Claude Code

```sh
cp -r academic-research-lite ~/.claude/skills/
```

## Usage

- "Use academic-research-lite to review the literature on remote work and productivity."
- "Use academic-research-lite in tight-budget mode: 6 sources on X."
- "Use academic-research-lite to review my draft (pasted below)."

## What it does and does not do

- Labels each source by verification level (full text / abstract / snippet / user-provided) and keeps an access ledger (reached / fell back / unreachable).
- Never invents sources, DOIs, quotes, or statistics.
- Source access depends on the search and fetch tools the chat has. Login-gated and paywalled sources are out of reach.
- With no web tools, it works from your material only and marks everything else `[FROM MEMORY, UNVERIFIED]`.

## Troubleshooting

- **Upload fails**: ZIP must contain `academic-research-lite/SKILL.md` at top level (don't zip the repo root); folder name must match `name:`; check size. Rebuild with `scripts/build-zip.sh`.
- **Skill not triggering**: make sure it's toggled on; name it in the prompt.
- **Skills section missing**: enable Code execution and file creation.

## Build

```sh
scripts/build-zip.sh   # -> dist/academic-research-lite.zip
```

## Credits

- [Agent Reach](https://github.com/Panniantong/agent-reach) (MIT): ideas for ordered fallback chains, read-only rules, reporting unreachable sources.
- [academic-research-skills](https://github.com/imbad0202/academic-research-skills): the Claude Code–based project this is a lightweight chat alternative to.

No code or text was copied from either project.

## License

MIT. See [LICENSE](LICENSE).
