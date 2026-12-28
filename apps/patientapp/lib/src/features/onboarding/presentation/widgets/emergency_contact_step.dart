import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glconstants/glconstants.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';

import '../view_model/onboarding_cubit.dart';
import '../view_model/onboarding_state.dart';
import 'onboarding_chrome.dart';

/// Step 3: Emergency Contact Name, Relationship, Phone, Notes & Submit.
class EmergencyContactStep extends StatelessWidget {
  /// Creates Step 3.
  const EmergencyContactStep({
    super.key,
    required this.onComplete,
    required this.onBack,
  });

  final VoidCallback onComplete;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final dims = GlDimensions.of(context);
    final l10n = GlJsonLocalizations.of(context);
    final splashTheme = GlSplashThemeExtension.of(context);
    final cubit = context.read<OnboardingCubit>();

    final relationships = [
      ('spouse', l10n.translate('onboardingRelSpouse')),
      ('parent', l10n.translate('onboardingRelParent')),
      ('sibling', l10n.translate('onboardingRelSibling')),
      ('child', l10n.translate('onboardingRelChild')),
      ('friend', l10n.translate('onboardingRelFriend')),
      ('other', l10n.translate('onboardingRelOther')),
    ];

    return BlocBuilder<OnboardingCubit, OnboardingState>(
      builder: (context, state) {
        final submitting = state.status == OnboardingStatus.submitting;
        return Column(
          children: [
            const OnboardingStepDots(activeStep: 2),
            SizedBox(height: dims.spacingMd),
            Text(
              l10n.translate('onboardingStep3Title'),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: dims.authHeadingFontSize - 1,
                fontWeight: FontWeight.w800,
                color: splashTheme.taglineColor,
              ),
            ),
            SizedBox(height: dims.spacingXs),
            Text(
              l10n.translate('onboardingStep3Subtitle'),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13.5,
                color: splashTheme.descriptionColor,
              ),
            ),
            SizedBox(height: dims.spacingMd),
            _SecurityInfoBanner(
              text: l10n.translate('onboardingEmergencyBanner'),
              splashTheme: splashTheme,
            ),
            SizedBox(height: dims.spacingMd),
            OnboardingFieldLabel(
              label: l10n.translate('onboardingEmergencyNameLabel'),
            ),
            SizedBox(height: dims.spacingXs + 2),
            OnboardingIconField(
              icon: Icons.person_outline,
              hintText: l10n.translate('onboardingEmergencyNameHint'),
              initialValue: state.emergencyContactNameInput,
              onChanged: cubit.emergencyContactNameChanged,
            ),
            SizedBox(height: dims.spacingSm + 4),
            OnboardingFieldLabel(
              label: l10n.translate('onboardingRelationshipLabel'),
            ),
            SizedBox(height: dims.spacingXs + 2),
            _RelationshipDropdown(
              hint: l10n.translate('onboardingRelationshipHint'),
              value: state.emergencyRelationshipInput,
              items: relationships,
              onChanged: cubit.emergencyRelationshipChanged,
            ),
            SizedBox(height: dims.spacingSm + 4),
            OnboardingFieldLabel(
              label: l10n.translate('onboardingPhoneLabel'),
            ),
            SizedBox(height: dims.spacingXs + 2),
            OnboardingIconField(
              icon: Icons.phone_outlined,
              hintText: l10n.translate('onboardingPhoneHint'),
              initialValue: state.emergencyContactPhoneInput,
              keyboardType: TextInputType.phone,
              onChanged: cubit.emergencyContactPhoneChanged,
            ),
            SizedBox(height: dims.spacingSm + 4),
            OnboardingFieldLabel(
              label: l10n.translate('onboardingEmergencyNotesLabel'),
              requiredField: false,
            ),
            SizedBox(height: dims.spacingXs + 2),
            OnboardingIconField(
              icon: Icons.note_alt_outlined,
              hintText: l10n.translate('onboardingEmergencyNotesHint'),
              initialValue: state.emergencyNotesInput,
              onChanged: cubit.emergencyNotesChanged,
            ),
            SizedBox(height: dims.spacingLg),
            GlAuthPrimaryButton(
              label: l10n.translate('onboardingComplete'),
              isLoading: submitting,
              onPressed: onComplete,
            ),
            SizedBox(height: dims.spacingSm),
            TextButton.icon(
              onPressed: onBack,
              icon: const Icon(Icons.arrow_back, size: 16),
              label: Text(l10n.translate('onboardingBack')),
            ),
            SizedBox(height: dims.spacingSm),
            _TogetherFooter(
              tagline: l10n.translate('onboardingTogetherTagline'),
              splashTheme: splashTheme,
            ),
          ],
        );
      },
    );
  }
}

class _SecurityInfoBanner extends StatelessWidget {
  const _SecurityInfoBanner({required this.text, required this.splashTheme});

  final String text;
  final GlSplashThemeExtension splashTheme;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: splashTheme.blobColor1.withValues(alpha: 0.65),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(Icons.shield, size: 22, color: splashTheme.buttonBackground),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 12.5,
                color: splashTheme.taglineColor,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RelationshipDropdown extends StatelessWidget {
  const _RelationshipDropdown({
    required this.hint,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  final String hint;
  final String? value;
  final List<(String, String)> items;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    final dims = GlDimensions.of(context);
    final scheme = Theme.of(context).colorScheme;
    final splashTheme = GlSplashThemeExtension.of(context);

    return DropdownButtonFormField<String>(
      initialValue: value,
      hint: Text(hint),
      onChanged: onChanged,
      decoration: InputDecoration(
        filled: true,
        fillColor: scheme.surface.withValues(alpha: 0.96),
        prefixIcon: Container(
          margin: const EdgeInsets.all(6),
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: splashTheme.blobColor1.withValues(alpha: 0.65),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            Icons.people_outline,
            size: 18,
            color: splashTheme.titleColor,
          ),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(dims.authFieldRadius),
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(dims.authFieldRadius),
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),
      ),
      items: items
          .map((e) => DropdownMenuItem<String>(value: e.$1, child: Text(e.$2)))
          .toList(),
    );
  }
}

class _TogetherFooter extends StatelessWidget {
  const _TogetherFooter({required this.tagline, required this.splashTheme});

  final String tagline;
  final GlSplashThemeExtension splashTheme;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Image.asset(
            AssetConstants.onboardingFamilyIllustration,
            height: 112,
            fit: BoxFit.contain,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            '$tagline ❤️',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
              color: splashTheme.titleColor,
              height: 1.25,
            ),
          ),
        ),
      ],
    );
  }
}
