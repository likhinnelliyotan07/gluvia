import 'dart:typed_data';

import 'package:glcore/glcore.dart';
import 'package:glnetwork/glnetwork.dart';

import '../../domain/entities/onboarding_options.dart';
import '../../domain/entities/patient_onboarding_data.dart';
import '../../domain/repositories/onboarding_repository.dart';
import '../datasources/onboarding_remote_datasource.dart';

/// Implementation of [OnboardingRepository].
class OnboardingRepositoryImpl implements OnboardingRepository {
  /// Creates the repository.
  OnboardingRepositoryImpl({required OnboardingRemoteDatasource remote})
      : _remote = remote;

  final OnboardingRemoteDatasource _remote;

  @override
  Future<OnboardingOptions> getOnboardingOptions() async {
    try {
      return await _remote.fetchOptions();
    } on NetworkException catch (error) {
      throw NetworkFailure(message: error.message, code: error.code);
    }
  }

  @override
  Future<String> uploadAvatar({
    required Uint8List bytes,
    required String fileName,
  }) async {
    try {
      return await _remote.uploadAvatar(bytes: bytes, fileName: fileName);
    } on NetworkException catch (error) {
      throw NetworkFailure(message: error.message, code: error.code);
    }
  }

  @override
  Future<bool> isOnboardingCompleted() async {
    try {
      return await _remote.isOnboardingCompleted();
    } on NetworkException catch (error) {
      throw NetworkFailure(message: error.message, code: error.code);
    }
  }

  @override
  Future<void> submitOnboarding(PatientOnboardingData data) async {
    try {
      await _remote.persist(data);
    } on NetworkException catch (error) {
      throw NetworkFailure(message: error.message, code: error.code);
    }
  }
}
