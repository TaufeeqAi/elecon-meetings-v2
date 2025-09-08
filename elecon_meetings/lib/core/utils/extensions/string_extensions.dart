// lib/core/utils/extensions/string_extensions.dart
extension StringExtensions on String {
  // Validation
  bool get isValidEmail {
    return RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    ).hasMatch(this);
  }

  bool get isValidUrl {
    try {
      final uri = Uri.parse(this);
      return uri.hasScheme && uri.hasAuthority;
    } catch (e) {
      return false;
    }
  }

  bool get isNumeric {
    return double.tryParse(this) != null;
  }

  bool get isAlphabetic {
    return RegExp(r'^[a-zA-Z]+$').hasMatch(this);
  }

  bool get isAlphaNumeric {
    return RegExp(r'^[a-zA-Z0-9]+$').hasMatch(this);
  }

  // Formatting
  String get capitalizeFirst {
    if (isEmpty) return this;
    return this[0].toUpperCase() + substring(1).toLowerCase();
  }

  String get capitalizeWords {
    return split(' ').map((word) => word.capitalizeFirst).join(' ');
  }

  String get camelCase {
    final words = split(' ');
    if (words.isEmpty) return this;

    return words.first.toLowerCase() +
        words.skip(1).map((word) => word.capitalizeFirst).join();
  }

  String get pascalCase {
    return split(' ').map((word) => word.capitalizeFirst).join();
  }

  String get snakeCase {
    return toLowerCase().replaceAll(' ', '_');
  }

  String get kebabCase {
    return toLowerCase().replaceAll(' ', '-');
  }

  // Utility
  String truncate(int maxLength, {String suffix = '...'}) {
    if (length <= maxLength) return this;
    return substring(0, maxLength) + suffix;
  }

  String removeWhitespace() {
    return replaceAll(RegExp(r'\s+'), '');
  }

  String removeSpecialCharacters() {
    return replaceAll(RegExp(r'[^a-zA-Z0-9\s]'), '');
  }

  String reverse() {
    return split('').reversed.join();
  }

  bool get isBlank {
    return trim().isEmpty;
  }

  bool get isNotBlank {
    return !isBlank;
  }

  // Parsing
  int? get toInt {
    return int.tryParse(this);
  }

  double? get toDouble {
    return double.tryParse(this);
  }

  DateTime? get toDateTime {
    return DateTime.tryParse(this);
  }

  // File operations
  String get fileExtension {
    final lastDot = lastIndexOf('.');
    return lastDot >= 0 ? substring(lastDot + 1).toLowerCase() : '';
  }

  String get fileName {
    final lastSlash = lastIndexOf('/');
    return lastSlash >= 0 ? substring(lastSlash + 1) : this;
  }

  String get fileNameWithoutExtension {
    final name = fileName;
    final lastDot = name.lastIndexOf('.');
    return lastDot >= 0 ? name.substring(0, lastDot) : name;
  }

  // Color from hex
  int? get hexToColor {
    String hexColor = replaceAll('#', '');
    if (hexColor.length == 6) {
      hexColor = 'FF$hexColor'; // Add alpha if not provided
    }
    return int.tryParse(hexColor, radix: 16);
  }

  // Phone number formatting
  String get formatPhoneNumber {
    final cleaned = replaceAll(RegExp(r'[^\d]'), '');

    if (cleaned.length == 10) {
      return '(${cleaned.substring(0, 3)}) ${cleaned.substring(3, 6)}-${cleaned.substring(6)}';
    } else if (cleaned.length == 11 && cleaned.startsWith('1')) {
      return '+1 (${cleaned.substring(1, 4)}) ${cleaned.substring(4, 7)}-${cleaned.substring(7)}';
    }

    return this;
  }
}
