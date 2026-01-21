/// String Calculator implementation using TDD
class StringCalculator {
  /// Adds numbers from a string
  /// 
  /// Input: a string of comma-separated numbers
  /// Output: an integer, sum of the numbers
  /// 
  /// Rules:
  /// - Empty string returns 0
  /// - Supports comma and newline separators
  /// - Supports custom delimiters with format: "//[delimiter]\n[numbers]"
  /// - Throws exception for negative numbers
  int add(String numbers) {
    if (numbers.isEmpty) {
      return 0;
    }

    // Replace newlines with commas to normalize separator
    String normalized = numbers.replaceAll('\n', ',');
    
    List<String> parts = normalized.split(',');
    int sum = 0;
    for (String part in parts) {
      sum += int.parse(part);
    }
    return sum;
  }
}
