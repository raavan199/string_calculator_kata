import 'package:string_calculator_kata/string_calculator_kata.dart';
import 'package:test/test.dart';

void main() {
  group('StringCalculator.add', () {
    test('returns 0 for empty string', () {
      expect(StringCalculator().add(""), 0);
    });

    test('returns number itself for single number input', () {
      expect(StringCalculator().add("1"), 1);
      expect(StringCalculator().add("5"), 5);
    });

    test('returns sum of comma separated numbers', () {
      expect(StringCalculator().add("1,2"), 3);
      expect(StringCalculator().add("2,3,4"), 9);
    });

    test('handles newlines between numbers', () {
      expect(StringCalculator().add("1\n2,3"), 6);
      expect(StringCalculator().add("4\n5\n6"), 15);
    });

    test('supports custom single-character delimiter', () {
      expect(StringCalculator().add("//;\n1;2"), 3);
      expect(StringCalculator().add("//#\n2#3#4"), 9);
    });

    test('supports custom delimiter of any length', () {
      expect(StringCalculator().add("//[***]\n1***2***3"), 6);
      expect(StringCalculator().add("//[abc]\n4abc5abc6"), 15);
    });

    test('supports multiple custom delimiters', () {
      expect(StringCalculator().add("//[*][%]\n1*2%3"), 6);
      expect(StringCalculator().add("//[;][!!][r9r]\n11r9r22;33!!44"), 110);
    });

    test('throws exception for single negative number', () {
      expect(() => StringCalculator().add("-1"),
          throwsA(predicate((e) => e.toString().contains("negative numbers not allowed -1"))));
    });

    test('throws exception listing all negative numbers', () {
      expect(() => StringCalculator().add("2,-4,3,-5"),
          throwsA(predicate((e) => e.toString().contains("negative numbers not allowed -4,-5"))));
    });

    test('ignores numbers bigger than 1000', () {
      expect(StringCalculator().add("2,1001"), 2);
      expect(StringCalculator().add("1000,2"), 1002);
    });
  });
}
