import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glcore/glcore.dart';

import '../../domain/entities/care_plan.dart';
import '../../domain/repositories/care_plans_repository.dart';
import 'care_plans_state.dart';

/// View model for the care_plans feature.
class CarePlansCubit extends Cubit<CarePlansState> {
  /// Creates the cubit.
  CarePlansCubit({required CarePlansRepository repository})
      : _repository = repository,
        super(const CarePlansState());

  final CarePlansRepository _repository;

  /// Loads the available CarePlans.
  Future<void> load() async {
    emit(state.copyWith(status: CarePlansStatus.loading));
    try {
      final items = await _repository.getCarePlans();
      emit(state.copyWith(status: CarePlansStatus.success, items: items));
    } on Failure catch (error) {
      emit(
        state.copyWith(
          status: CarePlansStatus.failure,
          errorMessage: error.message,
        ),
      );
    }
  }

  /// SaveCarePlan.
  Future<void> saveCarePlan(CarePlan carePlan) async {
    // TODO(care_plans): emit progress states and reload after mutation.
    await _repository.saveCarePlan(carePlan);
  }
}
