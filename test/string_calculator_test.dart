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

  test('returns sum of comma or newline separated numbers', () {
    expect(StringCalculator().add("1,2"), 3);
    expect(StringCalculator().add("1\n2,3"), 6);
  });

  test('supports custom delimiter of any length', () {
    expect(StringCalculator().add("//[***]\n1***2***3"), 6);
  });

}
