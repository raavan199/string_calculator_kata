import 'package:string_calculator_kata/string_calculator_kata.dart';
import 'package:test/test.dart';

void main() {
  group('StringCalculator', () {
    final calculator = StringCalculator();

    test('returns 0 for empty string', () {
      expect(calculator.add(''), equals(0));
    });

    test('returns number itself for single number', () {
      expect(calculator.add('5'), equals(5));
    });

    test('returns sum of two numbers', () {
      expect(calculator.add('1,2'), equals(3));
    });

    test('returns sum of multiple numbers', () {
      expect(calculator.add('1,2,3,4,5'), equals(15));
    });
  });
}
