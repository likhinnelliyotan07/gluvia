import 'package:flutter_test/flutter_test.dart';
import 'package:clinical_records/clinical_records.dart';

class _FakeRemoteDatasource implements ClinicalRecordsRemoteDatasource {
  @override
  Future<List<ClinicalRecordModel>> fetchClinicalRecords() async =>
      <ClinicalRecordModel>[
        ClinicalRecordModel(
          id: 'a',
          createdAt: DateTime(2026, 1, 1),
          updatedAt: DateTime(2026, 1, 2),
          title: 'First',
        ),
        ClinicalRecordModel(
          id: 'b',
          createdAt: DateTime(2026, 1, 1),
          updatedAt: DateTime(2026, 1, 3),
          title: 'Second',
          description: 'Details',
        ),
      ];

  @override
  Future<void> saveClinicalRecord(ClinicalRecordModel model) async {}
}

void main() {
  test('repository maps models to entities', () async {
    final repository = ClinicalRecordsRepositoryImpl(
      remote: _FakeRemoteDatasource(),
      local: ClinicalRecordsLocalDatasourceImpl(),
    );
    final items = await repository.getClinicalRecords();
    expect(items, hasLength(2));
    expect(items.first, isA<ClinicalRecord>());
    expect(items.first.title, 'First');
  });

  test('cubit load reaches the success state', () async {
    final cubit = ClinicalRecordsCubit(
      repository: ClinicalRecordsRepositoryImpl(
        remote: _FakeRemoteDatasource(),
        local: ClinicalRecordsLocalDatasourceImpl(),
      ),
    );
    await cubit.load();
    expect(cubit.state.status, ClinicalRecordsStatus.success);
    expect(cubit.state.items, hasLength(2));
    await cubit.close();
  });
}
