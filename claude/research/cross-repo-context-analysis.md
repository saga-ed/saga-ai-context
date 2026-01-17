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
| **Package Manager** | pnpm 8.15.4 |
| **Node Version** | >=18 |
| **Turbo Version** | ^2.0.0 |
| **TypeScript** | ^5.8.2 |
| **Database** | PostgreSQL (Prisma) |
| **API Framework** | Express + routing-controllers |

**Serena Memories:**
- `project_overview.md` - Tech stack, architecture
- `code_style_and_conventions.md` - Naming, imports, DI patterns
- `testing_conventions.md` - Vitest, fishery factories, TDD workflow
- `task_completion_checklist.md` - Verification steps
- `suggested_commands.md` - pnpm, docker commands

### Coach (`~/dev/coach`)

| Aspect | Details |
|--------|---------|
| **AI Integration** | Manual CLAUDE.md in `claude/` subdirectories |
| **Package Manager** | pnpm 9.0.0 |
| **Node Version** | >=24 |
| **Turbo Version** | ^2.5.4 |
| **TypeScript** | ^5.8.2 |
| **Database** | MongoDB |
| **API Framework** | Express + GraphQL (SDL-first) + tRPC |

**Context Structure:**
- `claude/api-poc/CLAUDE.md` - Detailed project constraints
- `claude/api-poc/research/` - Architecture documentation
- `claude/serina/research/serena-mcp-report.md` - Serena evaluation
- No `.serena/` directory (no Serena integration yet)

### SOA (`~/dev/soa`)

| Aspect | Details |
|--------|---------|
| **AI Integration** | CLAUDE.md + manual `memory-bank/` |
| **Package Manager** | pnpm 9.0.0 |
| **Node Version** | >=24 |
| **Turbo Version** | ^2.5.4 |
| **TypeScript** | 5.8.2 |
| **Database** | MongoDB |
| **API Framework** | Express + GraphQL + tRPC |

**Memory Bank (manual, not Serena):**
- `naming-conventions.md`
- `inversify.md`
- `turborepo.md`
- `testing/` subdirectory
- Various architecture notes

---

## Tooling Divergence Analysis

### Version Differences

| Package | Thrive | Coach | SOA |
|---------|--------|-------|-----|
| pnpm | 8.15.4 | 9.0.0 | 9.0.0 |
| Node.js | >=18 | >=24 | >=24 |
| Turbo | ^2.0.0 | ^2.5.4 | ^2.5.4 |
| TypeScript | ^5.8.2 | ^5.8.2 | 5.8.2 |

**Recommendation:** Thrive should upgrade to pnpm 9 and Node 24 to match SOA/Coach.

### Database Differences

| Repo | Database | ORM/Driver |
|------|----------|------------|
| Thrive | PostgreSQL | Prisma |
| Coach | MongoDB | native driver 5.7.0 |
| SOA | MongoDB | native driver 5.7.0 |

**Implication:** Database-specific patterns cannot be shared between Thrive and Coach/SOA.

### API Framework Differences

| Repo | REST Framework | GraphQL | RPC |
|------|---------------|---------|-----|
| Thrive | routing-controllers | No | No |
| Coach | Express | SDL-first (@apollo/server) | tRPC 11.x |
| SOA | Express | SDL-first (@apollo/server) | tRPC 11.x |

**Implication:** API patterns differ significantly. Thrive uses decorators (routing-controllers), while Coach/SOA use SDL-first GraphQL resolvers.

### Turbo Task Naming

| Task | Thrive | Coach | SOA |
|------|--------|-------|-----|
| Type check | `typecheck` | `check-types` | `check-types` |
| Full check | `check` | N/A | `check` |
| Lint | `lint` | `lint` | `lint` |
| Test | `test` | `test` | `test` |

**Recommendation:** Standardize on `check-types` across all repos for consistency.

---

## Serena Memory Sharing Opportunities

### Shareable Memories (Cross-Repo)

These memories contain patterns applicable to all soa-derived repos:

1. **TypeScript Conventions** (from thrive/soa)
   - ES2022 target
   - ESM with `.js` imports
   - Strict mode
   - Decorator support

2. **Inversify DI Patterns** (all repos)
   - `@injectable()` decorator usage
   - Container registration patterns
   - Service/controller injection

3. **Testing Framework** (all repos)
   - Vitest configuration
   - AAA pattern with comments
   - Factory pattern (fishery)

4. **Turborepo Commands** (all repos)
   - `pnpm dev`, `pnpm build`, `pnpm test`
   - Task dependencies
   - Clean commands

### Non-Shareable Memories (Project-Specific)

1. **Database Operations**
   - Thrive: Prisma/PostgreSQL patterns
   - Coach/SOA: MongoDB patterns

2. **API Patterns**
   - Thrive: routing-controllers decorators
   - Coach/SOA: GraphQL SDL resolvers + tRPC routers

3. **Project Structure**
   - Sector organization differs between repos
   - Schema locations vary

---

## Native Claude/CLAUDE.md vs Serena Memories/MCP

### Comparison Matrix

| Feature | CLAUDE.md (Native) | Serena Memories (MCP) |
|---------|-------------------|----------------------|
| **Setup Complexity** | Zero (just a file) | Requires Python 3.11, uv, MCP config |
| **Persistence** | Per-conversation | Across all sessions |
| **Token Usage** | Loaded every conversation | On-demand with `read_memory` |
| **Code Understanding** | None (text only) | Symbol-level (LSP integration) |
| **Team Sharing** | Git commit CLAUDE.md | Git commit `.serena/memories/` |
| **Cross-Project** | Global ~/.claude/CLAUDE.md | Global ~/.serena/serena_config.yml |
| **Editing Capabilities** | None | Symbol-aware refactoring |
| **Language Support** | N/A | 30+ languages via LSP |

