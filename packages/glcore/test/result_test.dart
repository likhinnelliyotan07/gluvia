import 'package:flutter_test/flutter_test.dart';
import 'package:glcore/glcore.dart';

void main() {
  test('Ok folds to the success channel', () {
    const Result<int> result = Ok<int>(3);
    expect(
      result.fold(ok: (value) => value + 1, err: (failure) => -1),
      4,
    );
    expect(result.isOk, isTrue);
    expect(result.valueOrNull, 3);
  });

  test('Err folds to the failure channel', () {
    const Result<int> result = Err<int>(Failure(message: 'boom'));
    expect(
      result.fold(ok: (value) => value + 1, err: (failure) => -1),
      -1,
    );
    expect(result.isErr, isTrue);
    expect(result.valueOrNull, isNull);
  });

  test('base entity equality is driven by props', () {
    final left = _Entity(
      id: 'a',
      createdAt: DateTime(2026, 1, 1),
      updatedAt: DateTime(2026, 1, 2),
    );
    final right = _Entity(
      id: 'a',
      createdAt: DateTime(2026, 1, 1),
      updatedAt: DateTime(2026, 1, 2),
    );
    expect(left, right);
  });
}

class _Entity extends BaseEntity {
  const _Entity({
    required super.id,
    required super.createdAt,
    required super.updatedAt,
  });
}
