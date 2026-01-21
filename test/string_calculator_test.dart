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
  });
}
