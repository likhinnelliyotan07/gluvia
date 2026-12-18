/// Public API for the cgm shared feature package.
///
/// Applications consume the domain layer, repository implementations and
/// the view model; screens and navigation stay app-owned.
library;

export 'src/domain/entities/glucose_reading.dart';
export 'src/domain/entities/cgm_device.dart';
export 'src/domain/repositories/cgm_repository.dart';
export 'src/domain/usecases/get_latest_glucose.dart';
export 'src/domain/usecases/get_glucose_history.dart';
export 'src/domain/usecases/connect_cgm_device.dart';
export 'src/data/datasources/cgm_remote_datasource.dart';
export 'src/data/datasources/cgm_local_datasource.dart';
export 'src/data/models/glucose_reading_model.dart';
export 'src/data/models/cgm_device_model.dart';
export 'src/data/repositories/cgm_repository_impl.dart';
export 'src/presentation/view_model/cgm_cubit.dart';
export 'src/presentation/view_model/cgm_state.dart';
export 'src/presentation/widgets/glucose_chart.dart';
export 'src/presentation/widgets/glucose_summary_card.dart';
export 'src/presentation/widgets/device_status_card.dart';

// NOTE: presentation/view/* pages are intentionally NOT exported;
// applications own their screens and navigation.
