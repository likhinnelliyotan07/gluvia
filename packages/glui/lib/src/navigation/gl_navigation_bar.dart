import 'package:flutter/material.dart';
import 'package:gldesign/gldesign.dart';

import 'gl_nav_destination.dart';

/// Bottom navigation bar for mobile layouts.
///
/// Rendered as a floating rounded bar: the selected destination gets an
/// animated pill behind its icon, an emphasized label and the primary
/// color; unselected destinations are muted.
class GlNavigationBar extends StatelessWidget {
  /// Creates a navigation bar.
  const GlNavigationBar({
    super.key,
    required this.destinations,
    required this.selectedIndex,
    this.onDestinationSelected,
  });

  /// Destinations (labels are localized by the caller).
  final List<GlNavDestination> destinations;

  /// Selected index.
  final int selectedIndex;

  /// Selection callback.
  final ValueChanged<int>? onDestinationSelected;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 0, 12, 10),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.4)),
        boxShadow: [
          BoxShadow(
            color: scheme.shadow.withValues(alpha: 0.12),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        minimum: const EdgeInsets.symmetric(vertical: 6),
        child: SizedBox(
          height: 66,
          child: Row(
            children: [
              for (var i = 0; i < destinations.length; i++)
                Expanded(
                  child: _GlNavItem(
                    destination: destinations[i],
                    selected: i == selectedIndex,
                    onTap: onDestinationSelected == null
                        ? null
                        : () => onDestinationSelected!(i),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GlNavItem extends StatelessWidget {
  const _GlNavItem({
    required this.destination,
    required this.selected,
    this.onTap,
  });

  final GlNavDestination destination;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 5),
            decoration: BoxDecoration(
              color: selected
                  ? scheme.primaryContainer.withValues(alpha: 0.9)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Icon(
              selected ? destination.selectedIcon : destination.icon,
              color: selected ? scheme.primary : scheme.onSurfaceVariant,
              size: GlSizes.iconMd,
            ),
          ),
          const SizedBox(height: 2),
          AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 220),
            style: textTheme.labelSmall?.copyWith(
                  fontSize: 11,
                  color: selected ? scheme.primary : scheme.onSurfaceVariant,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                ) ??
                const TextStyle(fontSize: 11),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            child: Text(destination.label),
          ),
        ],
      ),
    );
  }
}
