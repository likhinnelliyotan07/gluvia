import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glcore/glcore.dart';

import '../../domain/entities/platform_report.dart';
import '../../domain/repositories/reports_repository.dart';
import 'reports_state.dart';

/// View model for the reports feature.
class ReportsCubit extends Cubit<ReportsState> {
  /// Creates the cubit.
  ReportsCubit({required ReportsRepository repository})
      : _repository = repository,
        super(const ReportsState());

  final ReportsRepository _repository;

  /// Loads the available PlatformReports.
  Future<void> load() async {
    emit(state.copyWith(status: ReportsStatus.loading));
    try {
      final items = await _repository.getPlatformReports();
      emit(state.copyWith(status: ReportsStatus.success, items: items));
    } on Failure catch (error) {
      emit(
        state.copyWith(
          status: ReportsStatus.failure,
          errorMessage: error.message,
        ),
      );
    }
  }

  /// ExportPlatformReport.
  Future<void> exportPlatformReport(PlatformReport platformReport) async {
    // TODO(reports): emit progress states and reload after mutation.
    await _repository.exportPlatformReport(platformReport);
  }
}
