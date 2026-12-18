/// Public API for the health_plans shared feature package.
///
/// Applications consume the domain layer, repository implementations and
/// the view model; screens and navigation stay app-owned.
library;

export 'src/domain/entities/health_plan.dart';
export 'src/domain/repositories/health_plans_repository.dart';
export 'src/domain/usecases/get_health_plans.dart';
export 'src/domain/usecases/create_health_plan.dart';
export 'src/data/datasources/health_plans_remote_datasource.dart';
export 'src/data/datasources/health_plans_local_datasource.dart';
export 'src/data/models/health_plan_model.dart';
export 'src/data/repositories/health_plans_repository_impl.dart';
export 'src/presentation/view_model/health_plans_cubit.dart';
export 'src/presentation/view_model/health_plans_state.dart';
export 'src/presentation/widgets/health_plan_card.dart';

// NOTE: presentation/view/health_plans_page.dart is intentionally NOT exported;
// applications own their screens and navigation.
