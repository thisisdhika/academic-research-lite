# academic-research-lite

## What it is

An academic research skill for AI assistants: scope the question, route sources, verify citations, synthesize, draft, and self-review. One plain `SKILL.md` file, usable as an installed skill (where supported) or as an attached prompt in any chat, including free plans. No subagents, hooks, API keys, or dependencies.

## Quick start (any chat that can open links)

Copy, edit the last line, send:

```
Read https://raw.githubusercontent.com/thisisdhika/academic-research-lite/main/academic-research-lite/SKILL.md
I want you to follow that workflow for my request below.
Request: <your topic>
```

Bahasa Indonesia:

```
Baca https://raw.githubusercontent.com/thisisdhika/academic-research-lite/main/academic-research-lite/SKILL.md
Saya minta kamu mengikuti alur kerja di file itu untuk permintaan saya di bawah.
Permintaan: riset skripsi tentang <topik>
```

This applies to the current chat only. Sending just the repo link may not work: assistants can rightly ignore instructions found on a web page. If the chat cannot open the link or declines, attach `SKILL.md` instead.

## Install

Pick your assistant. Menus and plan limits change; check the vendor's help pages.

### Any AI agent (coding agents, CLIs, IDE assistants)

- **Supports `SKILL.md` skills:** copy the `academic-research-lite/` folder into that agent's skills directory (see its docs for the path).
- **No skills support:** save `SKILL.md` in your project and tell the agent: "Read academic-research-lite/SKILL.md and follow it for this request: ...". For repeated use, add that line to the agent's instructions file (e.g. `AGENTS.md`), limited to research requests.

### ChatGPT, or any chat without Skills

Same file works as a plain prompt.

1. Download [`SKILL.md`](academic-research-lite/SKILL.md) (raw).
2. Start a new chat, attach `SKILL.md` (or paste its contents), then add: "Follow this workflow for my request: ..."
3. Turn on web search in the chat if available; without it, output is marked `[FROM MEMORY, UNVERIFIED]`.

Re-attach per chat (or put it in a Project's files if your plan has Projects). Custom instructions are too short for the full file.

### Claude (web: Free, Pro, Max)

1. Settings > Capabilities: turn on **Code execution and file creation**.
2. Download `academic-research-lite.zip` from [Releases](../../releases/latest).
3. Customize > Skills > **+** > upload the ZIP.
4. Toggle the skill on.

### Claude Code

```sh
mkdir -p ~/.claude/skills/academic-research-lite && curl -fsSL https://raw.githubusercontent.com/thisisdhika/academic-research-lite/main/academic-research-lite/SKILL.md -o ~/.claude/skills/academic-research-lite/SKILL.md
```

### Gemini

Gemini Skills accept the same file. Requires age 18+ and a signed-in account ([Google help](https://support.google.com/gemini/answer/17094296)). Steps are for the web app:

1. Download `academic-research-lite.zip` or `SKILL.md` from [Releases](../../releases/latest).
2. Go to gemini.google.com > **Customize** in the sidebar (or **More** first) > **Skills**.
3. **Create** > **Upload**, select the file, **Open**, then **Upload**.
4. Review, then **Create**. Keep the skill turned on.

Use: type `/` (or `@`) in a chat and select the skill, or just ask; active skills are used when relevant.

Google's page does not say which plans include Skills. Third-party guides say free personal accounts do; work/school availability is reported inconsistently. Gems are being replaced by Skills, so don't set this up as a Gem.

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
- **Skills section missing**: on Claude, enable Code execution and file creation. Otherwise attach `SKILL.md` to the chat.

## Build

```sh
scripts/build-zip.sh   # -> dist/academic-research-lite.zip
```

## Credits

- [Agent Reach](https://github.com/Panniantong/agent-reach) (MIT): ideas for ordered fallback chains, read-only rules, reporting unreachable sources.
- [academic-research-skills](https://github.com/imbad0202/academic-research-skills): a fuller agent-based project; this is a lightweight chat alternative.

No code or text was copied from either project.

## License

MIT. See [LICENSE](LICENSE).
