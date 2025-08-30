class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) return 0;

    // Default delimiter is comma or newline
    List<String> delimiters = [',', '\n'];

    // Check for custom delimiter
    if (numbers.startsWith('//')) {
      final parts = numbers.split('\n');
      String delimiterPart = parts.first.substring(2);
      numbers = parts.sublist(1).join('\n');

      // Multiple delimiters in format //[delim1][delim2]
      final regex = RegExp(r'\[(.*?)\]');
      final matches = regex.allMatches(delimiterPart);

      if (matches.isNotEmpty) {
        delimiters = matches.map((m) => RegExp.escape(m.group(1)!)).toList();
      } else {
        // Single char delimiter
        delimiters = [RegExp.escape(delimiterPart)];
      }
    }

    // Build regex for all delimiters
    final splitRegex = RegExp(delimiters.join('|'));

    // Split and parse numbers
    final nums = numbers
        .split(splitRegex)
        .where((s) => s.isNotEmpty)
        .map(int.parse)
        .toList();

    // Check for negatives
    final negatives = nums.where((n) => n < 0).toList();
    if (negatives.isNotEmpty) {
      throw Exception(
          'negative numbers not allowed ${negatives.join(",")}');
    }

    // Ignore numbers greater than 1000 and sum
    return nums.where((n) => n <= 1000).fold(0, (sum, n) => sum + n);
  }
}
