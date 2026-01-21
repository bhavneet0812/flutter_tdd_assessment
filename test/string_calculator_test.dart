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

    group('Test Case 3: Two Numbers', () {
      test('should return 6 for "1,5"', () {
        expect(calculator.add('1,5'), equals(6));
      });

      test('should return 3 for "1,2"', () {
        expect(calculator.add('1,2'), equals(3));
      });
    });

    group('Test Case 4: Any Amount of Numbers', () {
      test('should return 10 for "1,2,3,4"', () {
        expect(calculator.add('1,2,3,4'), equals(10));
      });

      test('should return 15 for "1,2,3,4,5"', () {
        expect(calculator.add('1,2,3,4,5'), equals(15));
      });

      test('should sum multiple numbers', () {
        expect(calculator.add('2,4,6,8,10'), equals(30));
      });
    });

    group('Test Case 5: Newline Separator Support', () {
      test('should handle newline between numbers "1\\n2"', () {
        expect(calculator.add('1\n2'), equals(3));
      });

      test('should handle mixed newlines and commas "1\\n2,3"', () {
        expect(calculator.add('1\n2,3'), equals(6));
      });

      test('should handle multiple newlines "1\\n2\\n3"', () {
        expect(calculator.add('1\n2\n3'), equals(6));
      });
    });

    group('Test Case 6: Custom Delimiters', () {
      test('should support semicolon delimiter "//;\\n1;2"', () {
        expect(calculator.add('//;\n1;2'), equals(3));
      });

      test('should support pipe delimiter "//|\\n1|2|3"', () {
        expect(calculator.add('//|\n1|2|3'), equals(6));
      });

      test('should support star delimiter "//\\*\\n1\\*2\\*3"', () {
        expect(calculator.add('//*\n1*2*3'), equals(6));
      });

      test('should support custom multi-char delimiter "//***\\n1***2***3"',
          () {
        expect(calculator.add('//***\n1***2***3'), equals(6));
      });
    });

    group('Test Case 7: Negative Numbers Exception', () {
      test('should throw exception for single negative number', () {
        expect(
          () => calculator.add('-1'),
          throwsA(isA<Exception>().having(
            (e) => e.toString(),
            'message',
            contains('negative numbers not allowed -1'),
          )),
        );
      });

      test('should throw exception for negative in list', () {
        expect(
          () => calculator.add('1,-2,3'),
          throwsA(isA<Exception>().having(
            (e) => e.toString(),
            'message',
            contains('negative numbers not allowed -2'),
          )),
        );
      });

      test('should show all negative numbers in exception', () {
        expect(
          () => calculator.add('1,-2,3,-4'),
          throwsA(isA<Exception>().having(
            (e) => e.toString(),
            'message',
            contains('negative numbers not allowed -2,-4'),
          )),
        );
      });

      test('should handle multiple negative with custom delimiter', () {
        expect(
          () => calculator.add('//;\n1;-2;3;-4'),
          throwsA(isA<Exception>().having(
            (e) => e.toString(),
            'message',
            contains('negative numbers not allowed -2,-4'),
          )),
        );
      });
    });
  });
}
