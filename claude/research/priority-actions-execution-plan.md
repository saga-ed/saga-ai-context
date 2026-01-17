# Priority Actions Execution Plan

Based on the cross-repo context analysis, here is a detailed execution plan for implementing the recommended changes across Thrive, Coach, and SOA repositories.

---

## Priority 1: Standardize Tooling Versions Across Repos ✅ COMPLETED

### Objective
Align Thrive with Coach/SOA on tooling versions for consistency.

### Status: DONE
Changes made to `~/dev/thrive/`:
- `package.json`: pnpm 8.15.4 → 9.0.0
- `package.json`: node >=18 → >=24, pnpm >=8 → >=9
- `package.json`: typescript ^5.8.2 → 5.8.2 (exact)
- `package.json`: script `typecheck` → `check-types`
- `turbo.json`: task `typecheck` → `check-types`
- `turbo.json`: check dependsOn updated
- `packages/thrive-broker/package.json`: script `typecheck` → `check-types`

### Tasks

#### 1.1 Upgrade Thrive to pnpm 9.0.0
**Location:** `~/dev/thrive/package.json`

```bash
# Steps
cd ~/dev/thrive
# Update packageManager field in package.json
# Change: "packageManager": "pnpm@8.15.4"
# To:     "packageManager": "pnpm@9.0.0"

# Verify corepack has pnpm 9
corepack enable
corepack prepare pnpm@9.0.0 --activate

# Regenerate lockfile
rm pnpm-lock.yaml
pnpm install

# Run full check to verify nothing broke
pnpm check
```

**Risks:**
- pnpm 9 has breaking changes in lockfile format
- May require dependency updates
- Test thoroughly after upgrade

**Verification:**
- [ ] `pnpm --version` returns 9.0.0
- [ ] All packages install correctly
- [ ] Build succeeds
- [ ] All tests pass

#### 1.2 Upgrade Thrive to Node >=24
**Location:** `~/dev/thrive/package.json`

```bash
# Update engines field in package.json
# Change: "node": ">=18"
# To:     "node": ">=24"

# Verify local Node version
node --version  # Should be 24.x

# Test compatibility
pnpm build
pnpm test
```

**Risks:**
- Potential breaking changes in Node 24
- Native module compatibility issues
- Docker images may need updating

**Verification:**
- [ ] CI/CD pipelines updated
- [ ] Docker images use Node 24
- [ ] All tests pass

#### 1.3 Standardize Turbo Task Names
**Location:** All repos' `turbo.json`

**Current State:**
| Task | Thrive | Coach | SOA |
|------|--------|-------|-----|
| Type check | `typecheck` | `check-types` | `check-types` |

**Action:** Update Thrive to use `check-types`

```bash
cd ~/dev/thrive

# In turbo.json, rename:
# "typecheck" → "check-types"

# In root package.json, update scripts:
# "typecheck": "turbo run typecheck" → "check-types": "turbo run check-types"

# Update any package-level scripts that reference typecheck
grep -r "typecheck" packages/*/package.json

# Update CI/CD pipelines
grep -r "typecheck" .github/
```

**Verification:**
- [ ] `pnpm check-types` works in all repos
- [ ] CI pipelines updated
- [ ] No references to old `typecheck` remain

#### 1.4 Pin TypeScript to Exact Version
**Location:** All repos' root `package.json`

```bash
# Change in each repo:
# "typescript": "^5.8.2" → "typescript": "5.8.2"

# Ensures consistent type checking behavior
```

---

## Priority 2: Create Shared CLAUDE.md Template ✅ COMPLETED

### Objective
Create a reusable base template for CLAUDE.md that can be customized per project.

### Status: DONE
All shared context has been created at `~/dev/saga-ai-context/`

### Created Files
- `~/dev/saga-ai-context/CLAUDE-template.md` - Base template
- `~/dev/saga-ai-context/memories/typescript_conventions.md`
- `~/dev/saga-ai-context/memories/inversify_patterns.md`
- `~/dev/saga-ai-context/memories/vitest_testing.md`
- `~/dev/saga-ai-context/memories/turborepo_commands.md`
- `~/dev/saga-ai-context/SHARED-MEMORIES-REGISTRY.md` - Documents shared vs project-specific
- `~/dev/saga-ai-context/sync-memories.sh` - Syncs memories to repos

