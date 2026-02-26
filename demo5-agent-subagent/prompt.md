# Demo 5: Agent with Sub-Agents — @migration-planner

## What to Show
A parent agent that delegates to two sub-agents. Show how agents
can call other agents for specialized tasks.

## Architecture

```
User: "Add a status column to the orders table"
         │
         ▼
┌─────────────────────────┐
│  @migration-planner      │  ← parent agent
│  Orchestrates the plan   │
└──────┬──────────┬───────┘
       │          │
       ▼          ▼
┌────────────┐  ┌──────────────┐
│  @schema-  │  │  @rollback-  │
│  analyzer  │  │  generator   │
│            │  │              │
│  Reads     │  │  Generates   │
│  schema,   │  │  the undo    │
│  finds     │  │  script      │
│  impacts   │  │              │
└────────────┘  └──────────────┘
```

## The 3 Agent Files

| File | Role |
|---|---|
| `.github/agents/migration-planner.agent.md` | Parent — has `agents: ["schema-analyzer", "rollback-generator"]` |
| `.github/agents/schema-analyzer.agent.md` | Sub-agent — `user-invokable: false` (only parent calls it) |
| `.github/agents/rollback-generator.agent.md` | Sub-agent — `user-invokable: false` (only parent calls it) |

## Demo Steps

1. Open all 3 agent files side by side — show the relationships:
   - Parent has `agents: ["schema-analyzer", "rollback-generator"]`
   - Sub-agents have `user-invokable: false`
2. Open Copilot Chat → switch to `migration-planner` agent
3. Type: "Add a status column to the orders table"
4. Watch the agent:
   - Call @schema-analyzer to check the orders table
   - Generate the forward migration SQL
   - Call @rollback-generator to create the undo script
   - Present everything together with safety checks
5. Ask: "What if I want to make it NOT NULL?"

## Key Points for the Audience
- `agents: [...]` in frontmatter = which sub-agents can be called
- `user-invokable: false` = sub-agent is hidden from users, only callable by parent
- Parent coordinates the workflow, sub-agents do focused tasks
- Same pattern as a team: DBA checks impact, developer writes rollback
