# CLAUDE.md

This file provides guidance for AI assistants working in this repository.

## Repository Overview

**awesome-claude-skills** is a curated collection of practical Claude Skills — modular, self-contained packages that extend Claude's capabilities with specialized knowledge, workflows, and tool integrations. Skills work across Claude.ai, Claude Code, and the Claude API.

The repository is maintained by Composio and the open-source community. It is **not** a runtime application — there is no build system, CI pipeline, or package manager at the root level. Each skill is self-contained.

## Repository Structure

```
awesome-claude-skills/
├── README.md                    # Skill catalog organized by category
├── CONTRIBUTING.md              # Contribution guidelines
├── template-skill/              # Minimal skill template (baseline example)
├── skill-creator/               # Toolkit for creating new skills (scripts + guide)
├── composio-skills/             # ~830 auto-generated Composio/Rube MCP app skills
├── connect/                     # Docs for connecting Claude to external apps
├── connect-apps/                # Connect-apps skill
├── connect-apps-plugin/         # Plugin for Claude to integrate with 500+ apps
├── document-skills/             # Document processing (docx, pdf, pptx, xlsx subdirs)
└── <skill-name>/                # ~25 individual curated skills
```

### Skill Categories (in README.md)

- Document Processing
- Development & Code Tools
- Data & Analysis
- Business & Marketing
- Communication & Writing
- Creative & Media
- Productivity & Organization
- Collaboration & Project Management
- Security & Systems
- App Automation via Composio

## Skill Anatomy

Every skill is a directory containing at minimum a `SKILL.md` file:

```
skill-name/
├── SKILL.md          # REQUIRED — metadata + instructions
├── LICENSE.txt       # Optional — license terms
├── scripts/          # Optional — executable Python/Bash for deterministic tasks
├── references/       # Optional — docs loaded into context as needed
└── assets/           # Optional — output-only files (templates, fonts, images)
```

### SKILL.md Format

```markdown
---
name: skill-name
description: What the skill does and when Claude should use it.
---

# Instructions go here
```

**Required YAML frontmatter fields:**
- `name` — hyphen-case, lowercase, max 40 characters, must match directory name
- `description` — describes WHEN to use (not just WHAT it does); use third-person phrasing

**Optional frontmatter fields:**
- `license` — license info or reference to LICENSE.txt
- `requires` — dependency declarations (e.g., `mcp: [rube]` for Composio skills)

### Resource Types

| Directory | Purpose | Loaded into context? |
|-----------|---------|---------------------|
| `scripts/` | Executable code for deterministic, repeated tasks | Executed directly; read only when patching needed |
| `references/` | Documentation Claude reads while working | Yes, on demand |
| `assets/` | Files used in output (templates, fonts, boilerplate) | No — copied/modified, not read |

### Progressive Disclosure (Three-Level Loading)

1. **Metadata** (name + description) — always in context (~100 words)
2. **SKILL.md body** — loaded when skill triggers (<5k words)
3. **Bundled resources** — loaded as needed by Claude (unlimited)

## Composio Skills (`composio-skills/`)

This directory contains ~830 auto-generated skills for SaaS app automation. Each follows an identical pattern:

- Single `SKILL.md` per directory
- All require `mcp: [rube]` (Composio's Rube MCP server)
- All use the same three tools: `RUBE_SEARCH_TOOLS`, `RUBE_MANAGE_CONNECTIONS`, `RUBE_MULTI_EXECUTE_TOOL`
- All follow the same workflow: discover tools, check connection, execute

These are distinct from the ~25 hand-curated skills at the root level.

## Key Conventions

### Naming

- Skill directory names: **lowercase, hyphen-separated** (e.g., `lead-research-assistant`)
- Skill `name` field must match the directory name exactly

### Writing Style (for SKILL.md content)

- **Imperative/infinitive form**: "To accomplish X, do Y" (not "You should do X")
- **Third-person** for descriptions: "This skill should be used when..." (not "Use this skill when...")
- **No second person**: Avoid "you" / "your"
- **Objective, instructional tone** throughout

### README Listing Format

Skills are listed in the README in alphabetical order within their category:

```markdown
- [Skill Name](./skill-name/) - One-sentence description. *By [@author](link)* or *Inspired by: source*
```

No emojis. Consistent punctuation. Period at end of description.

### Attribution

When a skill is based on someone's workflow or process, include attribution:

```markdown
**Inspired by:** [Person Name]'s workflow
```

## Creating a New Skill

1. Use the `skill-creator/` toolkit — run `skill-creator/scripts/init_skill.py <skill-name> --path <output-dir>`
2. Or copy `template-skill/` and rename it
3. Edit the `SKILL.md` with proper frontmatter and instructions
4. Add `scripts/`, `references/`, or `assets/` directories as needed
5. Validate with `skill-creator/scripts/quick_validate.py`
6. Package with `skill-creator/scripts/package_skill.py`
7. Update `README.md` with an entry in the appropriate category

## Contributing (PR Process)

1. Fork the repository
2. Create a branch: `git checkout -b add-skill-name`
3. Add the skill directory with SKILL.md
4. Update README.md in the appropriate category (alphabetical order)
5. Commit: `git commit -m "Add [Skill Name] skill"`
6. Open a Pull Request titled "Add [Skill Name] skill"

### PR Requirements

All skills must:
1. Solve a real problem (not hypothetical)
2. Be well-documented with clear instructions and examples
3. Be accessible to non-technical users when possible
4. Include practical examples
5. Be tested across Claude platforms
6. Confirm before destructive operations
7. Be portable across Claude platforms when applicable

## Common Patterns Across Skills

### Simple task-based skills (e.g., `image-enhancer`)
- "When to Use" section, numbered capabilities, usage examples

### Workflow-based skills (e.g., `canvas-design`, `mcp-builder`)
- Multi-step processes, architectural guidance, reference documentation

### Reference-based skills (e.g., `internal-comms`, `theme-factory`)
- Templates or reference files that Claude selects from and applies

### Process-based skills (e.g., `skill-creator`)
- Step-by-step methodology with iteration guidance

## Important Notes

- This is a **collection repository**, not a runtime project — no global build, test, or lint commands
- Individual skills may have their own `requirements.txt` (e.g., `slack-gif-creator`)
- The `document-skills/` directory has subdirectories per format (docx, pdf, pptx, xlsx), each with its own scripts and references
- When modifying existing skills, preserve the established writing style and structure
- Do not add emojis to any files
- Do not create unnecessary files — skills should be minimal and purposeful
