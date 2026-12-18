/// Public API for the workout_plans shared feature package.
///
/// Applications consume the domain layer, repository implementations and
/// the view model; screens and navigation stay app-owned.
library;

export 'src/domain/entities/workout_plan.dart';
export 'src/domain/repositories/workout_plans_repository.dart';
export 'src/domain/usecases/get_workout_plans.dart';
export 'src/domain/usecases/create_workout_plan.dart';
export 'src/data/datasources/workout_plans_remote_datasource.dart';
export 'src/data/datasources/workout_plans_local_datasource.dart';
export 'src/data/models/workout_plan_model.dart';
export 'src/data/repositories/workout_plans_repository_impl.dart';
export 'src/presentation/view_model/workout_plans_cubit.dart';
export 'src/presentation/view_model/workout_plans_state.dart';
export 'src/presentation/widgets/workout_plan_card.dart';

// NOTE: presentation/view/workout_plans_page.dart is intentionally NOT exported;
// applications own their screens and navigation.
