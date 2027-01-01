import 'package:flutter/foundation.dart';

import '../../features/onboarding/domain/repositories/onboarding_repository.dart';

/// Tracks whether the signed-in patient has already completed onboarding
/// (`patients.onboarding_completed_at != null`) so returning users go straight
/// to the home screen instead of repeating onboarding on every login.
class OnboardingStatusController extends ChangeNotifier {
  /// Creates the controller.
  OnboardingStatusController({required OnboardingRepository repository})
      : _repository = repository;

  final OnboardingRepository _repository;

  bool? _isCompleted;
  bool _isChecking = false;

  /// `null` while unknown, `true` if onboarding is already completed,
  /// `false` if onboarding is still required.
  bool? get isCompleted => _isCompleted;

  /// Queries Supabase for `patients.onboarding_completed_at`.
  Future<void> refresh() async {
    if (_isChecking) return;
    _isChecking = true;
    try {
      _isCompleted = await _repository.isOnboardingCompleted();
    } catch (_) {
      _isCompleted ??= false;
    } finally {
      _isChecking = false;
      notifyListeners();
    }
  }

  /// Marks onboarding as completed locally (after submit or skip).
  void markCompleted() {
    if (_isCompleted == true) return;
    _isCompleted = true;
    notifyListeners();
  }

  /// Resets state on sign-out.
  void reset() {
    if (_isCompleted == null) return;
    _isCompleted = null;
    notifyListeners();
  }
}
