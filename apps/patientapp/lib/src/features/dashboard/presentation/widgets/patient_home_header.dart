import 'package:flutter/material.dart';
import 'package:glconstants/glconstants.dart';
import 'package:gldesign/gldesign.dart';
import 'package:glui/glui.dart';

/// Top header for the Patient Home Screen matching the Gluvia Connect design.
class PatientHomeHeader extends StatelessWidget {
  /// Creates a [PatientHomeHeader].
  const PatientHomeHeader({
    super.key,
    required this.fullName,
    this.avatarUrl,
    required this.onNotificationsTap,
    required this.onProfileTap,
  });

  final String fullName;
  final String? avatarUrl;
  final VoidCallback onNotificationsTap;
  final VoidCallback onProfileTap;

  @override
  Widget build(BuildContext context) {
    final splashTheme = GlSplashThemeExtension.of(context);
    final l10n = GlJsonLocalizations.of(context);
    final firstName = fullName.trim().split(RegExp(r'\s+')).first;
    final displayName = firstName.isEmpty ? 'there' : firstName;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned(
          right: 0,
          bottom: -8,
          child: IgnorePointer(
            child: ShaderMask(
              shaderCallback: (bounds) => const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.white, Colors.white, Colors.transparent],
                stops: [0.0, 0.72, 1.0],
              ).createShader(bounds),
              blendMode: BlendMode.dstIn,
              child: Image.asset(
                AssetConstants.onboardingFamilyIllustration,
                height: 112,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                GlSplashBrandMark(
                  variant: GlSplashBrandVariant.patientHeart,
                  size: 38,
                  primaryColor: splashTheme.logoPrimary,
                  secondaryColor: splashTheme.logoSecondary,
                ),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.authBrandPrefix,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: splashTheme.taglineColor,
                        height: 1.05,
                      ),
                    ),
                    Text(
                      l10n.authBrandSuffix,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: splashTheme.titleColor,
                        height: 1.05,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                IconButton(
                  onPressed: onNotificationsTap,
                  icon: Icon(
                    Icons.notifications_none_rounded,
                    color: splashTheme.taglineColor,
                  ),
                ),
                GestureDetector(
                  onTap: onProfileTap,
                  child: Stack(
                    children: [
                      CircleAvatar(
                        radius: 20,
                        backgroundColor: splashTheme.blobColor1,
                        backgroundImage:
                            avatarUrl != null ? NetworkImage(avatarUrl!) : null,
                        child: avatarUrl == null
                            ? Icon(Icons.person, color: splashTheme.titleColor)
                            : null,
                      ),
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: Container(
                          width: 11,
                          height: 11,
                          decoration: BoxDecoration(
                            color: splashTheme.logoSecondary,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 1.5),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              'Hello, $displayName! 👋',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: splashTheme.taglineColor,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              'Take charge of your health today',
              style: TextStyle(
                fontSize: 13.5,
                color: splashTheme.descriptionColor,
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ],
    );
  }
}
