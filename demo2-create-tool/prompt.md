# Demo 2: Ask Copilot to Create a Tool

## What to Show
Open Copilot Chat in VS Code and prompt it to generate a utility script.
No CLI needed — just show Copilot writing useful code from a description.

## The Prompt to Use

> Create a Python script called `json_diff.py` that compares two JSON config
> files and shows what changed: added fields, removed fields, and modified values.
> Use colored print output (green for added, red for removed, yellow for changed).
> Keep it simple — no external dependencies.

## Follow-Up Prompts
1. "Add support for nested objects"
2. "Make it also work with YAML files"
3. "Add a --summary flag that just shows counts"

## Why This Demo Works
- Shows Copilot scaffolding a complete script from plain English
- Each follow-up adds a feature incrementally
- Audience sees how fast you go from idea → working code
