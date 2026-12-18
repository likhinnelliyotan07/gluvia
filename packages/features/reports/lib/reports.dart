/// Public API for the reports shared feature package.
///
/// Applications consume the domain layer, repository implementations and
/// the view model; screens and navigation stay app-owned.
library;

export 'src/domain/entities/health_report.dart';
export 'src/domain/repositories/reports_repository.dart';
export 'src/domain/usecases/get_reports.dart';
export 'src/domain/usecases/export_report.dart';
export 'src/data/datasources/reports_remote_datasource.dart';
export 'src/data/datasources/reports_local_datasource.dart';
export 'src/data/models/health_report_model.dart';
export 'src/data/repositories/reports_repository_impl.dart';
export 'src/presentation/view_model/reports_cubit.dart';
export 'src/presentation/view_model/reports_state.dart';
export 'src/presentation/widgets/health_report_card.dart';

// NOTE: presentation/view/reports_page.dart is intentionally NOT exported;
// applications own their screens and navigation.
