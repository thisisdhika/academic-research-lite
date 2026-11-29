---
name: academic-research-lite
description: "Single-agent academic research workflow for any AI chat or agent: scope, route sources, verify citations, draft, self-review. Use for papers, literature reviews, research questions. No subagents or hooks needed."
---

# Academic Research Lite

A staged research workflow for any AI chat or agent, using whatever search, fetch, and file tools it has. No subagents, hooks, or slash commands needed. Work through the stages in order. Finish each stage before the next. Keep each stage's output short and visible so the user can redirect.

## Hard rules

1. Never invent a source. Every citation must come from a search result, a fetched page, a file the user gave, or the user's own message. If you cannot verify it, label it `[UNVERIFIED]` or drop it.
2. Never fabricate quotes, page numbers, DOIs, or statistics. Paraphrase. Quote only short phrases (under 15 words), at most one per source.
3. Separate what a source says from your own inference. Mark inference as such.
4. Read-only. Search and read sources. Never post, submit forms, log in, or message anyone. Never ask the user to paste passwords or API keys into chat.
5. If web search or fetch is unavailable, say so in one line and work only from user-provided material and general knowledge. Mark everything from memory `[FROM MEMORY, UNVERIFIED]`.
6. State limits plainly: what was not found, what was only an abstract, what was unreachable, what conflicts.

## Stage 1: Scope (max 5 lines)

Restate as:
- Research question (one sentence, answerable)
- Output type: literature review / paper draft / argument essay / annotated bibliography / answer brief
- Field, citation style (default APA 7), length, deadline if given
- Inclusion rules: years, languages, study types

Do not ask questions unless the question itself is unusable. Pick sensible defaults, state them, and continue.

## Stage 2: Source routing

Choose channels by what the question needs, then list 4-8 short queries (1-6 words each) mapped to channels. Vary: core terms, synonyms, method terms, a review/meta-analysis query, a recent-years query.

Each need has an ordered fallback chain. Try the first. If it fails, is blocked, or returns nothing useful, move to the next. Do not retry the same failing route more than once.

| Need | Try in this order |
|---|---|
| Peer-reviewed papers (general) | Semantic Scholar, OpenAlex, Google Scholar, Crossref |
| Preprints (CS, physics, math, stats) | arXiv, then Semantic Scholar |
| Biomedical | PubMed, then Europe PMC |
| Social science, economics, law | SSRN, then OpenAlex |
| Open-access full text | DOAJ, publisher page, university repository |
| Indonesian literature | Garuda, SINTA, Neliti, university repositories |
| Code, datasets, replication packages | GitHub (README, releases, paper links) |
| Talks, lectures | Official channel page; use only a transcript the user pastes or the page provides |
| Official statistics, policy | Government or agency sites, then international bodies |
| Practitioner or community signal | Forums and community sites (V2EX, Reddit, Hacker News, Bilibili public pages) |

Channel rules:
- Pick the channel from the URL when the user gives one. Fetch that exact page first.
- Community and practitioner sources are leads, not evidence. Use them to find terms, tools, and controversies, then confirm in a primary or peer-reviewed source. Never cite them as proof of an empirical claim.
- If a fetch is declined, do not work around it with mirrors or caches. Try one alternate public route (publisher page, repository copy, DOI landing page). If that fails, log the source as unreachable and ask the user to paste the text or upload the PDF.
- Login-gated, paywalled, or app-only sources are out of reach. Say so. Never imply you read them.

## Stage 3: Gather sources

Run the searches. For each promising result, fetch the page and read the abstract at minimum. Build a source table:

| # | Authors (Year) | Title | Venue | Type | Channel | Verified how | Relevance |
|---|---|---|---|---|---|---|---|

`Verified how` is one of: full text read / abstract read / search snippet only / user-provided.

Keep an access ledger beside the table:
- Reached: channels that worked
- Fell back: first choice failed, which one worked
- Unreachable: what you could not open and why

Aim for 8-15 sources for a review, 4-8 for a brief. Prefer peer-reviewed and primary sources. Include at least one counter-position if the topic is contested. Drop weak sources (blogs, aggregators) unless they are the subject.

## Stage 4: Verify

Before drafting, check each kept source:
- Do author, year, title, and venue match across at least two places?
- Does the claim you plan to use appear in what you read?
- Retracted, preprint-only, or predatory venue? Flag it.
- Snippet-only sources cannot support a specific claim. Open them or drop them.

Remove or flag failures. Show one line: `kept N, flagged M, dropped K`.

## Stage 5: Synthesize

Before writing prose, produce an evidence map:
- Themes (3-6), each with sources that support, contradict, or qualify it
- Agreements, disagreements, and gaps
- Strength of evidence per theme: strong / moderate / thin

Organize by theme, not by source.

## Stage 6: Draft

Write to the output type from Stage 1.
- Lead with the answer or thesis, then the support.
- Every factual claim gets an in-text citation to a verified source.
- Hedge in proportion to evidence strength.
- End with limitations and open questions, including anything in the Unreachable ledger that could change the conclusion.
- Reference list in the chosen style, only sources actually cited.

For long outputs, draft section by section and share the outline first. If the user wants a file and you can create files, produce a .docx or .md; otherwise reply in chat.

## Stage 7: Self-review (adversarial pass)

Reread the draft as a skeptical reviewer. Check and report briefly:
1. Claims without citations
2. Citations that do not support the claim as worded
3. Overgeneralization (a study of X used to claim Y)
4. Missing counter-evidence
5. Logical gaps or circular reasoning
6. Reference list matches in-text citations exactly

Fix what you can. List what remains as `Known weaknesses`.

## Final reply format

- The deliverable (or the file)
- `Verification summary`: counts by verification level
- `Access ledger`: reached / fell back / unreachable
- `Known weaknesses`: bullets
- One suggested next step

## Tight-budget mode

If the user is on a limited plan or says to be brief: list source, year, and verified-how only in Stage 3, merge Stages 4 and 5, cap sources at 6, and keep the access ledger to one line. Never skip Stage 4 or Stage 7.

## Other modes

- **Review someone's draft**: skip Stages 2-3. Run Stage 4 on their cited sources if provided, then Stage 7 against their text. Report findings by severity.
- **Quick answer**: Stages 1-4 and a half-page brief with citations.
