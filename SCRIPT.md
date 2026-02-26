# GitHub Copilot Showcase — Full Script (30 min)

---

## Demo 0: Intro — Copilot Makes the Opening Slide (3 min)

### Setup
- Open VS Code with this repo
- Have Copilot Chat panel open on the right

### Script

**SAY:** "Before we start, let me show you what Copilot can do. I'm going to
ask it to build our opening slide."

**DO:** In Copilot Chat, type:

```
Create a single-page HTML file with embedded CSS for a presentation slide.
Title: "GitHub Copilot Showcase"
Subtitle: "Your AI Pair Programmer"
Include these 5 bullets:
- Write SQL from plain English
- Scaffold tools and scripts in seconds
- Debug code by asking what's wrong
- Build custom agents for your team
- Orchestrate agents with sub-agents
Dark gradient background, large centered text, subtle animations, modern look.
```

**DO:** When Copilot generates the file, open it in the browser with Live Preview.

**SAY:** "That took about 10 seconds. No Googling CSS gradients, no fiddling
with animations. Let's see what else it can do."

> **BACKUP:** If Copilot is slow, open `demo0-intro/index.html` directly.

---

## Demo 1: SQL with Fake Metadata (6 min)

### Setup
- Open `demo1-sql-metadata/metadata.sql`

### Script

**SAY:** "Let's say you're starting a new project and you need a database.
You've sketched out the schema as comments — just table names, columns, and
types. No actual SQL yet. Watch what happens when I give this to Copilot."

**DO:** Open Copilot Chat, attach `metadata.sql`, and type:

```
Based on this metadata, create all the tables with proper constraints and foreign keys
```

**PAUSE:** Let the audience see Copilot writing CREATE TABLEs with PKs, FKs,
CHECK constraints — all inferred from the comments.

**SAY:** "It understood the relationships. categories is referenced by products,
products is referenced by inventory and price_history. All the foreign keys
are correct."

**DO:** Next prompt:

```
Now insert 10 realistic products across 5 categories with suppliers and inventory
```

**SAY:** "Look at the data — real product names, realistic prices, SKUs that
follow a pattern. And it respects the foreign keys — no orphaned records."

**DO:** Now the wow moment. Type:

```
Find products that recently had price drops and are also low in stock
```

**PAUSE:** Let the audience see the JOINs, WHERE clauses, and calculated
fields Copilot generates.

**SAY:** "Three tables joined, percentage calculations, proper filtering —
all from one sentence. This is what I use Copilot for most. You describe
what you want, it writes the SQL."

> **BACKUP:** All generated SQL is in `01_create_tables.sql`, `02_seed_data.sql`, `03_queries.sql`

---

## Demo 2: Create a Tool (6 min)

### Setup
- Open `demo2-create-tool/config_v1.json` and `config_v2.json` side by side

### Script

**SAY:** "Now let's say you need a quick utility. Instead of searching Stack
Overflow or npm, just ask Copilot."

**DO:** In Copilot Chat, type:

```
Create a Python script called json_diff.py that compares two JSON config files
and shows what changed: added fields, removed fields, and modified values.
Use colored terminal output. No external dependencies. Support nested objects.
```

**PAUSE:** Let Copilot generate the full script.

**SAY:** "Complete script, handles nested objects, colored output — zero
dependencies. Let's test it."

**DO:** Open the terminal and run:

```bash
python demo2-create-tool/json_diff.py demo2-create-tool/config_v1.json demo2-create-tool/config_v2.json
```

**SAY:** "Green for added, red for removed, yellow for changed. Working tool
in under a minute."

**DO:** (Optional follow-up) In Copilot Chat:

```
Add a --summary flag that just shows counts instead of the full diff
```

**SAY:** "And just like that, you iterate. Describe what you want, Copilot
builds it. You refine with follow-ups."

> **BACKUP:** Pre-built script at `demo2-create-tool/json_diff.py`

---

## Demo 3: Code Debugging (5 min)

### Setup
- Open `demo3-debugging/buggy_pipeline.py`

### Script

**SAY:** "Alright, now the painful part of development — debugging. I have a
data pipeline that fetches from an API, processes results, and saves them.
It has 3 bugs. Let's see if Copilot can find them."

**DO:** Run the script first to show the problem:

```bash
python demo3-debugging/buggy_pipeline.py
```

**SAY:** "Look — it fetched items but processed zero. Something is silently
eating our data. Let's ask Copilot."

**DO:** Select the `process` function (lines 55-66), open Copilot Chat, and type:

