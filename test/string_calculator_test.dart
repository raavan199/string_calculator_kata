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

  test('returns sum of two comma-separated numbers', () {
    expect(StringCalculator().add("1,2"), 3);
  });

  test('returns sum with newlines as delimiter', () {
    expect(StringCalculator().add("1\n2,3"), 6);
  });

  test('supports custom delimiter', () {
    expect(StringCalculator().add("//;\n1;2"), 3);
    expect(StringCalculator().add("//|\n2|3|4"), 9);
    expect(StringCalculator().add("//***\n1***2***3"), 6);
  });

  test('ignores numbers bigger than 1000', () {
    expect(StringCalculator().add("2,1001"), 2);
    expect(StringCalculator().add("1000,2"), 1002);
  });

}
