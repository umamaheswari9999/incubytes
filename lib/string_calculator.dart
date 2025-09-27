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
    int sum = 0;
    for (final number in numberList) {
      if (number.isNotEmpty) {
        sum += int.parse(number.trim());
      }
    }
    return sum;
  }
}
