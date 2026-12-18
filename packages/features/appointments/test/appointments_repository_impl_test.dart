import 'package:flutter_test/flutter_test.dart';
import 'package:appointments/appointments.dart';

class _FakeRemoteDatasource implements AppointmentsRemoteDatasource {
  @override
  Future<List<AppointmentModel>> fetchAppointments() async =>
      <AppointmentModel>[
        AppointmentModel(
          id: 'a',
          createdAt: DateTime(2026, 1, 1),
          updatedAt: DateTime(2026, 1, 2),
          title: 'First',
        ),
        AppointmentModel(
          id: 'b',
          createdAt: DateTime(2026, 1, 1),
          updatedAt: DateTime(2026, 1, 3),
          title: 'Second',
          description: 'Details',
        ),
      ];

  @override
  Future<void> bookAppointment(AppointmentModel model) async {}
}

void main() {
  test('repository maps models to entities', () async {
    final repository = AppointmentsRepositoryImpl(
      remote: _FakeRemoteDatasource(),
      local: AppointmentsLocalDatasourceImpl(),
    );
    final items = await repository.getAppointments();
    expect(items, hasLength(2));
    expect(items.first, isA<Appointment>());
    expect(items.first.title, 'First');
  });

  test('cubit load reaches the success state', () async {
    final cubit = AppointmentsCubit(
      repository: AppointmentsRepositoryImpl(
        remote: _FakeRemoteDatasource(),
        local: AppointmentsLocalDatasourceImpl(),
      ),
    );
    await cubit.load();
    expect(cubit.state.status, AppointmentsStatus.success);
    expect(cubit.state.items, hasLength(2));
    await cubit.close();
  });
}
