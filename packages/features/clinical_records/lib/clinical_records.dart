/// Public API for the clinical_records shared feature package.
///
/// Applications consume the domain layer, repository implementations and
/// the view model; screens and navigation stay app-owned.
library;

export 'src/domain/entities/clinical_record.dart';
export 'src/domain/repositories/clinical_records_repository.dart';
export 'src/domain/usecases/get_clinical_records.dart';
export 'src/domain/usecases/save_clinical_record.dart';
export 'src/data/datasources/clinical_records_remote_datasource.dart';
export 'src/data/datasources/clinical_records_local_datasource.dart';
export 'src/data/models/clinical_record_model.dart';
export 'src/data/repositories/clinical_records_repository_impl.dart';
export 'src/presentation/view_model/clinical_records_cubit.dart';
export 'src/presentation/view_model/clinical_records_state.dart';
export 'src/presentation/widgets/clinical_record_card.dart';

// NOTE: presentation/view/clinical_records_page.dart is intentionally NOT exported;
// applications own their screens and navigation.
