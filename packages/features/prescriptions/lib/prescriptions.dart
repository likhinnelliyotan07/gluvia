/// Public API for the prescriptions shared feature package.
///
/// Applications consume the domain layer, repository implementations and
/// the view model; screens and navigation stay app-owned.
library;

export 'src/domain/entities/prescription.dart';
export 'src/domain/repositories/prescriptions_repository.dart';
export 'src/domain/usecases/get_prescriptions.dart';
export 'src/domain/usecases/issue_prescription.dart';
export 'src/data/datasources/prescriptions_remote_datasource.dart';
export 'src/data/datasources/prescriptions_local_datasource.dart';
export 'src/data/models/prescription_model.dart';
export 'src/data/repositories/prescriptions_repository_impl.dart';
export 'src/presentation/view_model/prescriptions_cubit.dart';
export 'src/presentation/view_model/prescriptions_state.dart';
export 'src/presentation/widgets/prescription_card.dart';

// NOTE: presentation/view/prescriptions_page.dart is intentionally NOT exported;
// applications own their screens and navigation.
