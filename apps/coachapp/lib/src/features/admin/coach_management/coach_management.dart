/// Public API for the app-local coach_management feature.
library;

export 'data/datasources/coach_management_remote_datasource.dart';
export 'data/repositories/coach_management_repository_impl.dart';
export 'domain/entities/managed_coach.dart';
export 'domain/repositories/coach_management_repository.dart';
export 'domain/usecases/get_managed_coaches.dart';
export 'domain/usecases/update_managed_coach.dart';
export 'presentation/view/coach_management_page.dart';
export 'presentation/view_model/coach_management_cubit.dart';
export 'presentation/view_model/coach_management_state.dart';
export 'presentation/widgets/managed_coach_card.dart';
