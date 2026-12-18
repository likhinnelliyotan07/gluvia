# glauth

Shared authentication feature: data sources, repository, session management and permission abstractions plus the global `AuthCubit`.

## Responsibilities

- Authentication contracts (sign in/out, restore, watch).
- Session persistence contract (`SessionManager`).
- Role-based permission abstraction (`PermissionService`) — the backend remains the authority.
- Global `AuthCubit`/`AuthState` view model used by all apps.

## Dependencies

- `glcore`
- `glconstants`
- `glstorage`
- `flutter_bloc`
- `get_it`

Dependency direction: this package must never depend on applications or feature packages.

All implementations are scaffolding placeholders with `TODO` markers; no production business logic is included.

