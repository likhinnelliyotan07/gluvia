/// Public API for the app-local doctor_management feature.
library;

export 'data/datasources/doctor_management_remote_datasource.dart';
export 'data/repositories/doctor_management_repository_impl.dart';
export 'domain/entities/managed_doctor.dart';
export 'domain/repositories/doctor_management_repository.dart';
export 'domain/usecases/get_managed_doctors.dart';
export 'domain/usecases/update_managed_doctor.dart';
export 'presentation/view/doctor_management_page.dart';
export 'presentation/view_model/doctor_management_cubit.dart';
export 'presentation/view_model/doctor_management_state.dart';
export 'presentation/widgets/managed_doctor_card.dart';
