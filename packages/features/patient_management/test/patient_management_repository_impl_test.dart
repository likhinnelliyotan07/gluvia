import 'package:flutter_test/flutter_test.dart';
import 'package:patient_management/patient_management.dart';

class _FakeRemoteDatasource implements PatientManagementRemoteDatasource {
  @override
  Future<List<PatientProfileModel>> fetchPatientProfiles() async =>
      <PatientProfileModel>[
        PatientProfileModel(
          id: 'a',
          createdAt: DateTime(2026, 1, 1),
          updatedAt: DateTime(2026, 1, 2),
          title: 'First',
        ),
        PatientProfileModel(
          id: 'b',
          createdAt: DateTime(2026, 1, 1),
          updatedAt: DateTime(2026, 1, 3),
          title: 'Second',
          description: 'Details',
        ),
      ];

  @override
  Future<void> savePatientProfile(PatientProfileModel model) async {}
}

void main() {
  test('repository maps models to entities', () async {
    final repository = PatientManagementRepositoryImpl(
      remote: _FakeRemoteDatasource(),
      local: PatientManagementLocalDatasourceImpl(),
    );
    final items = await repository.getPatientProfiles();
    expect(items, hasLength(2));
    expect(items.first, isA<PatientProfile>());
    expect(items.first.title, 'First');
  });

  test('cubit load reaches the success state', () async {
    final cubit = PatientManagementCubit(
      repository: PatientManagementRepositoryImpl(
        remote: _FakeRemoteDatasource(),
        local: PatientManagementLocalDatasourceImpl(),
      ),
    );
    await cubit.load();
    expect(cubit.state.status, PatientManagementStatus.success);
    expect(cubit.state.items, hasLength(2));
    await cubit.close();
  });
}
