import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';

/// App-level context conveniences.
extension AppContextExtensions on BuildContext {
  /// Localized strings for the active locale.
  AppLocalizations get l10n => AppLocalizations.of(this);
}
