# [PROJECT_NAME] Development Guidelines

## Quick Reference

| Aspect | Value |
|--------|-------|
| Package Manager | pnpm 9.0.0 |
| Node Version | >=24 |
| TypeScript | 5.8.2 |
| Test Framework | Vitest |
| DI Framework | Inversify |
| Build System | Turborepo ^2.5.4 |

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

## Serena MCP Integration

If Serena is configured, use `read_memory` tool to access detailed documentation:
- `project_overview` - Architecture and system design
- `code_style` - Naming conventions and patterns
- `testing_conventions` - Test patterns and TDD workflow
- `task_completion_checklist` - Verification steps

## Project-Specific Overrides

[Add project-specific rules below this line]
