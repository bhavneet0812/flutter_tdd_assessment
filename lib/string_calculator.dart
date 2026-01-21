/// Exception thrown when negative numbers are provided
class NegativeNumberException implements Exception {
  final String message;
  
  NegativeNumberException(this.message);
  
  @override
  String toString() => message;
}

/// Holder for delimiter and numbers part
class _DelimiterAndNumbers {
  final String delimiter;
  final String numbersPart;
  
  _DelimiterAndNumbers(this.delimiter, this.numbersPart);
}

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

    final parsed = _parseDelimiterAndNumbers(numbers);
    final normalizedNumbers = _normalizeNumbers(parsed.numbersPart, parsed.delimiter);
    final parts = normalizedNumbers.split(parsed.delimiter);
    
    return _sumNumbers(parts);
  }

  /// Parses the delimiter and numbers part from the input string
  _DelimiterAndNumbers _parseDelimiterAndNumbers(String numbers) {
    if (numbers.startsWith('//')) {
      final delimiterEnd = numbers.indexOf('\n');
      if (delimiterEnd != -1) {
        final delimiter = numbers.substring(2, delimiterEnd);
        final numPart = numbers.substring(delimiterEnd + 1);
        return _DelimiterAndNumbers(delimiter, numPart);
      }
    }
    return _DelimiterAndNumbers(',', numbers);
  }

  /// Normalizes the numbers string by replacing newlines with the delimiter
  String _normalizeNumbers(String numbers, String delimiter) {
    return numbers.replaceAll('\n', delimiter);
  }

  /// Sums the numbers and checks for negatives
  /// Throws [NegativeNumberException] if any negative number is found
  int _sumNumbers(List<String> parts) {
    final List<int> negativeNumbers = [];
    int sum = 0;
    
    for (final part in parts) {
      final num = int.parse(part);
      if (num < 0) {
        negativeNumbers.add(num);
      } else {
        sum += num;
      }
    }
    
    _checkForNegativeNumbers(negativeNumbers);
    return sum;
  }

  /// Checks if there are negative numbers and throws exception if found
  void _checkForNegativeNumbers(List<int> negativeNumbers) {
    if (negativeNumbers.isNotEmpty) {
      final negList = negativeNumbers.join(',');
      throw NegativeNumberException('negative numbers not allowed $negList');
    }
  }
}
