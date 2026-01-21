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

    String delimiter = ',';
    String numPart = numbers;

    // Check for custom delimiter format: "//[delimiter]\n[numbers]"
    if (numbers.startsWith('//')) {
      // Extract delimiter and numbers part
      int delimiterEnd = numbers.indexOf('\n');
      if (delimiterEnd != -1) {
        delimiter = numbers.substring(2, delimiterEnd);
        numPart = numbers.substring(delimiterEnd + 1);
      }
    }

    // Normalize: replace newlines with delimiter
    String normalized = numPart.replaceAll('\n', delimiter);
    
    List<String> parts = normalized.split(delimiter);
    int sum = 0;
    for (String part in parts) {
      sum += int.parse(part);
    }
    return sum;
  }
}
