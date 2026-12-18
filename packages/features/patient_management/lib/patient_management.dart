/// Public API for the patient_management shared feature package.
///
/// Applications consume the domain layer, repository implementations and
/// the view model; screens and navigation stay app-owned.
library;

export 'src/domain/entities/patient_profile.dart';
export 'src/domain/repositories/patient_management_repository.dart';
export 'src/domain/usecases/get_patient_profiles.dart';
export 'src/domain/usecases/save_patient_profile.dart';
export 'src/data/datasources/patient_management_remote_datasource.dart';
export 'src/data/datasources/patient_management_local_datasource.dart';
export 'src/data/models/patient_profile_model.dart';
export 'src/data/repositories/patient_management_repository_impl.dart';
export 'src/presentation/view_model/patient_management_cubit.dart';
export 'src/presentation/view_model/patient_management_state.dart';
export 'src/presentation/widgets/patient_profile_card.dart';

// NOTE: presentation/view/patient_management_page.dart is intentionally NOT exported;
// applications own their screens and navigation.
