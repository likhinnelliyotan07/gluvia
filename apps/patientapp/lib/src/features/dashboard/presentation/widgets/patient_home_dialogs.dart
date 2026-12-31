import 'package:flutter/material.dart';
import 'package:gldesign/gldesign.dart';

/// Dialog to update current weight, target weight, and activity level.
Future<void> showWeightTargetDialog(
  BuildContext context, {
  double? initialWeight,
  double? initialTargetWeight,
  String initialActivity = 'moderate',
  required void Function(double weight, double targetWeight, String activity)
      onSave,
}) {
  final weightCtrl = TextEditingController(
    text: initialWeight?.toStringAsFixed(1) ?? '',
  );
  final targetCtrl = TextEditingController(
    text: initialTargetWeight?.toStringAsFixed(1) ?? '',
  );
  var activity = initialActivity;

  return showDialog<void>(
    context: context,
    builder: (dialogContext) {
      final l10n = GlJsonLocalizations.of(context);
      return StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text(l10n.translate('homeWeightCard')),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: weightCtrl,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  labelText: '${l10n.translate('homeCurrentWeight')} (kg)',
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: targetCtrl,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  labelText: '${l10n.translate('homeTargetWeight')} (kg)',
                ),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: activity,
                decoration: InputDecoration(
                  labelText: l10n.translate('homeActivityLevel'),
                ),
                items: const [
                  DropdownMenuItem(
                      value: 'sedentary', child: Text('Sedentary')),
                  DropdownMenuItem(value: 'light', child: Text('Light')),
                  DropdownMenuItem(value: 'moderate', child: Text('Moderate')),
                  DropdownMenuItem(value: 'active', child: Text('Active')),
                ],
                onChanged: (v) {
                  if (v != null) setState(() => activity = v);
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(l10n.translate('homeCancel')),
            ),
            FilledButton(
              onPressed: () {
                final w = double.tryParse(weightCtrl.text.trim());
                final t = double.tryParse(targetCtrl.text.trim());
                if (w != null && w > 0 && t != null && t > 0) {
                  onSave(w, t, activity);
                  Navigator.of(dialogContext).pop();
                }
              },
              child: Text(l10n.translate('homeSave')),
            ),
          ],
        ),
      );
    },
  );
}

/// Dialog to log a blood glucose reading (`mg/dL`).
Future<void> showLogGlucoseDialog(
  BuildContext context, {
  required void Function(double valueMgDl, String readingType) onSave,
}) {
  final ctrl = TextEditingController();
  var readingType = 'random';

  return showDialog<void>(
    context: context,
    builder: (dialogContext) {
      final l10n = GlJsonLocalizations.of(context);
      return StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text(l10n.translate('homeGlucoseCard')),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: ctrl,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(labelText: 'mg/dL'),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: readingType,
                items: const [
                  DropdownMenuItem(value: 'fasting', child: Text('Fasting')),
                  DropdownMenuItem(
                      value: 'post_meal', child: Text('Post-Meal')),
                  DropdownMenuItem(value: 'random', child: Text('Random')),
                ],
                onChanged: (v) {
                  if (v != null) setState(() => readingType = v);
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(l10n.translate('homeCancel')),
            ),
            FilledButton(
              onPressed: () {
                final val = double.tryParse(ctrl.text.trim());
                if (val != null && val > 0) {
                  onSave(val, readingType);
                  Navigator.of(dialogContext).pop();
                }
              },
              child: Text(l10n.translate('homeSave')),
            ),
          ],
        ),
      );
    },
  );
}
