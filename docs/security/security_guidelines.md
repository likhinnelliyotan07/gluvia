# Security Guidelines

## Secrets

- No secrets in `glconstants`, code, or ARB files. Only the Supabase
  **anon** key ships to clients, injected via `--dart-define`:
  `GLUVIA_SUPABASE_URL`, `GLUVIA_SUPABASE_ANON_KEY`, `GLUVIA_ENV`.
- Service keys/credentials live exclusively in server/CI secret stores.

## Authorization

- The backend (Postgres RLS + edge functions) is the authority. UI/`glauth`
  permission checks are advisory only; never rely on them for access
  control.

## Data

- No PHI/PII in logs; the placeholder logger is silent by default.
- Transport: HTTPS/TLS everywhere; tokens stored via the secure storage
  abstraction once implemented.

## Dependency hygiene

- Workspace resolution is committed (`pubspec.lock`) for reproducibility.
- Review transitive dependencies before adding new packages.

## Placeholders

All current implementations are scaffolding; auth deliberately throws
`UnimplementedError` so no fake sign-in can be mistaken for production.
