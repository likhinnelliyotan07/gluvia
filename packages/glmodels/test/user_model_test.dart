import 'package:flutter_test/flutter_test.dart';
import 'package:glconstants/glconstants.dart';
import 'package:glmodels/glmodels.dart';

void main() {
  test('UserModel round-trips through JSON', () {
    const model = UserModel(
      id: 'u-1',
      email: 'dev@gluvia.invalid',
      role: UserRole.doctor,
      displayName: 'Dr. Placeholder',
    );
    final restored = UserModel.fromJson(model.toJson());
    expect(restored, model);
  });

  test('PaginationMeta computes total pages', () {
    const meta = PaginationMeta(page: 1, pageSize: 25, totalCount: 60);
    expect(meta.totalPages, 3);
  });
}
