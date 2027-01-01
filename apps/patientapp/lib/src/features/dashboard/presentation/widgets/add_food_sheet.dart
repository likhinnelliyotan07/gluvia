import 'package:flutter/material.dart';
import 'package:gldesign/gldesign.dart';

import '../../domain/entities/patient_home_summary.dart';

/// Bottom sheet to search foods from `public.foods`, choose meal type &
/// servings, and log into `public.diet_logs`.
Future<void> showAddFoodSheet(
  BuildContext context, {
  required List<FoodItem> foods,
  required void Function(FoodItem food, String mealType, double servings)
      onAddFood,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => _AddFoodSheet(foods: foods, onAddFood: onAddFood),
  );
}

class _AddFoodSheet extends StatefulWidget {
  const _AddFoodSheet({required this.foods, required this.onAddFood});

  final List<FoodItem> foods;
  final void Function(FoodItem food, String mealType, double servings)
      onAddFood;

  @override
  State<_AddFoodSheet> createState() => _AddFoodSheetState();
}

class _AddFoodSheetState extends State<_AddFoodSheet> {
  String _query = '';
  String _mealType = 'breakfast';
  double _servings = 1.0;
  int? _expandedFoodIndex;

  @override
  Widget build(BuildContext context) {
    final l10n = GlJsonLocalizations.of(context);
    final dims = GlDimensions.of(context);
    final splashTheme = GlSplashThemeExtension.of(context);

    final filtered = widget.foods
        .where((f) => f.name.toLowerCase().contains(_query.toLowerCase()))
        .toList();

    final meals = [
      ('breakfast', l10n.translate('homeMealBreakfast')),
      ('lunch', l10n.translate('homeMealLunch')),
      ('dinner', l10n.translate('homeMealDinner')),
      ('snack', l10n.translate('homeMealSnack')),
    ];

    return Padding(
      padding: EdgeInsets.fromLTRB(
        dims.spacingMd,
        dims.spacingMd,
        dims.spacingMd,
        MediaQuery.viewInsetsOf(context).bottom + dims.spacingMd,
      ),
      child: SizedBox(
        height: 460,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.translate('homeAddFood'),
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: splashTheme.taglineColor,
              ),
            ),
            SizedBox(height: dims.spacingSm),
            Wrap(
              spacing: 8,
              children: meals.map((m) {
                final selected = _mealType == m.$1;
                return ChoiceChip(
                  label: Text(m.$2),
                  selected: selected,
                  onSelected: (_) => setState(() => _mealType = m.$1),
                );
              }).toList(),
            ),
            SizedBox(height: dims.spacingSm),
            Row(
              children: [
                Text(
                  '${l10n.translate('homeServings')}: ',
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                IconButton(
                  onPressed: _servings > 0.5
                      ? () => setState(() => _servings -= 0.5)
                      : null,
                  icon: const Icon(Icons.remove_circle_outline),
                ),
                Text(
                  '${_servings}x',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                IconButton(
                  onPressed: () => setState(() => _servings += 0.5),
                  icon: const Icon(Icons.add_circle_outline),
                ),
              ],
            ),
            TextField(
              onChanged: (v) => setState(() => _query = v),
              decoration: InputDecoration(
                hintText: l10n.translate('homeSearchFood'),
                prefixIcon: const Icon(Icons.search),
              ),
            ),
            SizedBox(height: dims.spacingSm),
            Expanded(
              child: ListView.builder(
                itemCount: filtered.length,
                itemBuilder: (context, index) {
                  final food = filtered[index];
                  final kcal = (food.calories * _servings).round();
                  final expanded = _expandedFoodIndex == index;
                  return Column(
                    children: [
                      ListTile(
                        title: Text(food.name),
                        subtitle: Text(
                          '${food.servingLabel} • $kcal kcal • '
                          'C ${(food.carbsG * _servings).round()}g  '
                          'P ${(food.proteinG * _servings).round()}g',
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (food.preparationMethod != null)
                              IconButton(
                                tooltip: l10n.translate(
                                  'homePreparationMethod',
                                ),
                                icon: Icon(
                                  expanded
                                      ? Icons.expand_less
                                      : Icons.menu_book_outlined,
                                  color: splashTheme.buttonBackground,
                                ),
                                onPressed: () => setState(
                                  () => _expandedFoodIndex =
                                      expanded ? null : index,
                                ),
                              ),
                            Icon(
                              Icons.add_circle,
                              color: splashTheme.buttonBackground,
                            ),
                          ],
                        ),
                        onTap: () {
                          widget.onAddFood(food, _mealType, _servings);
                          Navigator.of(context).pop();
                        },
                      ),
                      if (expanded && food.preparationMethod != null)
                        _PreparationMethodCard(text: food.preparationMethod!),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Expandable card showing how a food is prepared.
class _PreparationMethodCard extends StatelessWidget {
  const _PreparationMethodCard({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final json = GlJsonLocalizations.of(context);
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: scheme.secondaryContainer.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.restaurant_menu, size: 16, color: scheme.primary),
              const SizedBox(width: 6),
              Text(
                json.translate('homePreparationMethod'),
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: scheme.primary,
                      fontWeight: FontWeight.w700,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            text,
            style: Theme.of(context)
                .textTheme
                .bodySmall
                ?.copyWith(color: scheme.onSurface),
          ),
        ],
      ),
    );
  }
}
