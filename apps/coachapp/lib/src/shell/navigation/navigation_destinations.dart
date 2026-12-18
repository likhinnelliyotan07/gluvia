import 'package:flutter/material.dart';
import 'package:glui/glui.dart';

import '../../core/extensions/context_extensions.dart';

/// Bottom navigation / rail destinations for Gluvia Care.
List<GlNavDestination> buildNavigationDestinations(BuildContext context) {
  final l10n = context.l10n;
  return [
    GlNavDestination(
      label: l10n.featureDashboardTitle,
      icon: Icons.dashboard_outlined,
      selectedIcon: Icons.dashboard,
    ),
    GlNavDestination(
      label: l10n.featureHealthCoachPatientsTitle,
      icon: Icons.people_outline,
      selectedIcon: Icons.people,
    ),
    GlNavDestination(
      label: l10n.featureAppointmentsTitle,
      icon: Icons.event_outlined,
      selectedIcon: Icons.event,
    ),
    GlNavDestination(
      label: l10n.featureMessagingTitle,
      icon: Icons.chat_outlined,
      selectedIcon: Icons.chat,
    ),
    GlNavDestination(
      label: l10n.featureSettingsTitle,
      icon: Icons.settings_outlined,
      selectedIcon: Icons.settings,
    ),
  ];
}
