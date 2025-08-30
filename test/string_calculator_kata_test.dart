import 'package:string_calculator_kata/string_calculator_kata.dart';
import 'package:test/test.dart';

void main() {
  group('StringCalculator', () {
    test('should return 0 for empty string', () {
      final calculator = StringCalculator();
      expect(calculator.add(""), equals(0));
    });
  });
}
