import 'package:test/test.dart';
import 'package:string_calculator_kata/string_calculator_kata.dart';

void main() {
  test('returns 0 for empty string', () {
    final calculator = StringCalculator();
    expect(calculator.add(""), 0);
  });

  test('returns number itself for single number input', () {
    final calculator = StringCalculator();
    expect(calculator.add("1"), 1);
    expect(calculator.add("5"), 5);
  });
}
