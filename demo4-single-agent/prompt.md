# Demo 4: Single Copilot Agent — @db-health

## What to Show
Open `.github/agents/db-health.agent.md` and walk through how a custom
Copilot agent is defined. Then invoke it from the agent picker in Copilot Chat.

## The Agent File
**Location:** `.github/agents/db-health.agent.md`

It's just a markdown file with:
- YAML frontmatter (name, description, tools)
- Markdown body (the system prompt / instructions)

## Demo Steps

1. Open `.github/agents/db-health.agent.md` — show the team:
   - `name: db-health` — this is how users select it
   - `description:` — Copilot uses this to know when to suggest the agent
   - `tools: ["read", "search", "execute"]` — what the agent can do
   - The markdown body — instructions for how the agent behaves
2. Open Copilot Chat → switch to the `db-health` agent from the dropdown
3. Type: "Check the health of our ecommerce database"
4. The agent reads the SQL files in demo1-sql-metadata/ and reports findings
5. Ask follow-up: "Which issue should I fix first?"

## Key Points for the Audience
- Agents are just `.agent.md` files in `.github/agents/`
- No extension to build, no CLI needed — commit and it works
- The markdown body is the system prompt — write it like instructions for a teammate
- `tools` controls what the agent can do (read files, search, run commands)