```
Why is this function returning an empty list? Find the bug.
```

**PAUSE:** Copilot will identify Bug #3 — the field is `"cost"` not `"price"`,
and the bare `except: pass` hides the KeyError.

**SAY:** "Bare except pass — the classic silent killer. Copilot found it
instantly. It even tells us the correct field name."

**DO:** Now select the `fetch_all_sequential` function (lines 40-50) and ask:

```
This sometimes returns fewer results than expected. Why?
```

**PAUSE:** Copilot identifies Bug #2 — starts at page 0 (API is 1-indexed)
and uses `<` instead of `<=`.

**SAY:** "Off-by-one error. Starts at page 0 but the API expects page 1,
and it skips the last page. Two bugs Copilot found in seconds that could
take you an hour staring at the code."

**DO:** (Optional) Ask about Bug #1:

```
What happens if one of the concurrent API calls fails?
```

> **BACKUP:** Fixed version at `demo3-debugging/buggy_pipeline_fixed.py`

---

## Demo 4: Single Agent — @db-health (5 min)

### Setup
- Open `.github/agents/db-health.agent.md`

### Script

**SAY:** "Now let's talk about custom agents. You can create your own
Copilot agents — specialists that know your tools and workflows. It's
just a markdown file."

**DO:** Walk through the file:

**SAY:** "Three parts. First, the YAML frontmatter:"
- Point to `name: db-health` → "This is how users select it"
- Point to `description:` → "Copilot reads this to know when to suggest it"
- Point to `tools: ["read", "search", "execute"]` → "What the agent can do"

**SAY:** "Then the markdown body — this is the system prompt. You write it
like instructions for a teammate:"
- Point to "What You Check" → "The four things it looks for"
- Point to "Example Output Format" → "You can specify exactly how it reports"
- Point to "Boundaries" → "Always do / Ask first / Never do"

**SAY:** "That's it. Commit this file to `.github/agents/` and the agent
appears in Copilot Chat."

**DO:** Open Copilot Chat, switch to `db-health` agent from the dropdown, type:

```
Check the health of our ecommerce database
```

**PAUSE:** The agent reads the SQL files and reports findings.

**DO:** Follow-up:

```
Which issue should I fix first?
```

**SAY:** "Your team can create agents for anything — code review, security
scanning, deployment checks, documentation. Just a markdown file."

---

## Demo 5: Agent with Sub-Agents — @migration-planner (5 min)

### Setup
- Open all 3 agent files:
  - `.github/agents/migration-planner.agent.md`
  - `.github/agents/schema-analyzer.agent.md`
  - `.github/agents/rollback-generator.agent.md`

### Script

**SAY:** "What if one agent isn't enough? You can have agents call other
agents — just like a team. Here's a migration planner that coordinates
two specialists."

**DO:** Show the architecture (draw on whiteboard or show the diagram from
`demo5-agent-subagent/prompt.md`):

```
@migration-planner (parent)
    ├── calls @schema-analyzer (checks impact)
    └── calls @rollback-generator (creates undo script)
```

**DO:** Walk through the parent agent file:
- Point to `agents: ["schema-analyzer", "rollback-generator"]` →
  "This is what lets it call sub-agents"

**DO:** Briefly show one sub-agent file:
- Point to `user-invokable: false` →
  "Users can't select this directly — only the parent can call it"

**SAY:** "The parent orchestrates. Step 1: call schema-analyzer to check
impacts. Step 2: generate the migration. Step 3: call rollback-generator
for the undo script. Step 4: safety checks."

**DO:** Open Copilot Chat, switch to `migration-planner` agent, type:

```
Add a status column to the orders table
```

**PAUSE:** Watch it produce the full plan — impact analysis, forward
migration SQL, rollback script, and safety warnings.

**SAY:** "One prompt. Schema analysis, forward migration, rollback script,
safety checks — all coordinated by agents calling agents. This is where
Copilot really scales for your team."

---

## Wrap-Up (30 sec)

**SAY:** "To recap what we covered in 30 minutes:

1. SQL from plain English — describe what you want, Copilot writes it
2. Tool creation — go from idea to working script in under a minute
3. Debugging — Copilot reads the code and finds bugs faster than you can
4. Custom agents — a markdown file that turns Copilot into a specialist
5. Agent orchestration — agents calling agents, like a team

All of this is available right now in VS Code. Start with the basics —
ask Copilot for SQL or a quick script. Once you're comfortable, try
building an agent for something your team does every week.

Any questions?"
