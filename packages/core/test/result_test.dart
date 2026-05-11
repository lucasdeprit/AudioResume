import 'package:core/core.dart';
import 'package:test/test.dart';

void main() {
  test('Success.fold returns success branch', () {
    const result = Success<int>(42);

    final value = result.fold(
      onSuccess: (int n) => n.toString(),
      onFailure: (Failure failure) => failure.message,
    );

    expect(value, '42');
  });

  test('Error.fold returns failure branch', () {
    const result = Error<int>(Failure('oops', code: 'E1'));

    final value = result.fold(
      onSuccess: (int n) => n.toString(),
      onFailure: (Failure failure) => failure.code,
    );

    expect(value, 'E1');
  });
}
