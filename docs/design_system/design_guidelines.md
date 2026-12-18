# Design Guidelines

`gldesign` is the single source of truth; `glui` consumes it; apps must
not hardcode styling values.

## Tokens

- **Colors** (`GlColors`): brand teal palette, semantic (success, warning,
  danger, info), CGM ranges and light/dark neutrals.
- **Typography** (`GlTypography`): Inter family, 15-step Material type
  scale, weights and line heights.
- **Spacing** (`GlSpacing`): 4 / 8 / 12 / 16 / 24 / 32 / 48.
- **Radius** (`GlRadius`): 8 / 12 / 16 / 24 / 999.
- **Shadows** (`GlShadows`), **Sizes** (`GlSizes`), **Opacity**
  (`GlOpacity`).

## Themes

`GlTheme.light()` / `GlTheme.dark()` produce a complete `ThemeData`
(ColorScheme, text theme, component themes) and attach the `GlPalette`
theme extension for semantic colors. Apps may apply brand-specific
`copyWith` overrides while consuming the same tokens.

## Responsive

`GlBreakpoints`: mobile < 600, tablet 600–1023, desktop >= 1024.
`GlResponsiveBuilder` switches builders per bucket; navigation uses the
bottom bar on mobile and a rail on tablet/desktop.

## Rules

1. Never hardcode colors, paddings, radii or text styles in app widgets.
2. Use `context.glPalette` for semantic colors, never raw hex values.
3. Components take strings as parameters (localized by apps).
