import 'dart:io';
import 'dart:math';

/// Mencari panjang string cantik HEI terpanjang yang dapat dibentuk
/// dengan menghapus beberapa karakter dari string input.
///
/// String cantik HEI harus:
/// 1. Memiliki minimal 3 karakter
/// 2. Setiap 3 karakter berurutan harus mengandung tepat satu 'H', 'E', dan 'I'
int solveHeiString(String s) {
  /// Mencari subsequence terpanjang yang mengikuti pola tertentu secara siklis
  int findLongestPattern(String s, String pattern) {
    if (s.isEmpty) return 0;

    int length = 0;
    int patternIdx = 0;

    for (int i = 0; i < s.length; i++) {
      if (s[i] == pattern[patternIdx]) {
        length++;
        patternIdx = (patternIdx + 1) % 3;
      }
    }

    return length;
  }

  // Coba ketiga pola yang mungkin
  List<String> patterns = ["HEI", "EIH", "IHE"];
  int maxLength = 0;

  for (String pattern in patterns) {
    int length = findLongestPattern(s, pattern);
    // Hanya pertimbangkan panjang yang valid (kelipatan 3, minimal 3)
    if (length >= 3) {
      maxLength = max(maxLength, (length ~/ 3) * 3);
    }
  }

  return maxLength > 0 ? maxLength : -1;
}

/// Menganalisis detail pembentukan string untuk pola tertentu
Map<String, dynamic> analyzePattern(String s, String pattern) {
  int length = 0;
  int patternIdx = 0;
  List<String> subsequence = [];
  List<int> indices = [];

  for (int i = 0; i < s.length; i++) {
    if (s[i] == pattern[patternIdx]) {
      subsequence.add(s[i]);
      indices.add(i);
      length++;
      patternIdx = (patternIdx + 1) % 3;
    }
  }

  int validLength = length >= 3 ? (length ~/ 3) * 3 : 0;

  return {
    'length': length,
    'validLength': validLength,
    'subsequence': subsequence.take(validLength).join(''),
    'indices': indices.take(validLength).toList(),
  };
}

void main() {
  // Test dengan contoh yang diberikan
  List<String> testCases = [
    "HEI", // Diharapkan: 3
    "HEEIIH", // Diharapkan: 4
    "HHH", // Diharapkan: -1
    "HEIHEI", // Diharapkan: 6
  ];

  print("Testing HEI Beautiful String Solver:");
  print("=" * 40);

  for (int i = 0; i < testCases.length; i++) {
    String test = testCases[i];
    int result = solveHeiString(test);
    print("Test ${i + 1}: '$test' → $result");
  }

  print("\n" + "=" * 40);
  print("Masukkan string Anda untuk ditest:");

  String? userInput = stdin.readLineSync();

  if (userInput != null && userInput.trim().isNotEmpty) {
    String input = userInput.trim().toUpperCase();
    int result = solveHeiString(input);

    print("Hasil: $result");

    // Tampilkan analisis detail
    List<String> patterns = ["HEI", "EIH", "IHE"];
    print("\nAnalisis detail untuk '$input':");

    for (String pattern in patterns) {
      Map<String, dynamic> analysis = analyzePattern(input, pattern);
      int length = analysis['length'];
      int validLength = analysis['validLength'];
      String subsequence = analysis['subsequence'];

      print(
        "Pola $pattern: ditemukan $length karakter, panjang valid: $validLength",
      );
      if (subsequence.isNotEmpty) {
        print("  Subsequence: $subsequence");
      }
    }

    // Penjelasan tambahan
    print("\nPenjelasan:");
    if (result == -1) {
      print("Tidak mungkin membentuk string cantik HEI dari input ini.");
      print("Pastikan input mengandung minimal satu huruf H, E, dan I.");
    } else {
      print("String cantik HEI terpanjang memiliki $result karakter.");
      print("String ini terdiri dari ${result ~/ 3} blok HEI yang valid.");
    }
  }
}
