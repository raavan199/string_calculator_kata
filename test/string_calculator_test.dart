import 'package:string_calculator_kata/string_calculator_kata.dart';
import 'package:test/test.dart';

void main() {
  final calculator = StringCalculator();

  test('returns 0 for empty string', () {
    expect(calculator.add(""), 0);
  });

  test('returns the number itself for a single number', () {
    expect(calculator.add("5"), 5);
  });

  // Step 3 tests
  test('returns sum of two numbers', () {
    expect(calculator.add("1,2"), 3);
    expect(calculator.add("10,20"), 30);
  });
}
