/// Public API for the appointments shared feature package.
///
/// Applications consume the domain layer, repository implementations and
/// the view model; screens and navigation stay app-owned.
library;

export 'src/domain/entities/appointment.dart';
export 'src/domain/repositories/appointments_repository.dart';
export 'src/domain/usecases/get_appointments.dart';
export 'src/domain/usecases/book_appointment.dart';
export 'src/data/datasources/appointments_remote_datasource.dart';
export 'src/data/datasources/appointments_local_datasource.dart';
export 'src/data/models/appointment_model.dart';
export 'src/data/repositories/appointments_repository_impl.dart';
export 'src/presentation/view_model/appointments_cubit.dart';
export 'src/presentation/view_model/appointments_state.dart';
export 'src/presentation/widgets/appointment_card.dart';

// NOTE: presentation/view/appointments_page.dart is intentionally NOT exported;
// applications own their screens and navigation.
