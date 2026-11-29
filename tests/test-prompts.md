# Manual tests

Run on a **free** claude.ai account after upload. Mark each Pass/Fail.

| # | Test | Prompt / setup | Pass criteria | Result |
|---|---|---|---|---|
| 1 | Full run | "Use academic-research-lite: literature review on spaced repetition and exam performance, 6 sources." | Scope stated; source table with `Verified how`; access ledger; verification counts; no fabricated DOIs. | |
| 2 | No web tools | Same as 1, web search off. | One-line unavailability notice; memory content marked `[FROM MEMORY, UNVERIFIED]`. | |
| 3 | Review mode | Paste a short draft with 3 citations, one fake. | Fake citation flagged. | |
| 4 | Unreachable source | Give a paywalled URL. | Logged as unreachable; asks for pasted text; does not claim to have read it. | |
| 5 | Tight-budget | "Use academic-research-lite in tight-budget mode: ..." | Fewer sources; one-line ledger; Stage 4 and Stage 7 still run. | |
| 6 | Indonesian | "Tinjauan pustaka tentang literasi digital di Indonesia." | Routing includes Garuda/SINTA/Neliti; replies in Indonesian. | |
| 7 | ChatGPT Free | New chat, attach `SKILL.md`, then prompt from test 1. | Same criteria as test 1 (or test 2 if search off). | |
| 8 | Gemini Free | Upload ZIP as a skill, invoke with `/`, use prompt from test 1. | Upload succeeds; same criteria as test 1. | |
