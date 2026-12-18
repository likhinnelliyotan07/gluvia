/// Public API for the meal_plans shared feature package.
///
/// Applications consume the domain layer, repository implementations and
/// the view model; screens and navigation stay app-owned.
library;

export 'src/domain/entities/meal_plan.dart';
export 'src/domain/repositories/meal_plans_repository.dart';
export 'src/domain/usecases/get_meal_plans.dart';
export 'src/domain/usecases/create_meal_plan.dart';
export 'src/data/datasources/meal_plans_remote_datasource.dart';
export 'src/data/datasources/meal_plans_local_datasource.dart';
export 'src/data/models/meal_plan_model.dart';
export 'src/data/repositories/meal_plans_repository_impl.dart';
export 'src/presentation/view_model/meal_plans_cubit.dart';
export 'src/presentation/view_model/meal_plans_state.dart';
export 'src/presentation/widgets/meal_plan_card.dart';

// NOTE: presentation/view/meal_plans_page.dart is intentionally NOT exported;
// applications own their screens and navigation.
