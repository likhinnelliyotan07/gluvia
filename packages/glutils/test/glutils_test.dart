import 'package:flutter_test/flutter_test.dart';
import 'package:glutils/glutils.dart';

void main() {
  test('GlDateFormatter formats en_US dates', () {
    expect(GlDateFormatter.formatDate(DateTime(2026, 1, 5)), 'Jan 5, 2026');
  });

  test('GlEmailValidator accepts and rejects', () {
    expect(GlEmailValidator.isValid('dev@gluvia.io'), isTrue);
    expect(GlEmailValidator.isValid('not-an-email'), isFalse);
  });

  test('GlPasswordValidator grades strength', () {
    expect(
      GlPasswordValidator.strengthOf('short'),
      GlPasswordStrength.invalid,
    );
    expect(
      GlPasswordValidator.strengthOf('abcdefgh'),
      GlPasswordStrength.weak,
    );
    expect(
      GlPasswordValidator.strengthOf('Abcdefg1'),
      GlPasswordStrength.medium,
    );
    expect(
      GlPasswordValidator.strengthOf('Abcdefg1!'),
      GlPasswordStrength.strong,
    );
  });

  test('string extensions behave', () {
    expect('  '.isBlank, isTrue);
    expect(''.ifBlank('fallback'), 'fallback');
    expect('gluvia care'.titleCased(), 'Gluvia Care');
  });
}
