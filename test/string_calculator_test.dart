import 'package:flutter_test/flutter_test.dart';
import 'package:string_calculator/string_calculator.dart';

void main() {
  group('StringCalculator', () {
    late StringCalculator calculator;

    setUp(() {
      calculator = StringCalculator();
    });

    group('Test Case 1: Empty String', () {
      test('should return 0 for empty string', () {
        expect(calculator.add(''), equals(0));
      });
    });

    group('Test Case 2: Single Number', () {
      test('should return 1 for string "1"', () {
        expect(calculator.add('1'), equals(1));
      });

      test('should return 5 for string "5"', () {
        expect(calculator.add('5'), equals(5));
      });
    });
  });
}
