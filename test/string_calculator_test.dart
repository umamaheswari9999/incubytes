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

    test('should return the number for single number input', () {
      // Arrange
      const input = '1';
      const expectedOutput = 1;

      // Act
      final result = calculator.add(input);

      // Assert
      expect(result, expectedOutput);
    });

    test('should return sum for two comma-separated numbers', () {
      // Arrange
      const input = '1,5';
      const expectedOutput = 6;

      // Act
      final result = calculator.add(input);

      // Assert
      expect(result, expectedOutput);
    });
  });
}
