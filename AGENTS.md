# Repository Guidelines

## Project Structure & Module Organization
This is a Next.js 16 App Router project. Route files live in `src/app`, including page routes such as `src/app/cases/[slug]/page.tsx`, admin tools under `src/app/admin`, and API handlers in `src/app/api`. Shared UI lives in `src/components`, with `src/components/ui` reserved for shadcn-style primitives and `src/components/blocks` for page-building sections. Common helpers are in `src/lib`, including Supabase clients and sanitization utilities. Static assets belong in `public/`; generated or sample case-parser inputs live in `scripts/`.

## Build, Test, and Development Commands
- `npm install`: install dependencies from `package-lock.json`.
- `npm run dev`: start the local Next.js dev server on `http://localhost:3000`.
- `npm run build`: create a production build and surface type/runtime route issues.
- `npm run start`: serve the production build locally.
- `npm run lint`: run ESLint with the Next.js core-web-vitals and TypeScript rules.
- `npx tsx scripts/test-parser.ts` or `node scripts/build-template.js`: run the repository’s parser/template utilities when changing case-generation flows.

## Coding Style & Naming Conventions
Use TypeScript with strict mode and the `@/*` path alias from `tsconfig.json`. Follow the existing style: 2-space indentation, double quotes, and React function components in PascalCase (`LeadFormRenderer.tsx`). Keep route folders lowercase and dynamic segments in bracket form (`[slug]`). Reuse helpers from `src/lib` and UI primitives from `src/components/ui` before adding new abstractions.

## Testing Guidelines
There is no formal Jest/Vitest/Playwright suite configured yet. At minimum, run `npm run lint` and `npm run build` before opening a PR. For parser or case-page changes, run the relevant script in `scripts/` against the sample JSON fixtures and verify the affected route in `npm run dev`. If you add automated tests later, place them beside the feature or under `tests/` and name them `*.test.ts(x)`.

## Commit & Pull Request Guidelines
Recent history uses short Conventional Commit prefixes such as `feat:` and `fix:`. Keep commits focused and imperative, for example `fix: prevent slug-prefixed resource lookups`. PRs should include a clear summary, linked issue or task, notes on any environment/config changes, and screenshots for visible UI updates.

## Security & Configuration Tips
Supabase integration lives in `src/lib/supabase`; keep secrets in local environment files, never in source or fixtures. Treat `public/uploads/` and parser inputs as untrusted content and preserve existing sanitization paths when handling rich text or generated pages.
