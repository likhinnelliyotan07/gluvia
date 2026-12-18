import 'package:flutter_test/flutter_test.dart';
import 'package:prescriptions/prescriptions.dart';

class _FakeRemoteDatasource implements PrescriptionsRemoteDatasource {
  @override
  Future<List<PrescriptionModel>> fetchPrescriptions() async =>
      <PrescriptionModel>[
        PrescriptionModel(
          id: 'a',
          createdAt: DateTime(2026, 1, 1),
          updatedAt: DateTime(2026, 1, 2),
          title: 'First',
        ),
        PrescriptionModel(
          id: 'b',
          createdAt: DateTime(2026, 1, 1),
          updatedAt: DateTime(2026, 1, 3),
          title: 'Second',
          description: 'Details',
        ),
      ];

  @override
  Future<void> issuePrescription(PrescriptionModel model) async {}
}

void main() {
  test('repository maps models to entities', () async {
    final repository = PrescriptionsRepositoryImpl(
      remote: _FakeRemoteDatasource(),
      local: PrescriptionsLocalDatasourceImpl(),
    );
    final items = await repository.getPrescriptions();
    expect(items, hasLength(2));
    expect(items.first, isA<Prescription>());
    expect(items.first.title, 'First');
  });

  test('cubit load reaches the success state', () async {
    final cubit = PrescriptionsCubit(
      repository: PrescriptionsRepositoryImpl(
        remote: _FakeRemoteDatasource(),
        local: PrescriptionsLocalDatasourceImpl(),
      ),
    );
    await cubit.load();
    expect(cubit.state.status, PrescriptionsStatus.success);
    expect(cubit.state.items, hasLength(2));
    await cubit.close();
  });
}
