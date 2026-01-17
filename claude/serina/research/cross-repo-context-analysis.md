# Cross-Repo Context Analysis: Thrive, Coach, and SOA

## Executive Summary

This analysis examines three related repositories to understand how to best share Serena memories and maintain consistent AI-assistant behavior across soa-derived monorepos.

**Key Findings:**
1. **Thrive** has a mature Serena setup with comprehensive memories
2. **Coach** has no Serena integration yet, but has detailed manual CLAUDE.md files
3. **SOA** has a manual `memory-bank/` directory (not Serena-compatible)
4. Significant tooling divergence exists between repos despite shared ancestry

---

## Repository Overview

### Thrive (`~/dev/thrive`)

| Aspect | Details |
|--------|---------|
| **AI Integration** | Serena MCP (`.serena/`) + CLAUDE.md |
| **Package Manager** | pnpm 9.0.0 |
| **Node Version** | >=24 |
| **Turbo Version** | ^2.0.0 |
| **TypeScript** | 5.8.2 |
| **Database** | PostgreSQL (Prisma) |
| **API Framework** | Express + routing-controllers |

### Coach (`~/dev/coach`)

| Aspect | Details |
|--------|---------|
| **AI Integration** | Serena MCP (`.serena/`) + CLAUDE.md |
| **Package Manager** | pnpm 9.0.0 |
| **Node Version** | >=24 |
| **Turbo Version** | ^2.5.4 |
| **TypeScript** | ^5.8.2 |
| **Database** | MongoDB |
| **API Framework** | Express + GraphQL (SDL-first) + tRPC |

### SOA (`~/dev/soa`)

| Aspect | Details |
|--------|---------|
| **AI Integration** | Serena MCP (`.serena/`) + CLAUDE.md |
| **Package Manager** | pnpm 9.0.0 |
| **Node Version** | >=24 |
| **Turbo Version** | ^2.5.4 |
| **TypeScript** | 5.8.2 |
| **Database** | MongoDB |
| **API Framework** | Express + GraphQL + tRPC |

---

## Tooling Alignment (Post-Standardization)

All repos now aligned on:
- pnpm 9.0.0
- Node >=24
- TypeScript 5.8.2
- Task: `check-types` (not `typecheck`)
- Serena MCP for AI context

---

## Serena Memory Sharing

### Shared Memories (All Repos)

Located at `~/dev/saga-ai-context/memories/`:
- `typescript_conventions.md` - ES2022, ESM, strict mode
- `inversify_patterns.md` - DI conventions
- `vitest_testing.md` - Test framework patterns
- `turborepo_commands.md` - Build system commands

### Project-Specific Memories

**Thrive (PostgreSQL):**
- `prisma_patterns.md`
- `routing_controllers.md`

**Coach/SOA (MongoDB):**
- `mongodb_patterns.md`
- `graphql_patterns.md`
- `trpc_patterns.md`

---

## Hybrid CLAUDE.md + Serena Approach

### CLAUDE.md (Always Loaded)
- Core project identity
- Critical constraints (pnpm only, no npm)
- Quick reference commands
- Link to Serena memories

### .serena/memories/ (On-Demand)
- Detailed testing conventions
- Comprehensive code patterns
- Architecture documentation
- Session continuation notes

---

## Implementation Status

### Completed ✅

1. **Shared Context Directory**
   - Location: `~/dev/saga-ai-context/`
   - Contains: CLAUDE template, shared memories, sync script

2. **Tooling Standardization**
   - Thrive upgraded to pnpm 9.0.0, Node >=24
   - Task renamed: typecheck → check-types

3. **Serena Integration**
   - Coach: `.serena/` with 8 memories
   - SOA: `.serena/` with 8 memories (migrated from memory-bank)
   - Thrive: Already had `.serena/`

4. **Documentation**
   - Shared memories registry
   - Sync script for distribution
   - Install script and quickstart guide

---

## Maintenance

### Syncing Shared Memories
```bash
~/dev/saga-ai-context/sync-memories.sh
# Or for specific repos:
~/dev/saga-ai-context/sync-memories.sh coach soa
```

### Adding New Shared Patterns
1. Create in `~/dev/saga-ai-context/memories/`
2. Update `SHARED-MEMORIES-REGISTRY.md`
3. Run sync script

### Project-Specific Updates
Edit directly in each repo's `.serena/memories/`
