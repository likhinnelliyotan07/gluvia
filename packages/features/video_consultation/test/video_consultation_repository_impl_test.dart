import 'package:flutter_test/flutter_test.dart';
import 'package:video_consultation/video_consultation.dart';

class _FakeRemoteDatasource implements VideoConsultationRemoteDatasource {
  @override
  Future<List<ConsultationCallModel>> fetchConsultationCalls() async =>
      <ConsultationCallModel>[
        ConsultationCallModel(
          id: 'a',
          createdAt: DateTime(2026, 1, 1),
          updatedAt: DateTime(2026, 1, 2),
          title: 'First',
        ),
        ConsultationCallModel(
          id: 'b',
          createdAt: DateTime(2026, 1, 1),
          updatedAt: DateTime(2026, 1, 3),
          title: 'Second',
          description: 'Details',
        ),
      ];

  @override
  Future<void> startConsultationCall(ConsultationCallModel model) async {}
}

void main() {
  test('repository maps models to entities', () async {
    final repository = VideoConsultationRepositoryImpl(
      remote: _FakeRemoteDatasource(),
      local: VideoConsultationLocalDatasourceImpl(),
    );
    final items = await repository.getConsultationCalls();
    expect(items, hasLength(2));
    expect(items.first, isA<ConsultationCall>());
    expect(items.first.title, 'First');
  });

  test('cubit load reaches the success state', () async {
    final cubit = VideoConsultationCubit(
      repository: VideoConsultationRepositoryImpl(
        remote: _FakeRemoteDatasource(),
        local: VideoConsultationLocalDatasourceImpl(),
      ),
    );
    await cubit.load();
    expect(cubit.state.status, VideoConsultationStatus.success);
    expect(cubit.state.items, hasLength(2));
    await cubit.close();
  });
}
