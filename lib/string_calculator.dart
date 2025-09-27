class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) {
      return 0;
    }
    
    final numberList = numbers.split(RegExp(r'[,\n]'));
    int sum = 0;
    for (final number in numberList) {
      sum += int.parse(number.trim());
    }
    return sum;
  }
}
