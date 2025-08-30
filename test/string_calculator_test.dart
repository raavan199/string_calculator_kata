import 'package:string_calculator_kata/string_calculator_kata.dart';
import 'package:test/test.dart';

void main() {
  test('returns 0 for empty string', () {
    expect(StringCalculator().add(""), 0);
  });

  test('returns number itself for single number input', () {
    expect(StringCalculator().add("1"), 1);
    expect(StringCalculator().add("5"), 5);
  });

  test('returns sum for two numbers', () {
    expect(StringCalculator().add("1,2"), 3);
  });

  test('returns sum for multiple numbers', () {
    expect(StringCalculator().add("1,2,3,4,5"), 15);
  });

  test('handles newlines as delimiters', () {
    expect(StringCalculator().add("1\n2,3"), 6);
  });
}
