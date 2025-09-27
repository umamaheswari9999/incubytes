# String Calculator - TDD Implementation

This is a Flutter implementation of the String Calculator following Test-Driven Development (TDD) principles for the Incubyte assessment.

## Features

The String Calculator supports the following functionality:

1. **Empty String**: Returns 0 for empty input
2. **Single Number**: Returns the number itself
3. **Multiple Numbers**: Handles comma-separated numbers
4. **Newline Delimiters**: Supports newlines as delimiters (e.g., "1\n2,3")
5. **Custom Delimiters**: Supports custom delimiters with format "//[delimiter]\n[numbers...]"
6. **Negative Number Handling**: Throws exceptions for negative numbers with proper error messages

## Implementation Details

### TDD Approach

The implementation follows the Red-Green-Refactor cycle:

1. **Red**: Write a failing test
2. **Green**: Write minimal code to make the test pass
3. **Refactor**: Improve code structure while keeping tests green

### Code Structure

The `StringCalculator` class is organized into several private methods:

- `_extractDelimiter()`: Handles custom delimiter parsing
- `_splitNumbers()`: Splits input string into number list
- `_calculateSum()`: Calculates sum and handles negative numbers

### Test Coverage

All functionality is covered by comprehensive unit tests:

- Empty string handling
- Single number parsing
- Multiple number summation
- Newline delimiter support
- Custom delimiter support
- Negative number exception handling

## Usage

```dart
final calculator = StringCalculator();

// Basic usage
print(calculator.add(''));           // 0
print(calculator.add('1'));          // 1
print(calculator.add('1,2,3'));      // 6

// With newlines
print(calculator.add('1\n2,3'));      // 6

// With custom delimiter
print(calculator.add('//;\n1;2'));   // 3

// Negative numbers (throws exception)
try {
  calculator.add('1,-2,3');
} catch (e) {
  print(e); // Exception: negative numbers not allowed -2
}
```

## Running Tests

To run the tests:

```bash
flutter test test/string_calculator_test.dart
```

## Git History

The implementation shows the TDD evolution through multiple commits:

1. **Initial Setup**: Basic project structure and empty string test
2. **Comma Separation**: Added support for comma-separated numbers
3. **Newline Support**: Added newline delimiter support
4. **Custom Delimiters**: Implemented custom delimiter parsing
5. **Negative Numbers**: Added negative number exception handling
6. **Refactoring**: Improved code structure and readability

Each commit represents a complete TDD cycle, demonstrating the incremental development approach.

## Requirements Met

✅ Empty string returns 0  
✅ Single number returns the number  
✅ Two numbers separated by comma returns sum  
✅ Any amount of numbers supported  
✅ Newlines between numbers supported  
✅ Custom delimiter support  
✅ Negative number exception handling  
✅ Multiple negative numbers in exception message  

## Technical Stack

- **Language**: Dart
- **Framework**: Flutter
- **Testing**: Flutter Test
- **TDD**: Red-Green-Refactor cycle
- **Version Control**: Git with frequent commits

This implementation demonstrates clean code principles, comprehensive testing, and proper TDD methodology as expected for a Software Craftsperson role at Incubyte.