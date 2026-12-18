# Security Guidelines

## Secrets

- No secrets in `glconstants`, code, or ARB files. Only the Supabase
  **publishable** key ships to clients. Resolution order:
  `--dart-define` (`GLUVIA_SUPABASE_URL`, `GLUVIA_SUPABASE_ANON_KEY`,
  `GLUVIA_ENV`) overrides the gitignored `.env` asset (see
  `.env.example`), which overrides the secure-storage cache.
- Real `.env` files are gitignored; only `.env.example` is committed.
- Service keys/credentials live exclusively in server/CI secret stores.

## Authorization

- The backend (Postgres RLS + edge functions) is the authority. UI/`glauth`
  permission checks are advisory only; never rely on them for access
  control.

## Data

- No PHI/PII in logs; the placeholder logger is silent by default.
- Transport: HTTPS/TLS everywhere; the Supabase auth session and resolved
  connection credentials are stored via the secure storage abstraction
  (`flutter_secure_storage` — Keychain/Keystore).

## Dependency hygiene

- Workspace resolution is committed (`pubspec.lock`) for reproducibility.
- Review transitive dependencies before adding new packages.

## Placeholders

All current implementations are scaffolding; auth deliberately throws
`UnimplementedError` so no fake sign-in can be mistaken for production.
