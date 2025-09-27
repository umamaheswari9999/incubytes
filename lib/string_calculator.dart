class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) {
      return 0;
    }
    
    String delimiter = ',';
    String numbersToProcess = numbers;
    
    // Check for custom delimiter
    if (numbers.startsWith('//')) {
      final newlineIndex = numbers.indexOf('\n');
      if (newlineIndex != -1) {
        delimiter = numbers.substring(2, newlineIndex);
        numbersToProcess = numbers.substring(newlineIndex + 1);
      }
    }
    
    final numberList = numbersToProcess.split(RegExp(r'[,\n' + delimiter + ']'));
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
