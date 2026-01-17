# Shared Memories Registry

This document defines which AI context memories are shared across saga-derived monorepos (Thrive, Coach, SOA) and which are project-specific.

## Fully Shared Memories

These memories contain patterns applicable to **all** repos. Copy to each repo's `.serena/memories/` directory.

| Memory File | Description | Source |
|-------------|-------------|--------|
| `typescript_conventions.md` | ES2022, ESM, strict mode, import patterns | saga-ai-context |
| `inversify_patterns.md` | DI conventions, container registration, scopes | saga-ai-context |
| `vitest_testing.md` | Test framework, AAA pattern, fishery factories | saga-ai-context |
| `turborepo_commands.md` | pnpm/turbo commands, caching, filters | saga-ai-context |

### Usage
Run the sync script to copy these memories to all configured repos:
```bash
~/dev/saga-ai-context/sync-memories.sh
```

Or manually copy:
```bash
cp ~/dev/saga-ai-context/memories/*.md ~/dev/thrive/.serena/memories/
cp ~/dev/saga-ai-context/memories/*.md ~/dev/coach/.serena/memories/
cp ~/dev/saga-ai-context/memories/*.md ~/dev/soa/.serena/memories/
```

---

## Partially Shared Memories

These memories have a shared base but require project-specific customization.

### code_style.md
**Shared aspects:**
- Naming conventions (camelCase, PascalCase)
- Import organization
- File naming patterns

**Project-specific aspects:**
- File/folder organization
- Module boundary conventions
- Domain-specific naming

### suggested_commands.md
**Shared aspects:**
- pnpm, turbo commands
- Git commands
- General development workflow

**Project-specific aspects:**
- Project-specific scripts
- Database commands (psql vs mongosh)
- Deployment commands

---

## Project-Specific Memories (Never Shared)

### Thrive (PostgreSQL + routing-controllers)

| Memory File | Description |
|-------------|-------------|
| `project_overview.md` | Thrive-specific architecture |
| `prisma_patterns.md` | PostgreSQL/Prisma ORM patterns |
| `routing_controllers.md` | Decorator-based API patterns |
| `rabbitmq_patterns.md` | Message queue patterns |

### Coach (MongoDB + GraphQL + tRPC)

| Memory File | Description |
|-------------|-------------|
| `project_overview.md` | Coach-specific architecture |
| `mongodb_patterns.md` | MongoDB native driver patterns |
| `graphql_patterns.md` | SDL-first resolver patterns |
| `trpc_patterns.md` | tRPC router patterns |
| `sector_structure.md` | Coach sector organization |

### SOA (MongoDB + GraphQL + tRPC)

| Memory File | Description |
|-------------|-------------|
| `project_overview.md` | SOA-specific architecture |
| `mongodb_patterns.md` | MongoDB native driver patterns |
| `graphql_patterns.md` | SDL-first resolver patterns |
| `trpc_patterns.md` | tRPC router patterns |

---

## Memory Naming Conventions

### Required Standard Names
All repos should use these exact filenames for common memories:

| Standard Name | Purpose |
|---------------|---------|
| `project_overview.md` | High-level architecture, tech stack |
| `code_style.md` | Naming, formatting, organization |
| `testing_conventions.md` | Test patterns, TDD workflow |
| `task_completion_checklist.md` | Verification steps |

### Optional Standard Names
Use these names if the content applies:

| Standard Name | Purpose |
|---------------|---------|
| `api_patterns.md` | HTTP/REST/GraphQL conventions |
| `database_patterns.md` | ORM/query patterns |
| `messaging_patterns.md` | Queue/event patterns |
| `deployment.md` | CI/CD, infrastructure |

### Custom Memories
For project-specific content not covered above:
- Use snake_case filenames
- Be descriptive: `user_authentication.md` not `auth.md`
- Include domain prefix if domain-specific: `billing_invoices.md`

---

## Decision Matrix: Share or Not?

| Content Type | Share? | Reasoning |
|--------------|--------|-----------|
| TypeScript config | Yes | Identical across repos |
| DI patterns | Yes | Inversify used everywhere |
| Test framework | Yes | Vitest + fishery everywhere |
| Build commands | Yes | pnpm + turbo everywhere |
| Database patterns | No | PostgreSQL vs MongoDB |
| API patterns | No | routing-controllers vs GraphQL |
| Domain logic | No | Business rules are unique |
| Infrastructure | No | Deployment configs differ |

---

## Maintenance

### Adding New Shared Memories
1. Create in `~/dev/saga-ai-context/memories/`
2. Add entry to this registry
3. Run sync script
4. Update each repo's memory list if needed

### Updating Shared Memories
1. Edit in `~/dev/saga-ai-context/memories/`
2. Run sync script to propagate changes
3. Commit changes in both saga-ai-context and target repos

### Versioning
Consider adding version comments to shared memories:
```markdown
<!-- Version: 1.0.0 | Last sync: 2025-01-17 -->
# Memory Title
...
```

This helps identify when repos have outdated copies.
