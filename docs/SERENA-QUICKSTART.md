# Serena MCP Quickstart Guide

A practical guide to using Serena MCP with Claude Code and Claude Desktop.

## What is Serena?

Serena is an MCP (Model Context Protocol) server that provides:
- **Persistent memories** - Store project knowledge across sessions
- **LSP integration** - Symbol-level code understanding (30+ languages)
- **Semantic operations** - Find references, go to definition, smart refactoring
- **Token efficiency** - Load context on-demand instead of every conversation

## Installation

### Quick Install
```bash
# Run the install script
~/dev/saga-ai-context/claude/serina/install-serena.sh

# Or manually:
curl -LsSf https://astral.sh/uv/install.sh | sh
export PATH="$HOME/.local/bin:$PATH"
```

### Prerequisites
- Python 3.11+
- uv/uvx (installed by script)

## Project Setup

### 1. Initialize Serena in Your Project
```bash
cd /path/to/your/project

# Create Serena configuration
uvx --from git+https://github.com/oraios/serena serena project create --language typescript

# This creates:
# .serena/
# └── project.yml
```

### 2. Create Memories Directory
```bash
mkdir -p .serena/memories
```

### 3. Copy Shared Memories (Optional)
```bash
# Copy shared memories from saga-ai-context
cp ~/dev/saga-ai-context/memories/*.md .serena/memories/
```

### 4. Create Project-Specific Memories
Create markdown files in `.serena/memories/` for project-specific knowledge:

```bash
# Recommended memories
touch .serena/memories/project_overview.md
touch .serena/memories/code_style.md
touch .serena/memories/testing_conventions.md
```

## Using Serena with Claude Code

### Automatic Detection
Claude Code automatically detects `.serena/` directories and provides Serena tools.

### Available Tools
When Serena is configured, you have access to:

| Tool | Purpose |
|------|---------|
| `read_memory` | Load a specific memory file |
| `list_memories` | See all available memories |
| `create_memory` | Create a new memory |
| `update_memory` | Update an existing memory |
| `find_symbol` | Find symbol definitions |
| `find_references` | Find all references to a symbol |
| `get_hover_info` | Get type/documentation info |

### Reading Memories
```
# In conversation with Claude Code
"Read the testing_conventions memory"

# Claude will use: read_memory("testing_conventions")
```

### Creating Memories
```
# Ask Claude to remember something
"Create a memory about our API authentication patterns"

# Claude will use: create_memory("api_auth_patterns", content)
```

## Using Serena with Claude Desktop

### Configure MCP Settings

Edit `~/.config/claude-desktop/mcp.json` (Linux) or equivalent:

```json
{
  "mcpServers": {
    "serena": {
      "command": "uvx",
      "args": [
        "--from", "git+https://github.com/oraios/serena",
        "serena", "mcp"
      ],
      "cwd": "/path/to/your/project"
    }
  }
}
```

### Multiple Projects
Configure separate servers for each project:

```json
{
  "mcpServers": {
    "serena-coach": {
      "command": "uvx",
      "args": ["--from", "git+https://github.com/oraios/serena", "serena", "mcp"],
      "cwd": "/home/user/dev/coach"
    },
    "serena-soa": {
      "command": "uvx",
      "args": ["--from", "git+https://github.com/oraios/serena", "serena", "mcp"],
      "cwd": "/home/user/dev/soa"
    }
  }
}
```

## Memory Best Practices

### Memory Naming Conventions
| Memory Name | Purpose |
|-------------|---------|
| `project_overview.md` | Tech stack, architecture |
| `code_style.md` | Naming, formatting conventions |
| `testing_conventions.md` | Test patterns, TDD workflow |
| `task_completion_checklist.md` | Verification steps |

### Memory Structure Template
```markdown
# [Memory Title]

## Overview
[Brief description]

## Patterns

### [Pattern Name]
**Context:** [When to use]

**Implementation:**
\`\`\`typescript
// Example code
\`\`\`

**Reasoning:** [Why this pattern]

## Anti-Patterns
- [What NOT to do]

## Related Memories
- `other_memory.md` - [Description]
```

### Shared vs Project-Specific

**Shared Memories** (copy to all projects):
- `typescript_conventions.md`
- `inversify_patterns.md`
- `vitest_testing.md`
- `turborepo_commands.md`

**Project-Specific Memories**:
- `project_overview.md`
- Database patterns (MongoDB vs Prisma)
- API patterns (GraphQL vs REST)

## Tips for Claude Code

### 1. Prompt Claude to Read Memories
Start sessions by asking Claude to read relevant memories:
```
"Please read the project_overview and testing_conventions memories before we start"
```

### 2. Use Memories for Complex Tasks
```
"Using the graphql_patterns memory, help me create a new resolver for the users domain"
```

### 3. Update Memories When Patterns Change
```
"We've decided to use DataLoaders for all GraphQL field resolvers. Update the graphql_patterns memory to reflect this"
```

### 4. Create Session Summaries
At the end of complex sessions:
```
"Create a memory summarizing what we accomplished today and any decisions we made"
```

### 5. Reference Specific Sections
```
"According to the testing_conventions memory, what's our pattern for mocking repositories?"
```

## Troubleshooting

### Serena Not Detected
1. Ensure `.serena/project.yml` exists
2. Check Python 3.11+ is installed
3. Verify uvx is in PATH: `which uvx`

### Memory Not Found
1. Check file exists: `ls .serena/memories/`
2. Verify file extension is `.md`
3. Check file permissions

### MCP Connection Issues (Claude Desktop)
1. Verify `cwd` path in mcp.json is correct
2. Check uvx works: `uvx --version`
3. Test Serena directly: `uvx --from git+https://github.com/oraios/serena serena --help`

## Resources

- [Serena GitHub](https://github.com/oraios/serena)
- [MCP Protocol](https://modelcontextprotocol.io/)
- [Shared Memories Registry](~/dev/saga-ai-context/SHARED-MEMORIES-REGISTRY.md)
