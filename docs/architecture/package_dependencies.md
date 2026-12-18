# Package Dependencies

## Direction (strict, no cycles)

```text
apps (patientapp, doctorapp, coachapp)
  └── features/*  ──┐
      integrations/*─┤
      glauth ────────┤
      glui → gldesign
      glnetwork → glutils, glcore, glconstants
      glmodels → glcore, glconstants
      glstorage → glcore, glconstants
      glutils → glconstants
      glcore → equatable
      glconstants → (none)
```

Rules:

1. `gldesign` and `glconstants` depend on nothing local (leaf packages).
2. Feature packages may depend on glcore/gldesign/glui/glutils/glnetwork
   but never on apps, other features, or integrations (integration wiring
   happens through datasource implementations later).
3. `glauth` depends on storage/core only; apps register it.
4. Integration packages depend on glcore (contracts) only.
5. Apps depend on everything they compose; nothing depends on apps.

## Adding a dependency

- Ask whether the symbol belongs in an existing package first.
- Never introduce a dependency that would create a cycle.
- Bump versions in the single workspace resolution (root `pubspec.lock`
  is committed).
