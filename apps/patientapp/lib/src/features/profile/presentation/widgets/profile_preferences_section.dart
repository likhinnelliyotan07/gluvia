import 'package:flutter/material.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';

import '../../../../app/app.dart';
import '../../../../app/app_theme.dart';

/// Appearance (theme) and language preferences.
///
/// Switching happens through the global controllers the root app widget
/// already listens to, so changes apply instantly.
class ProfilePreferencesSection extends StatelessWidget {
  /// Creates the section.
  const ProfilePreferencesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final json = GlJsonLocalizations.of(context);
    return GlCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            json.translate('profilePreferences'),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: GlSpacing.md),
          ListenableBuilder(
            listenable: PatientAppTheme.controller,
            builder: (context, _) => _ThemeSelector(
              current: PatientAppTheme.controller.themeMode,
              onSelected: PatientAppTheme.controller.setThemeMode,
            ),
          ),
          const SizedBox(height: GlSpacing.md),
          ListenableBuilder(
            listenable: GluviaConnectApp.localeController,
            builder: (context, _) => _LanguageSelector(
              current: GluviaConnectApp.localeController.locale.languageCode,
              onSelected: (code) => GluviaConnectApp.localeController.setLocale(
                Locale(code),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ThemeSelector extends StatelessWidget {
  const _ThemeSelector({required this.current, required this.onSelected});

  final ThemeMode current;
  final ValueChanged<ThemeMode> onSelected;

  @override
  Widget build(BuildContext context) {
    final json = GlJsonLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: GlSpacing.sm),
          child: Text(
            json.translate('profileAppearance'),
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
          ),
        ),
        SegmentedButton<ThemeMode>(
          segments: [
            ButtonSegment(
              value: ThemeMode.light,
              icon: const Icon(Icons.light_mode_outlined),
              label: Text(json.translate('profileThemeLight')),
            ),
            ButtonSegment(
              value: ThemeMode.dark,
              icon: const Icon(Icons.dark_mode_outlined),
              label: Text(json.translate('profileThemeDark')),
            ),
            ButtonSegment(
              value: ThemeMode.system,
              icon: const Icon(Icons.settings_suggest_outlined),
              label: Text(json.translate('profileThemeSystem')),
            ),
          ],
          selected: {current},
          onSelectionChanged: (selection) => onSelected(selection.first),
          showSelectedIcon: false,
        ),
      ],
    );
  }
}

class _LanguageSelector extends StatelessWidget {
  const _LanguageSelector({required this.current, required this.onSelected});

  final String current;
  final ValueChanged<String> onSelected;

  static const List<(String, String, String)> _languages = [
    ('en', 'English', '🇬🇧'),
    ('hi', 'हिन्दी', '🇮🇳'),
    ('ml', 'മലയാളം', '🇮🇳'),
  ];

  @override
  Widget build(BuildContext context) {
    final json = GlJsonLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: GlSpacing.sm),
          child: Text(
            json.translate('profileLanguage'),
            style: textTheme.bodySmall?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
        ),
        Row(
          children: [
            for (final (code, name, flag) in _languages)
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    right: code == _languages.last.$1 ? 0 : GlSpacing.sm,
                  ),
                  child: _LanguageOption(
                    flag: flag,
                    name: name,
                    selected: current == code,
                    onTap: () => onSelected(code),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class _LanguageOption extends StatelessWidget {
  const _LanguageOption({
    required this.flag,
    required this.name,
    required this.selected,
    required this.onTap,
  });

  final String flag;
  final String name;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        color: selected ? scheme.primaryContainer : scheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: selected ? scheme.primary : scheme.outlineVariant,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: GlSpacing.md),
          child: Column(
            children: [
              Text(flag, style: const TextStyle(fontSize: 20)),
              const SizedBox(height: 2),
              Text(
                name,
                style: textTheme.labelSmall?.copyWith(
                  color: selected ? scheme.primary : scheme.onSurfaceVariant,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
