/// Public API for the app-local assignments feature.
library;

export 'data/datasources/assignments_remote_datasource.dart';
export 'data/repositories/assignments_repository_impl.dart';
export 'domain/entities/assignment_record.dart';
export 'domain/repositories/assignments_repository.dart';
export 'domain/usecases/get_assignment_records.dart';
export 'domain/usecases/create_assignment.dart';
export 'presentation/view/assignments_page.dart';
export 'presentation/view_model/assignments_cubit.dart';
export 'presentation/view_model/assignments_state.dart';
export 'presentation/widgets/assignment_record_card.dart';
