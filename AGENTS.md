<!-- BEGIN:nextjs-agent-rules -->

# Next.js: ALWAYS read docs before coding

Before any Next.js work, find and read the relevant doc in `node_modules/next/dist/docs/`. Your training data is outdated — the docs are the source of truth.

<!-- END:nextjs-agent-rules -->

# Standards: 

- all components should be thin, view only, all business logic should be in ./src/lib/
- Always use existing components form ./src/components/ when possible, if not available, use shadcn, and if there isn't one only then create a new one in ./src/components/ and use it.
- All DB types must be derived from Drizzle schema using `$inferSelect` / `$inferInsert` and exported from `./src/lib/data/schema.ts`. Never duplicate DB interfaces in component files.
- All DB migrations MUST be created using `drizzle-kit generate`. Never write migration SQL files by hand.

## Trust and verification

Work autonomously in this checkout. Read and edit project files, install project dependencies, run local servers, format your changes and run tests. Preserve unrelated edits.

Commit and push only when requested. Get explicit approval before destructive operations, force pushes, production or credential changes, publishing releases or sharing private data externally.

Use `bin/hooks/setup-worktree.sh` for a fresh worktree. Run relevant tests and use `bin/hooks/check.sh --changed` for quick feedback. Git checks staged files at commit and runs `--fast` on push. Fix failures without bypassing checks. For sensitive changes, request [independent review](bin/hooks/README.md) with `bin/hooks/review.sh BASE`.
