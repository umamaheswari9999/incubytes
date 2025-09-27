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

    test('should return sum for any amount of numbers', () {
      // Arrange
      const input = '1,2,3,4,5';
      const expectedOutput = 15;

      // Act
      final result = calculator.add(input);

      // Assert
      expect(result, expectedOutput);
    });

    test('should handle newlines between numbers', () {
      // Arrange
      const input = '1\n2,3';
      const expectedOutput = 6;

      // Act
      final result = calculator.add(input);

      // Assert
      expect(result, expectedOutput);
    });

    test('should support custom delimiter', () {
      // Arrange
      const input = '//;\n1;2';
      const expectedOutput = 3;

      // Act
      final result = calculator.add(input);

      // Assert
      expect(result, expectedOutput);
    });

    test('should throw exception for negative numbers', () {
      // Arrange
      const input = '1,-2,3';

      // Act & Assert
      expect(
        () => calculator.add(input),
        throwsA(isA<Exception>().having(
          (e) => e.toString(),
          'message',
          contains('negative numbers not allowed'),
        )),
      );
    });

    test('should show all negative numbers in exception message', () {
      // Arrange
      const input = '1,-2,-3,4';

      // Act & Assert
      expect(
        () => calculator.add(input),
        throwsA(isA<Exception>().having(
          (e) => e.toString(),
          'message',
          contains('-2,-3'),
        )),
      );
    });
  });
}