### Original Tasks (for reference)

#### 2.1 Create Shared Template Directory
```bash
mkdir -p ~/dev/saga-ai-context/memories  # ✅ DONE
```

#### 2.2 Create Base CLAUDE.md Template
**Location:** `~/dev/saga-ai-context/CLAUDE-template.md` ✅ DONE

```markdown
# [PROJECT_NAME] Development Guidelines

## Quick Reference

| Aspect | Value |
|--------|-------|
| Package Manager | pnpm [VERSION] |
| Node Version | >=24 |
| TypeScript | 5.8.2 |
| Test Framework | Vitest |
| DI Framework | Inversify |

## Critical Rules

### Package Manager
- **REQUIRED**: Use pnpm exclusively
- **NEVER** use npm or yarn
- **ALWAYS** use `pnpm add` to install packages

### TypeScript Imports
- **REQUIRED**: Use `.js` extension for relative imports
- ESM modules only (no CommonJS)
- Strict mode enabled

### Dependency Injection
- All services must use `@injectable()` decorator
- Register in `container.ts`
- Inject dependencies through constructor

## Commands

```bash
# Development
pnpm dev           # Start dev server
pnpm build         # Build all packages
pnpm check-types   # Type check
pnpm lint          # Run linter
pnpm test          # Run tests

# Package-specific
pnpm --filter <package> dev
pnpm --filter <package> test
```

## Serena MCP Integration (if available)

Use `read_memory` tool to access detailed documentation:
- `project_overview` - Architecture and system design
- `code_style` - Naming conventions and patterns
- `testing_conventions` - Test patterns and TDD workflow
- `task_completion_checklist` - Verification steps

## Project-Specific Overrides

[Add project-specific rules here]
```

#### 2.3 Create Project-Specific CLAUDE.md Files

**For Coach (`~/dev/coach/CLAUDE.md`):**
```markdown
# Coach Development Guidelines

[Include base template content]

## Project-Specific Details

### Database
- MongoDB with native driver 5.7.0
- No ORM - direct collection access

### API Architecture
- GraphQL (SDL-first with @apollo/server)
- tRPC 11.x for internal RPC
- Express for HTTP layer

### Sector Structure
- `packages/` - Shared libraries
- `apps/` - Deployable applications
- `sectors/` - Domain-specific modules
```

**For Thrive (`~/dev/thrive/CLAUDE.md`):**
```markdown
# Thrive Development Guidelines

[Include base template content]

## Project-Specific Details

### Database
- PostgreSQL with Prisma ORM
- Run `pnpm prisma generate` after schema changes

### API Architecture
- Express with routing-controllers
- Decorator-based route definitions
- Class-based controllers

### Messaging
- RabbitMQ for async messaging
- Event-driven architecture
```

---

## Priority 3: Initialize Serena in Coach Repo ✅ COMPLETED

### Objective
Set up Serena MCP in the Coach repository for enhanced AI-assisted development.

### Status: DONE
Serena initialized at `~/dev/coach/.serena/` with 8 memories.

### Tasks

#### 3.1 Prerequisites
```bash
# Verify Python 3.11+ is available
python3 --version

# Install uv if not present
curl -LsSf https://astral.sh/uv/install.sh | sh

# Verify uvx is available
uvx --version
```

#### 3.2 Initialize Serena Project
```bash
cd ~/dev/coach

# Create Serena project configuration
uvx --from git+https://github.com/oraios/serena serena project create --language typescript

# This creates:
# - .serena/
# - .serena/memories/
# - .serena/serena_config.yml
```

#### 3.3 Run Onboarding
```bash
cd ~/dev/coach

# Run onboarding to generate initial memories
uvx --from git+https://github.com/oraios/serena serena onboard
```

#### 3.4 Create Initial Memories

**Create `~/.serena/memories/project_overview.md`:**
```markdown
# Coach Project Overview

## Tech Stack
- Runtime: Node.js >=24
- Package Manager: pnpm 9.0.0
- Build System: Turborepo ^2.5.4
- Language: TypeScript 5.8.2

## Database
- MongoDB (native driver 5.7.0)
- No ORM - direct collection operations

## API Layer
- Express HTTP framework
- GraphQL with @apollo/server (SDL-first)
- tRPC 11.x for type-safe RPC

## Dependency Injection
- Inversify for IoC
- All services decorated with @injectable()

## Testing
- Vitest for unit/integration tests
- Fishery for test factories

## Project Structure
- `/apps` - Deployable applications
- `/packages` - Shared libraries
- `/sectors` - Domain modules
```

