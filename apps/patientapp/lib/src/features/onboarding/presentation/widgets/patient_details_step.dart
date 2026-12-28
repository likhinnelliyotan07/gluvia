import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';
import 'package:image_picker/image_picker.dart';

import '../view_model/onboarding_cubit.dart';
import '../view_model/onboarding_state.dart';
import 'onboarding_chrome.dart';

/// Step 1: Profile photo, Age, Weight, and Height.
class PatientDetailsStep extends StatelessWidget {
  /// Creates Step 1.
  const PatientDetailsStep({super.key, required this.onNext});

  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final dims = GlDimensions.of(context);
    final l10n = GlJsonLocalizations.of(context);
    final splashTheme = GlSplashThemeExtension.of(context);
    final cubit = context.read<OnboardingCubit>();

    return BlocBuilder<OnboardingCubit, OnboardingState>(
      builder: (context, state) {
        return Column(
          children: [
            GlSplashBrandMark(
              variant: GlSplashBrandVariant.patientHeart,
              size: dims.authLogoSize,
              primaryColor: splashTheme.logoPrimary,
              secondaryColor: splashTheme.logoSecondary,
            ),
            SizedBox(height: dims.spacingXs),
            RichText(
              text: TextSpan(
                style: TextStyle(
                  fontSize: dims.authBrandFontSize - 2,
                  fontWeight: FontWeight.w800,
                ),
                children: [
                  TextSpan(
                    text: '${l10n.authBrandPrefix} ',
                    style: TextStyle(color: splashTheme.taglineColor),
                  ),
                  TextSpan(
                    text: l10n.authBrandSuffix,
                    style: TextStyle(color: splashTheme.titleColor),
                  ),
                ],
              ),
            ),
            SizedBox(height: dims.spacingSm),
            Text(
              l10n.translate('onboardingStep1Title'),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: dims.authHeadingFontSize - 2,
                fontWeight: FontWeight.w800,
                color: splashTheme.taglineColor,
              ),
            ),
            SizedBox(height: dims.spacingXs),
            Text(
              l10n.translate('onboardingStep1Subtitle'),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13.5,
                color: splashTheme.descriptionColor,
              ),
            ),
            SizedBox(height: dims.spacingMd),
            const OnboardingStepDots(activeStep: 0),
            SizedBox(height: dims.spacingMd),
            _AvatarPlaceholder(
              splashTheme: splashTheme,
              avatarBytes: state.avatarBytes,
              onTap: () => _pickAvatar(cubit),
            ),
            SizedBox(height: dims.spacingSm),
            Text(
              l10n.translate('onboardingPhotoTitle'),
              style: TextStyle(
                fontWeight: FontWeight.w700,
                color: splashTheme.taglineColor,
              ),
            ),
            Text(
              l10n.translate('onboardingPhotoHint'),
              style: TextStyle(
                fontSize: 12.5,
                color: splashTheme.descriptionColor,
              ),
            ),
            SizedBox(height: dims.spacingMd),
            OnboardingFieldLabel(label: l10n.translate('onboardingAgeLabel')),
            SizedBox(height: dims.spacingXs + 2),
            OnboardingIconField(
              icon: Icons.calendar_today_outlined,
              hintText: l10n.translate('onboardingAgeHint'),
              unitText: l10n.translate('onboardingAgeUnit'),
              initialValue: state.ageInput,
              keyboardType: TextInputType.number,
              onChanged: cubit.ageChanged,
            ),
            SizedBox(height: dims.spacingSm + 4),
            OnboardingFieldLabel(
                label: l10n.translate('onboardingWeightLabel')),
            SizedBox(height: dims.spacingXs + 2),
            OnboardingIconField(
              icon: Icons.monitor_weight_outlined,
              hintText: l10n.translate('onboardingWeightHint'),
              unitText: l10n.translate('onboardingWeightUnit'),
              initialValue: state.weightInput,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              onChanged: cubit.weightChanged,
            ),
            SizedBox(height: dims.spacingSm + 4),
            OnboardingFieldLabel(
                label: l10n.translate('onboardingHeightLabel')),
            SizedBox(height: dims.spacingXs + 2),
            OnboardingIconField(
              icon: Icons.height,
              hintText: l10n.translate('onboardingHeightHint'),
              unitText: l10n.translate('onboardingHeightUnit'),
              initialValue: state.heightInput,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              onChanged: cubit.heightChanged,
            ),
            SizedBox(height: dims.spacingLg),
            GlAuthPrimaryButton(
              label: l10n.translate('onboardingNext'),
              onPressed: onNext,
            ),
            SizedBox(height: dims.spacingSm + 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.verified_user_outlined,
                  size: 16,
                  color: splashTheme.logoSecondary,
                ),
                const SizedBox(width: 6),
                Text(
                  l10n.translate('onboardingSecureNote'),
                  style: TextStyle(
                    fontSize: 12.5,
                    color: splashTheme.descriptionColor,
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  Future<void> _pickAvatar(OnboardingCubit cubit) async {
    final file = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      maxWidth: 800,
      imageQuality: 85,
    );
    if (file == null) return;
    final bytes = await file.readAsBytes();
    cubit.avatarSelected(bytes, file.name);
  }
}

class _AvatarPlaceholder extends StatelessWidget {
  const _AvatarPlaceholder({
    required this.splashTheme,
    required this.avatarBytes,
    required this.onTap,
  });

  final GlSplashThemeExtension splashTheme;
  final Uint8List? avatarBytes;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          CircleAvatar(
            radius: 44,
            backgroundColor: splashTheme.blobColor1,
            backgroundImage:
                avatarBytes != null ? MemoryImage(avatarBytes!) : null,
            child: avatarBytes != null
                ? null
                : Icon(
                    Icons.person,
                    size: 48,
                    color: splashTheme.titleColor,
                  ),
          ),
          Positioned(
            right: -2,
            bottom: -2,
            child: CircleAvatar(
              radius: 15,
              backgroundColor: splashTheme.taglineColor,
              child:
                  const Icon(Icons.camera_alt, size: 15, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
