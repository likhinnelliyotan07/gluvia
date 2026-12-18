/// Public API for the app-local consultations feature.
library;

export 'data/datasources/consultations_remote_datasource.dart';
export 'data/repositories/consultations_repository_impl.dart';
export 'domain/entities/consultation_record.dart';
export 'domain/repositories/consultations_repository.dart';
export 'domain/usecases/get_consultation_records.dart';
export 'domain/usecases/schedule_consultation.dart';
export 'presentation/view/consultations_page.dart';
export 'presentation/view_model/consultations_cubit.dart';
export 'presentation/view_model/consultations_state.dart';
export 'presentation/widgets/consultation_record_card.dart';
