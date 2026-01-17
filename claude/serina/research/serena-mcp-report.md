# Serena MCP Evaluation Report

## Overview

Serena is an MCP (Model Context Protocol) server that provides enhanced AI-assisted development through persistent memories, LSP integration, and semantic code understanding.

**Repository:** https://github.com/oraios/serena

---

## Key Features

### 1. Persistent Memories
- Store project knowledge in markdown files
- Organized in `.serena/memories/` directory
- Loaded on-demand to save tokens
- Survives across sessions

### 2. LSP Integration
- Symbol-level code understanding
- Find references, go to definition
- Semantic refactoring capabilities
- Supports 30+ languages via LSP

### 3. Token Efficiency
- Up to 70% reduction vs loading all context
- On-demand loading with `read_memory`
- Caches frequently accessed content

### 4. MCP Protocol
- Works with Claude Desktop and other MCP clients
- Claude Code has native integration
- Standardized tool interface

---

## Installation

### Prerequisites
- Python 3.11+
- uv package manager

### Quick Install
```bash
# Install uv
curl -LsSf https://astral.sh/uv/install.sh | sh
export PATH="$HOME/.local/bin:$PATH"

# Verify
uvx --version
```

### Project Setup
```bash
cd /path/to/project

# Initialize Serena
uvx --from git+https://github.com/oraios/serena serena project create --language typescript

# Create memories directory
mkdir -p .serena/memories
```

---

## Configuration

### Project Configuration
Created at `.serena/project.yml`:
```yaml
project_root: /path/to/project
languages:
  - typescript
```

### MCP Client Configuration (Claude Desktop)
Edit `~/.config/claude-desktop/mcp.json`:
```json
{
  "mcpServers": {
    "serena": {
      "command": "uvx",
      "args": [
        "--from", "git+https://github.com/oraios/serena",
        "serena", "mcp"
      ],
      "cwd": "/path/to/project"
    }
  }
}
```

---

## Available Tools

### Memory Tools
| Tool | Description |
|------|-------------|
| `read_memory` | Load a specific memory |
| `list_memories` | List all available memories |
| `create_memory` | Create a new memory |
| `update_memory` | Update existing memory |
| `delete_memory` | Remove a memory |

### Code Tools (LSP)
| Tool | Description |
|------|-------------|
| `find_symbol` | Find symbol definitions |
| `find_references` | Find all references |
| `get_hover_info` | Get type/doc info |
| `get_diagnostics` | Get code diagnostics |

### File Tools
| Tool | Description |
|------|-------------|
| `read_file` | Read file contents |
| `write_file` | Write file contents |
| `list_files` | List directory contents |

---

## Comparison: CLAUDE.md vs Serena

| Feature | CLAUDE.md | Serena Memories |
|---------|-----------|-----------------|
| Setup | Zero (just a file) | Requires Python, uv |
| Loading | Every conversation | On-demand |
| Token Usage | Always full context | Efficient (on-demand) |
| Code Understanding | None | LSP integration |
| Persistence | Session-based | Cross-session |
| Team Sharing | Git commit | Git commit |

### Recommendation: Hybrid Approach

Use **both** for maximum effectiveness:

**CLAUDE.md** for:
- Critical constraints
- Quick reference commands
- Safety rules
- Links to Serena memories

**Serena Memories** for:
- Detailed code patterns
- Architecture documentation
- Testing conventions
- Session summaries

---

## Best Practices

### Memory Organization
```
.serena/
├── project.yml
└── memories/
    ├── project_overview.md      # Tech stack, architecture
    ├── code_style.md            # Naming conventions
    ├── testing_conventions.md   # Test patterns
    └── domain_patterns.md       # Domain-specific knowledge
```

### Memory Content Structure
```markdown
# [Memory Title]

## Overview
Brief description

## Patterns
Detailed patterns with code examples

## Anti-Patterns
What to avoid

## Related Memories
Links to related docs
```

### Usage Tips

1. **Start sessions by reading memories**
   - Ask Claude to read relevant memories first

2. **Create memories for complex decisions**
   - Document architectural choices
   - Record why patterns were adopted

3. **Update memories when patterns evolve**
   - Keep memories current
   - Remove outdated information

4. **Use session summaries**
   - Create memory at end of complex sessions
   - Helps resume work later

---

## Limitations

1. **Startup Time**
   - First run downloads dependencies
   - LSP initialization takes time

2. **Python Dependency**
   - Requires Python 3.11+
   - Additional runtime dependency

3. **Learning Curve**
   - Need to learn MCP tools
   - Memory organization takes practice

4. **Claude Desktop Only (partial)**
   - Full features require Claude Desktop
   - Claude Code has native but limited support

---

## Conclusion

Serena MCP is valuable for:
- Large projects with many conventions
- Teams needing shared context
- Complex codebases requiring semantic understanding

The hybrid CLAUDE.md + Serena approach provides:
- Immediate critical context (CLAUDE.md)
- Detailed on-demand knowledge (Serena)
- Token efficiency
- Cross-session persistence
