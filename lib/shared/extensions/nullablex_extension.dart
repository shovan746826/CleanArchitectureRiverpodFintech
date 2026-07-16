extension NullableX on dynamic {
  /// true যদি null / "" / "null" / "NULL" / whitespace হয়
  bool get isNullOrEmpty {
    if (this == null) return true;

    if (this is String) {
      final v = (this as String).trim().toLowerCase();
      return v.isEmpty || v == 'null';
    }

    return false;
  }

  /// safe string (never null, never "null")
  String get safe {
    if (isNullOrEmpty) return '';
    return toString();
  }

  /// nullable safe string
  String? get safeOrNull {
    return isNullOrEmpty ? null : toString();
  }

  /// safe int parse
  int get toIntSafe {
    if (isNullOrEmpty) return 0;
    return int.tryParse(toString()) ?? 0;
  }

  /// safe double parse
  double get toDoubleSafe {
    if (isNullOrEmpty) return 0.0;
    return double.tryParse(toString()) ?? 0.0;
  }

  /// safe bool parse
  bool get toBoolSafe {
    if (this == null) return false;

    final v = toString().toLowerCase();

    return v == 'true' || v == '1';
  }
}