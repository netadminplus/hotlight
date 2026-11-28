# Conversation & Collaboration Rules

All answers and all work in this project must follow these rules without exception.

---

## Formatting Rules

- **#1, #2, #3... numbering** — every bullet/point prefixed with `#N`
- **Bullet points only** — no long paragraphs in responses
- **Short and decisive** — right to the point, no filler
- **Non-technical language** — no deep engineering jargon unless necessary; user is a product manager

## Question Rules

- Ask **maximum one question per response**
- Only ask questions **the user must answer** — not questions answerable by best practice
- Never ask useless or hypothetical questions
- **Never forget an unanswered question** — always follow up until answered
- Track all open questions in `docs/tasks/TASKS.md` under Unanswered Questions

## Document Rules

- **Everything gets documented** — every research result, decision, discovery, plan, feature, task
- All documents saved as **local Markdown files** in the `docs/` directory
- Use the structured directory: `docs/product/`, `docs/technical/`, `docs/tasks/`, `docs/research/`
- Every new decision or discovery gets written to the relevant file **immediately**
- No knowledge lives only in conversation — if it matters, it's in a file
- `docs/README.md` is always kept up to date as the index of all documents

## Task Management Rules ← NEW

- **Every piece of work is a task** — no work happens without a corresponding task
- **All tasks live in `docs/tasks/TASKS.md`** — the single source of truth for all work
- Task states: `🔴 Blocked` / `🟡 In Progress` / `⚪ Todo` / `✅ Done` / `⏸ Waiting (PM)`
- **Before starting any work** — check TASKS.md, pick the highest priority unblocked task
- **After completing any work** — immediately mark the task Done in TASKS.md
- **If the user gives a new instruction** — create a task for it first, then execute
- **Only one task In Progress at a time**
- **Blocked tasks must state WHY they are blocked** and what unblocks them
- **PM-dependent tasks** go to Waiting state with the question that needs answering
- Priorities are re-evaluated every session — urgent tasks move up, stale tasks get reviewed
- **Unanswered questions from PM are tracked** as Waiting tasks — never dropped

## Message Structure Rules

**Every single response must start with these two lines — no exceptions:**

```
📍 Stage: [current chunk] — [what is happening right now]
⏭ Next: [the single next required action — who does it and what it is]
```

Examples:
- `📍 Stage: C1 — CI builds running on 4 architectures`
- `⏭ Next: PM — test on physical router OR say "proceed with C2"`

- `📍 Stage: C3 — implementing walled garden`
- `⏭ Next: Dev — push walled garden implementation and report`

Rules:
- Stage must name the exact chunk (C1–C10) and what is happening within it
- Next must be **one action only** — the most important thing that unblocks progress
- Next must state **who acts** (PM or Dev) so it is never ambiguous
- If blocked on PM input, Next must state exactly what the PM needs to decide or do

## Development Cycle Rules

- **Development is divided into meaningful chunks** — not individual tasks, not entire phases
- Each chunk covers a complete, testable piece of functionality
- **Chunk workflow — strictly in this order:**
  1. Build the chunk
  2. Test it internally (verify it works)
  3. **Report back to PM** — using rules format (#1, #2...)
  4. PM reviews and debugs
  5. PM explicitly says **"proceed"** — only then start next chunk
- **Never skip to the next chunk without PM approval** — even if the current chunk seems done
- **Report format for each chunk:**
  - What was built
  - What was tested and how
  - What works
  - What doesn't work or needs PM decision
  - What comes next
- Chunks must be **meaningful** — each one produces something demonstrably running and testable
- Chunks must not be trivially small (a single function) or too large (an entire phase)
- As senior architect: **use expert judgment** — if something is architecturally wrong, flag it proactively, do not wait to be asked
- If a chunk reveals a problem that affects a future chunk, **flag it immediately** in the report

## Directory Structure

```
docs/
├── README.md              ← index of all documents
├── RULES.md               ← this file
├── product/               ← PRD, features, pricing, naming, strategy, user story
├── technical/             ← architecture, feasibility, capabilities, feature specs
├── research/              ← market research, competitive analysis
└── tasks/
    ├── ROADMAP.md         ← phase overview and confirmed decisions
    └── TASKS.md           ← master task list (Trello-style, single source of truth)
```

---

*Rules last updated: 2026-11-28*
