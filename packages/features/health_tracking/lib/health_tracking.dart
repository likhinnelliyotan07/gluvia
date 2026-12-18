/// Public API for the health_tracking shared feature package.
///
/// Applications consume the domain layer, repository implementations and
/// the view model; screens and navigation stay app-owned.
library;

export 'src/domain/entities/health_metric.dart';
export 'src/domain/repositories/health_tracking_repository.dart';
export 'src/domain/usecases/get_health_metrics.dart';
export 'src/domain/usecases/record_health_metric.dart';
export 'src/data/datasources/health_tracking_remote_datasource.dart';
export 'src/data/datasources/health_tracking_local_datasource.dart';
export 'src/data/models/health_metric_model.dart';
export 'src/data/repositories/health_tracking_repository_impl.dart';
export 'src/presentation/view_model/health_tracking_cubit.dart';
export 'src/presentation/view_model/health_tracking_state.dart';
export 'src/presentation/widgets/health_metric_card.dart';

// NOTE: presentation/view/health_tracking_page.dart is intentionally NOT exported;
// applications own their screens and navigation.
