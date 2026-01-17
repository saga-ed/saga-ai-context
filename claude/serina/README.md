# Serena MCP Documentation

This directory contains documentation and tools for Serena MCP integration across saga-derived monorepos.

## Contents

### Quick Start
- **[SERENA-QUICKSTART.md](./SERENA-QUICKSTART.md)** - Getting started guide for Claude Code and Claude Desktop

### Installation
- **[install-serena.sh](./install-serena.sh)** - Installation script for Serena prerequisites

  To run:
  ```bash
  chmod +x ~/dev/saga-ai-context/claude/serina/install-serena.sh
  ~/dev/saga-ai-context/claude/serina/install-serena.sh
  ```

### Research
- **[research/serena-mcp-report.md](./research/serena-mcp-report.md)** - Evaluation report comparing CLAUDE.md vs Serena
- **[research/cross-repo-context-analysis.md](./research/cross-repo-context-analysis.md)** - Analysis of Thrive, Coach, and SOA repos
- **[research/priority-actions-execution-plan.md](./research/priority-actions-execution-plan.md)** - Implementation tracking

## Quick Commands

### Initialize Serena in a New Project
```bash
cd /path/to/project
uvx --from git+https://github.com/oraios/serena serena project create --language typescript
mkdir -p .serena/memories
```

### Copy Shared Memories
```bash
cp ~/dev/saga-ai-context/memories/*.md /path/to/project/.serena/memories/
```

### Sync Memories to All Repos
```bash
~/dev/saga-ai-context/sync-memories.sh
```

## Related Documentation
- [Shared Memories Registry](../SHARED-MEMORIES-REGISTRY.md)
- [CLAUDE.md Template](../CLAUDE-template.md)