### Advantages of CLAUDE.md (Native)

1. **Zero Dependencies** - Works out of the box
2. **Simplicity** - Single markdown file
3. **Full Context** - Always loaded (no "remember to read memory")
4. **VSCode Integration** - Works with Claude Code extension
5. **Hierarchical** - Global + project-level CLAUDE.md
6. **Immediate** - No server startup time

### Advantages of Serena Memories (MCP)

1. **Token Efficiency** - Up to 70% reduction (on-demand loading)
2. **Semantic Code Operations** - Symbol-level find/replace
3. **Rich Memory Types** - Multiple categorized memories
4. **Cross-Reference Analysis** - Navigate code relationships
5. **Session Continuity** - Create continuation summaries
6. **IDE-Like Features** - Go-to-definition, find references

### Hybrid Approach (Recommended)

Use **both** systems for maximum effectiveness:

```
CLAUDE.md (Always Loaded)
├── Core project identity
├── Critical constraints (pnpm only, no npm)
├── Quick reference commands
├── Link to Serena memories for detail
└── Safety rules and permissions

.serena/memories/ (On-Demand)
├── Detailed testing conventions
├── Comprehensive code patterns
├── Architecture documentation
├── Session continuation notes
└── Domain-specific knowledge
```

**CLAUDE.md Content Strategy:**
```markdown
# Project: Coach

## Quick Reference
- Package manager: pnpm 9.0.0 (NEVER npm/yarn)
- Node: >=24
- See Serena memories for detailed conventions

## Serena Integration
Use `read_memory` for:
- `testing_conventions` - Full test patterns
- `code_style` - Naming and formatting rules
- `architecture` - System design details

## Critical Rules
1. Always use .js extension in imports
2. All services must use @injectable()
3. GraphQL schemas in /schemas/*.gql
```

---

## Recommended Memory Structure

### Shared Memories (Create Once, Use in All Repos)

Create in a shared location or duplicate to each repo:

```
shared-memories/
├── typescript-base.md         # ES2022, ESM, strict mode
├── inversify-patterns.md      # DI conventions
├── vitest-testing.md          # Test framework basics
├── pnpm-turborepo.md          # Build system commands
└── git-conventions.md         # Commit and PR patterns
```

### Project-Specific Memories

**Thrive:**
```
.serena/memories/
├── project_overview.md        # ✅ Keep
├── prisma-patterns.md         # PostgreSQL/Prisma specific
├── routing-controllers.md     # Thrive-specific API patterns
└── rabbitmq-patterns.md       # Thrive-specific messaging
```

**Coach:**
```
.serena/memories/
├── project_overview.md        # Create
├── mongodb-patterns.md        # MongoDB specific
├── graphql-resolvers.md       # SDL-first patterns
├── trpc-routers.md            # tRPC specific
└── sector-structure.md        # Coach sector organization
```

---

## Implementation Recommendations

### Phase 1: Standardize Tooling

1. Upgrade Thrive to pnpm 9.0.0 and Node >=24
2. Standardize turbo task names (`check-types` everywhere)
3. Update TypeScript to exact version 5.8.2 (no caret)

### Phase 2: Create Shared CLAUDE.md Template

Create a base template in `~/dev/shared/CLAUDE-template.md`:
```markdown
# [PROJECT_NAME] Claude Instructions

## Package Manager
- **Required**: pnpm [VERSION]
- **NEVER** use npm or yarn

## Serena MCP
Read project memories with `read_memory`:
- `project_overview` - Architecture and tech stack
- `code_style` - Naming and conventions
- `testing` - Test patterns and TDD workflow

## Commands
[Common commands here]

## Project-Specific
[Project-specific overrides here]
```

### Phase 3: Set Up Serena in Coach

1. Install Serena MCP:
   ```bash
   cd /home/skelly/dev/coach
   uvx --from git+https://github.com/oraios/serena serena project create --language typescript
   ```

2. Run onboarding to generate initial memories

3. Curate and enhance generated memories

4. Copy applicable shared memories from Thrive

### Phase 4: Convert SOA Memory-Bank to Serena

1. Initialize Serena in SOA repo
2. Migrate `memory-bank/` content to `.serena/memories/`
3. Standardize memory naming across all repos

---

## Decision Framework: When to Use What

| Scenario | Use CLAUDE.md | Use Serena Memory |
|----------|--------------|-------------------|
| Critical constraints | ✅ | ❌ |
| Quick command reference | ✅ | ❌ |
| Detailed code patterns | ❌ | ✅ |
| Project architecture | ❌ | ✅ |
| Testing conventions | ❌ | ✅ |
| Session continuation | ❌ | ✅ |
| Safety rules | ✅ | ❌ |
| Permission settings | ✅ | ❌ |

---

## Conclusion

The optimal approach is a **hybrid system**:

1. **CLAUDE.md** for critical, always-needed context
2. **Serena memories** for detailed, on-demand knowledge
3. **Shared base memories** for cross-repo consistency
4. **Project-specific memories** for unique patterns

This provides:
- Fast startup (CLAUDE.md loads immediately)
- Token efficiency (Serena loads on demand)
- Team consistency (version-controlled memories)
- Semantic code understanding (Serena LSP)

**Priority Actions:**
1. Standardize tooling versions across repos
2. Create shared CLAUDE.md template
3. Initialize Serena in Coach repo
4. Establish memory naming conventions
5. Document which memories are shared vs project-specific
