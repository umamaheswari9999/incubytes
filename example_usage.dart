import 'lib/string_calculator.dart';

void main() {
  final calculator = StringCalculator();
  
  print('=== String Calculator TDD Demo ===\n');
  
  // Test cases demonstrating all functionality
  final testCases = [
    ('Empty string', ''),
    ('Single number', '1'),
    ('Two numbers', '1,5'),
    ('Multiple numbers', '1,2,3,4,5'),
    ('With newlines', '1\n2,3'),
    ('Custom delimiter', '//;\n1;2;3'),
    ('Mixed delimiters', '//|\n1|2,3'),
  ];
  
  for (final testCase in testCases) {
    final description = testCase.$1;
    final input = testCase.$2;
    
    try {
      final result = calculator.add(input);
      print('$description: "$input" → $result');
    } catch (e) {
      print('$description: "$input" → Error: $e');
    }
  }
  
  print('\n=== Negative Number Tests ===\n');
  
  final negativeTestCases = [
    ('Single negative', '1,-2,3'),
    ('Multiple negatives', '1,-2,-3,4'),
    ('All negatives', '-1,-2,-3'),
  ];
  
  for (final testCase in negativeTestCases) {
    final description = testCase.$1;
    final input = testCase.$2;
    
    try {
      final result = calculator.add(input);
      print('$description: "$input" → $result');
    } catch (e) {
      print('$description: "$input" → Error: $e');
    }
  }
}
