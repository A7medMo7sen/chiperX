const Map<String, String> cipherMap = {
  'A': 'ᛒ',
  'B': '𐌰',
  'C': 'ᚠ',
  'D': 'ᛏ',
  'E': 'ᛗ',
  'F': 'ᚲ',
  'G': 'ᚢ',
  'H': 'ᛖ',
  'I': 'ᛉ',
  'J': 'ᚺ',
  'K': 'ᛩ',
  'L': 'ᚤ',
  'M': 'ᛃ',
  'N': 'ᛟ',
  'O': 'ᛞ',
  'P': 'ᚡ',
  'Q': 'ᛈ',
  'R': 'ᛊ',
  'S': 'ᚷ',
  'T': 'ᚴ',
  'U': 'ᛁ',
  'V': 'ᛪ',
  'W': 'ᚾ',
  'X': 'ᚥ',
  'Y': 'ᛚ',
  'Z': 'ᚱ',
};

final Map<String, String> reverseCipher = {
  for (final i in cipherMap.entries) i.value: i.key,
};
String encode(String text) {
  return text
      .toUpperCase()
      .split('')
      .map((char) => cipherMap[char] ?? char)
      .join();
}

String decode(String text) {
  return text
      .toUpperCase()
      .split('')
      .map((char) => reverseCipher[char] ?? char)
      .join();
}