**Create `~/.serena/memories/mongodb_patterns.md`:**
```markdown
# MongoDB Patterns

## Collection Access
- Use native MongoDB driver
- Get collection via `db.collection('name')`
- No Mongoose or other ODM

## Query Patterns
- Use typed generics for collection access
- Always handle ObjectId conversion
- Use projection to limit returned fields

## Index Management
- Define indexes in migration scripts
- Use compound indexes for common queries
```

**Create `~/.serena/memories/graphql_patterns.md`:**
```markdown
# GraphQL SDL-First Patterns

## Schema Definition
- Schemas in `.gql` files
- Organized by domain
- Use extends for type composition

## Resolver Structure
- Class-based resolvers
- Injected via Inversify
- Dataloaders for N+1 prevention

## Error Handling
- Use GraphQL errors, not HTTP errors
- Include error codes for client handling
```

**Create `~/.serena/memories/trpc_patterns.md`:**
```markdown
# tRPC Router Patterns

## Router Definition
- Use procedure builder pattern
- Input validation with Zod
- Middleware for auth/logging

## Context
- Pass database connection in context
- Include auth user in context
- Use superjson for serialization
```

#### 3.5 Configure MCP Client
**Update Claude Code MCP settings (`~/.config/claude-code/mcp.json`):**
```json
{
  "mcpServers": {
    "serena-coach": {
      "command": "uvx",
      "args": [
        "--from", "git+https://github.com/oraios/serena",
        "serena", "mcp"
      ],
      "cwd": "/home/skelly/dev/coach"
    }
  }
}
```

---

## Priority 4: Establish Memory Naming Conventions ✅ COMPLETED

### Objective
Define consistent naming patterns for Serena memories across all repositories.

### Status: DONE
See `~/dev/saga-ai-context/SHARED-MEMORIES-REGISTRY.md` for full documentation.

### Tasks

#### 4.1 Define Standard Memory Names

| Memory Name | Description | Shared? |
|-------------|-------------|---------|
| `project_overview.md` | Tech stack, architecture | No |
| `code_style.md` | Naming conventions, formatting | Partial |
| `testing_conventions.md` | Test patterns, TDD workflow | Yes |
| `task_completion_checklist.md` | Verification steps | Yes |
| `suggested_commands.md` | Common pnpm/turbo commands | Partial |
| `inversify_patterns.md` | DI conventions | Yes |
| `typescript_conventions.md` | TS-specific patterns | Yes |

#### 4.2 Define Project-Specific Memory Names

**Thrive (PostgreSQL/routing-controllers):**
| Memory Name | Description |
|-------------|-------------|
| `prisma_patterns.md` | Prisma ORM conventions |
| `routing_controllers.md` | API decorator patterns |
| `rabbitmq_patterns.md` | Messaging patterns |

**Coach/SOA (MongoDB/GraphQL/tRPC):**
| Memory Name | Description |
|-------------|-------------|
| `mongodb_patterns.md` | MongoDB query patterns |
| `graphql_patterns.md` | SDL-first resolver patterns |
| `trpc_patterns.md` | tRPC router patterns |

#### 4.3 Create Memory Template
**Location:** `~/dev/saga-ai-context/memory-template.md` (TODO: create if needed)

```markdown
# [Memory Title]

## Overview
[Brief description of what this memory covers]

## Patterns

### [Pattern Name]
**Context:** [When to use this pattern]

**Implementation:**
```typescript
// Example code
```

**Reasoning:** [Why this pattern is preferred]

## Anti-Patterns
- [What NOT to do and why]

## Related Memories
- `related_memory.md` - [Brief description]
```

---

## Priority 5: Document Shared vs Project-Specific Memories ✅ COMPLETED

### Objective
Create clear documentation about which memories should be shared across repos and which are project-specific.

### Status: DONE
See `~/dev/saga-ai-context/SHARED-MEMORIES-REGISTRY.md`

### Tasks

