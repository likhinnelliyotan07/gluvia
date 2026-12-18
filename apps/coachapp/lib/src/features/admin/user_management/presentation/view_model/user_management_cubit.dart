import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glcore/glcore.dart';

import '../../domain/entities/managed_user.dart';
import '../../domain/repositories/user_management_repository.dart';
import 'user_management_state.dart';

/// View model for the user_management feature.
class UserManagementCubit extends Cubit<UserManagementState> {
  /// Creates the cubit.
  UserManagementCubit({required UserManagementRepository repository})
      : _repository = repository,
        super(const UserManagementState());

  final UserManagementRepository _repository;

  /// Loads the available ManagedUsers.
  Future<void> load() async {
    emit(state.copyWith(status: UserManagementStatus.loading));
    try {
      final items = await _repository.getManagedUsers();
      emit(state.copyWith(status: UserManagementStatus.success, items: items));
    } on Failure catch (error) {
      emit(
        state.copyWith(
          status: UserManagementStatus.failure,
          errorMessage: error.message,
        ),
      );
    }
  }

  /// UpdateManagedUser.
  Future<void> updateManagedUser(ManagedUser managedUser) async {
    // TODO(user_management): emit progress states and reload after mutation.
    await _repository.updateManagedUser(managedUser);
  }
}
