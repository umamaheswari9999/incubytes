class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) {
      return 0;
    }
    
    final delimiterInfo = _extractDelimiter(numbers);
    final numberList = _splitNumbers(delimiterInfo.numbers, delimiterInfo.delimiter);
    final result = _calculateSum(numberList);
    
    return result;
  }
  
  _DelimiterInfo _extractDelimiter(String numbers) {
    if (numbers.startsWith('//')) {
      final newlineIndex = numbers.indexOf('\n');
      if (newlineIndex != -1) {
        final delimiter = numbers.substring(2, newlineIndex);
        final numbersToProcess = numbers.substring(newlineIndex + 1);
        return _DelimiterInfo(delimiter, numbersToProcess);
      }
    }
    return _DelimiterInfo(',', numbers);
  }
  
  List<String> _splitNumbers(String numbers, String delimiter) {
    return numbers.split(RegExp(r'[,\n' + delimiter + ']'));
  }
  
  int _calculateSum(List<String> numberList) {
    final List<int> negativeNumbers = [];
    int sum = 0;
    
    for (final number in numberList) {
      if (number.isNotEmpty) {
        final parsedNumber = int.parse(number.trim());
        if (parsedNumber < 0) {
          negativeNumbers.add(parsedNumber);
        } else {
          sum += parsedNumber;
        }
      }
    }
    
    if (negativeNumbers.isNotEmpty) {
      throw Exception('negative numbers not allowed ${negativeNumbers.join(',')}');
    }
    
    return sum;
  }
}

class _DelimiterInfo {
  final String delimiter;
  final String numbers;
  
  _DelimiterInfo(this.delimiter, this.numbers);
}
