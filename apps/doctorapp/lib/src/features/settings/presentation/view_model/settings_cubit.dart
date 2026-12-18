import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glcore/glcore.dart';

import '../../domain/entities/user_preferences.dart';
import '../../domain/repositories/settings_repository.dart';
import 'settings_state.dart';

/// View model for the settings feature.
class SettingsCubit extends Cubit<SettingsState> {
  /// Creates the cubit.
  SettingsCubit({required SettingsRepository repository})
      : _repository = repository,
        super(const SettingsState());

  final SettingsRepository _repository;

  /// Loads the available UserPreferences.
  Future<void> load() async {
    emit(state.copyWith(status: SettingsStatus.loading));
    try {
      final items = await _repository.getUserPreferences();
      emit(state.copyWith(status: SettingsStatus.success, items: items));
    } on Failure catch (error) {
      emit(
        state.copyWith(
          status: SettingsStatus.failure,
          errorMessage: error.message,
        ),
      );
    }
  }

  /// UpdateUserPreferences.
  Future<void> updateUserPreferences(UserPreferences userPreferences) async {
    // TODO(settings): emit progress states and reload after mutation.
    await _repository.updateUserPreferences(userPreferences);
  }
}
