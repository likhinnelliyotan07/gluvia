import 'package:flutter_test/flutter_test.dart';
import 'package:reports/reports.dart';

class _FakeRemoteDatasource implements ReportsRemoteDatasource {
  @override
  Future<List<HealthReportModel>> fetchReports() async => <HealthReportModel>[
        HealthReportModel(
          id: 'a',
          createdAt: DateTime(2026, 1, 1),
          updatedAt: DateTime(2026, 1, 2),
          title: 'First',
        ),
        HealthReportModel(
          id: 'b',
          createdAt: DateTime(2026, 1, 1),
          updatedAt: DateTime(2026, 1, 3),
          title: 'Second',
          description: 'Details',
        ),
      ];

  @override
  Future<void> exportReport(HealthReportModel model) async {}
}

void main() {
  test('repository maps models to entities', () async {
    final repository = ReportsRepositoryImpl(
      remote: _FakeRemoteDatasource(),
      local: ReportsLocalDatasourceImpl(),
    );
    final items = await repository.getReports();
    expect(items, hasLength(2));
    expect(items.first, isA<HealthReport>());
    expect(items.first.title, 'First');
  });

  test('cubit load reaches the success state', () async {
    final cubit = ReportsCubit(
      repository: ReportsRepositoryImpl(
        remote: _FakeRemoteDatasource(),
        local: ReportsLocalDatasourceImpl(),
      ),
    );
    await cubit.load();
    expect(cubit.state.status, ReportsStatus.success);
    expect(cubit.state.items, hasLength(2));
    await cubit.close();
  });
}
