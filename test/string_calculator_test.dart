import 'package:flutter_test/flutter_test.dart';
import 'package:incubytes/string_calculator.dart';

void main() {
  group('StringCalculator', () {
    late StringCalculator calculator;

    setUp(() {
      calculator = StringCalculator();
    });

    test('should return 0 for empty string', () {
      // Arrange
      const input = '';
      const expectedOutput = 0;

      // Act
      final result = calculator.add(input);

      // Assert
      expect(result, expectedOutput);
    });
  });
}
