# Priority Actions Execution Plan

Based on the cross-repo context analysis, this document tracked the implementation of recommended changes across Thrive, Coach, and SOA repositories.

---

## Status: ALL COMPLETED ✅

---

## Priority 1: Standardize Tooling Versions ✅

### Changes Made to Thrive (`~/dev/thrive/`)
- `package.json`: pnpm 8.15.4 → 9.0.0
- `package.json`: node >=18 → >=24, pnpm >=8 → >=9
- `package.json`: typescript ^5.8.2 → 5.8.2 (exact)
- `package.json`: script `typecheck` → `check-types`
- `turbo.json`: task `typecheck` → `check-types`
- `turbo.json`: check dependsOn updated
- `packages/thrive-broker/package.json`: script `typecheck` → `check-types`

### Verification Checklist
- [x] All repos use pnpm 9.0.0
- [x] All repos require Node >=24
- [x] All repos use `check-types` task
- [x] TypeScript pinned to 5.8.2

---

## Priority 2: Create Shared CLAUDE.md Template ✅

### Created Files at `~/dev/saga-ai-context/`
- `CLAUDE-template.md` - Base template for project CLAUDE.md files
- `memories/typescript_conventions.md` - TS patterns
- `memories/inversify_patterns.md` - DI conventions
- `memories/vitest_testing.md` - Test patterns
- `memories/turborepo_commands.md` - Build commands
- `SHARED-MEMORIES-REGISTRY.md` - Documents shared vs project-specific
- `sync-memories.sh` - Syncs memories to repos

---

## Priority 3: Initialize Serena in Coach ✅

### Setup Completed
- Installed uv/uvx package manager
- Ran `uvx serena project create --language typescript`
- Created `.serena/memories/` directory
- Copied 4 shared memories from saga-ai-context
- Created 4 project-specific memories:
  - `project_overview.md`
  - `mongodb_patterns.md`
  - `graphql_patterns.md`
  - `trpc_patterns.md`

---

## Priority 4: Establish Memory Naming Conventions ✅

### Standard Names Defined

| Memory Name | Description | Shared? |
|-------------|-------------|---------|
| `project_overview.md` | Tech stack, architecture | No |
| `code_style.md` | Naming conventions, formatting | Partial |
| `testing_conventions.md` | Test patterns, TDD workflow | Yes |
| `inversify_patterns.md` | DI conventions | Yes |
| `typescript_conventions.md` | TS-specific patterns | Yes |

### Project-Specific Names

**Thrive (PostgreSQL/routing-controllers):**
- `prisma_patterns.md`
- `routing_controllers.md`

**Coach/SOA (MongoDB/GraphQL/tRPC):**
- `mongodb_patterns.md`
- `graphql_patterns.md`
- `trpc_patterns.md`

---

## Priority 5: Document Shared vs Project-Specific ✅

### Registry Created
See `~/dev/saga-ai-context/SHARED-MEMORIES-REGISTRY.md`

### Sync Mechanism
```bash
# Sync to all repos
~/dev/saga-ai-context/sync-memories.sh

# Sync to specific repos
~/dev/saga-ai-context/sync-memories.sh coach soa
```

---

## Priority 6: SOA Migration ✅

### Serena Initialized
- Created `.serena/project.yml`
- Created `.serena/memories/` directory

### Memories Migrated from memory-bank/
- Copied 4 shared memories
- Created 4 project-specific memories:
  - `project_overview.md`
  - `naming_conventions.md`
  - `mongodb_patterns.md`
  - `graphql_patterns.md`

### Legacy memory-bank/
Original `memory-bank/` directory retained for reference but `.serena/memories/` is now the canonical location.

---

## Success Criteria Met

1. **Tooling Consistency** ✅
   - All repos use pnpm 9.0.0
   - All repos require Node >=24
   - All repos use `check-types` for type checking
   - TypeScript pinned to 5.8.2 everywhere

2. **CLAUDE.md Coverage** ✅
   - Base template exists at saga-ai-context
   - Coach has project-specific CLAUDE.md
   - Critical rules clearly stated

3. **Serena Integration** ✅
   - Coach has working Serena setup
   - SOA has Serena (migrated from memory-bank)
   - Thrive already had Serena

4. **Documentation** ✅
   - Clear memory naming conventions
   - Shared vs project-specific documented
   - Sync mechanism in place
   - Install script and quickstart guide created

---

## Next Steps (Future)

1. Run `pnpm install` in Thrive to regenerate lockfile
2. Configure MCP client for Claude Desktop (if using)
3. Consider CI validation for memory sync
4. Regular sync script execution to prevent drift
