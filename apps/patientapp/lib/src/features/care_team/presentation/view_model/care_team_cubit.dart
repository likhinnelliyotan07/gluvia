import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glcore/glcore.dart';

import '../../domain/entities/care_team_member.dart';
import '../../domain/repositories/care_team_repository.dart';
import 'care_team_state.dart';

/// View model for the care_team feature.
class CareTeamCubit extends Cubit<CareTeamState> {
  /// Creates the cubit.
  CareTeamCubit({required CareTeamRepository repository})
      : _repository = repository,
        super(const CareTeamState());

  final CareTeamRepository _repository;

  /// Loads the available CareTeamMembers.
  Future<void> load() async {
    emit(state.copyWith(status: CareTeamStatus.loading));
    try {
      final items = await _repository.getCareTeamMembers();
      emit(state.copyWith(status: CareTeamStatus.success, items: items));
    } on Failure catch (error) {
      emit(
        state.copyWith(
          status: CareTeamStatus.failure,
          errorMessage: error.message,
        ),
      );
    }
  }

  /// UpdateCareTeamMember.
  Future<void> updateCareTeamMember(CareTeamMember careTeamMember) async {
    // TODO(care_team): emit progress states and reload after mutation.
    await _repository.updateCareTeamMember(careTeamMember);
  }
}