#### 5.1 Create Shared Memories Registry
**Location:** `~/dev/saga-ai-context/SHARED-MEMORIES-REGISTRY.md` ✅ DONE

```markdown
# Shared Memories Registry

## Fully Shared (Copy to All Repos)

### typescript_conventions.md
- ES2022 target
- ESM with .js imports
- Strict mode configuration
- Decorator support (experimentalDecorators)

### inversify_patterns.md
- @injectable() usage
- Container registration
- Constructor injection
- Scope management (singleton vs transient)

### vitest_testing.md
- AAA pattern with comments
- Factory patterns (fishery)
- Mock conventions
- Integration test setup

### turborepo_commands.md
- pnpm dev, build, test
- Task filtering
- Caching behavior
- Clean commands

### git_conventions.md
- Branch naming
- Commit message format
- PR templates
- Code review guidelines

## Partially Shared (Customize Per Repo)

### code_style.md
- **Shared:** Naming conventions, formatting
- **Project-specific:** File organization, module patterns

### suggested_commands.md
- **Shared:** pnpm, turbo commands
- **Project-specific:** Project-specific scripts

## Never Shared (Project-Specific Only)

- Database patterns (Prisma vs MongoDB)
- API patterns (routing-controllers vs GraphQL)
- Domain-specific business logic
- Infrastructure configuration
```

#### 5.2 Create Sync Script ✅ DONE
**Location:** `~/dev/saga-ai-context/sync-memories.sh`

Usage:
```bash
# Sync to all default repos (thrive, coach, soa)
~/dev/saga-ai-context/sync-memories.sh

# Sync to specific repos
~/dev/saga-ai-context/sync-memories.sh coach soa
```

---

## Execution Timeline

### Week 1: Foundation ✅ COMPLETED
- [x] Create shared template directory structure (`~/dev/saga-ai-context/`)
- [x] Create base CLAUDE.md template
- [x] Create memory naming conventions document
- [x] Create shared memories (TypeScript, Inversify, Vitest, Turborepo)
- [x] Create sync script

### Week 2: Thrive Standardization ✅ COMPLETED
- [x] Upgrade Thrive to pnpm 9.0.0
- [x] Upgrade Thrive to Node >=24
- [x] Rename `typecheck` to `check-types`
- [x] Pin TypeScript to exact 5.8.2

### Week 3: Coach Serena Setup ✅ COMPLETED
- [x] Install Serena prerequisites (uv/uvx installed)
- [x] Initialize Serena in Coach (`uvx serena project create`)
- [x] Create memories directory
- [x] Copy shared memories from saga-ai-context
- [x] Create project-specific memories:
  - `project_overview.md`
  - `mongodb_patterns.md`
  - `graphql_patterns.md`
  - `trpc_patterns.md`
- [ ] Configure MCP client (optional - for Claude Desktop)

### Week 4: SOA Migration & Documentation ✅ COMPLETED
- [x] Initialize Serena in SOA
- [x] Migrate memory-bank/ to .serena/memories/
- [x] Create shared memories registry
- [x] Create memory sync script
- [x] Document final conventions

**SOA Memories Created:**
- Shared: typescript_conventions, inversify_patterns, vitest_testing, turborepo_commands
- Project-specific: project_overview, naming_conventions, mongodb_patterns, graphql_patterns

---

## Success Criteria

1. **Tooling Consistency**
   - All repos use pnpm 9.0.0
   - All repos require Node >=24
   - All repos use `check-types` for type checking
   - TypeScript pinned to 5.8.2 everywhere

2. **CLAUDE.md Coverage**
   - Base template exists and is documented
   - All repos have project-specific CLAUDE.md
   - Critical rules are clearly stated

3. **Serena Integration**
   - Coach has working Serena setup
   - SOA memory-bank migrated to Serena
   - Shared memories identified and documented

4. **Documentation**
   - Clear memory naming conventions
   - Shared vs project-specific memories documented
   - Sync mechanism in place

---

## Risk Mitigation

| Risk | Mitigation |
|------|------------|
| pnpm 9 breaking changes | Test in feature branch first, full regression testing |
| Node 24 compatibility | Verify all dependencies support Node 24 before upgrade |
| Serena learning curve | Start with minimal memories, expand gradually |
| Memory drift | Regular sync script execution, CI validation |
| Team adoption | Document benefits, provide examples, gradual rollout |
