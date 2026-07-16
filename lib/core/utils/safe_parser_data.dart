class SafeParser {
  const SafeParser._();

  ///[----------Map Data----------]
  
  static Map<String, dynamic> asMap(dynamic value) {
    if (value == null) return <String, dynamic>{};

    if (value is Map<String, dynamic>) {
      return value;
    }

    if (value is Map) {
      return value.map(
        (key, val) => MapEntry(key.toString(), val),
      );
    }

    return <String, dynamic>{};
  }

  /// [Safely convert dynamic value to String]--------

  static String asString(dynamic value, {String defaultValue = ''}) {
    if (value == null) return defaultValue;

    if (value is String) return value;

    if (value is num || value is bool) {
      return value.toString();
    }

    return defaultValue;
  }

  /// [Safely convert dynamic value to int]--------------\
  
  static int asInt(dynamic value, {int defaultValue = 0}) {
    if (value == null) return defaultValue;

    if (value is int) return value;

    if (value is double) return value.toInt();

    if (value is String) {
      return int.tryParse(value.trim()) ??
          double.tryParse(value.trim())?.toInt() ??
          defaultValue;
    }

    return defaultValue;
  }

  /// [Safely convert dynamic value to double]
  static double asDouble(dynamic value, {double defaultValue = 0.0}) {
    if (value == null) return defaultValue;

    if (value is double) return value;

    if (value is int) return value.toDouble();

    if (value is String) {
      return double.tryParse(value.trim()) ?? defaultValue;
    }

    return defaultValue;
  }

  /// [Safely convert dynamic value to bool]
  static bool asBool(dynamic value, {bool defaultValue = false}) {
    if (value == null) return defaultValue;

    if (value is bool) return value;

    if (value is int) {
      return value == 1;
    }

    if (value is String) {
      final lower = value.trim().toLowerCase();

      if (lower == 'true' || lower == '1' || lower == 'yes') {
        return true;
      }

      if (lower == 'false' || lower == '0' || lower == 'no') {
        return false;
      }
    }

    return defaultValue;
  }

  /// [Safely convert dynamic value to List]
  static List<T> asList<T>(
    dynamic value, {
    T Function(dynamic item)? mapper,
  }) {
    if (value == null) return <T>[];

    if (value is List) {
      if (mapper != null) {
        return value.map<T>(mapper).toList();
      }

      return value.whereType<T>().toList();
    }

    return <T>[];
  }

  /// [Safely convert dynamic value to DateTime]
  static DateTime? asDateTime(dynamic value) {
    if (value == null) return null;

    if (value is DateTime) return value;

    if (value is String && value.trim().isNotEmpty) {
      return DateTime.tryParse(value.trim());
    }

    return null;
  }

  /// [Remove null / empty values from Map before API request]
  static Map<String, dynamic> sanitizeMap(
    Map<String, dynamic> map, {
    bool removeNull = true,
    bool removeEmptyString = true,
    bool removeEmptyList = false,
    bool removeEmptyMap = false,
  }) {
    final sanitized = <String, dynamic>{};

    map.forEach((key, value) {
      final cleanedValue = _sanitizeValue(
        value,
        removeNull: removeNull,
        removeEmptyString: removeEmptyString,
        removeEmptyList: removeEmptyList,
        removeEmptyMap: removeEmptyMap,
      );

      if (_shouldKeepValue(
        cleanedValue,
        removeNull: removeNull,
        removeEmptyString: removeEmptyString,
        removeEmptyList: removeEmptyList,
        removeEmptyMap: removeEmptyMap,
      )) {
        sanitized[key] = cleanedValue;
      }
    });

    return sanitized;
  }

  /// [Remove null / empty values from List before API request]
  static List<dynamic> sanitizeList(
    List<dynamic> list, {
    bool removeNull = true,
    bool removeEmptyString = true,
    bool removeEmptyList = false,
    bool removeEmptyMap = false,
  }) {
    return list
        .map(
          (value) => _sanitizeValue(
            value,
            removeNull: removeNull,
            removeEmptyString: removeEmptyString,
            removeEmptyList: removeEmptyList,
            removeEmptyMap: removeEmptyMap,
          ),
        )
        .where(
          (value) => _shouldKeepValue(
            value,
            removeNull: removeNull,
            removeEmptyString: removeEmptyString,
            removeEmptyList: removeEmptyList,
            removeEmptyMap: removeEmptyMap,
          ),
        )
        .toList();
  }

  static dynamic _sanitizeValue(
    dynamic value, {
    required bool removeNull,
    required bool removeEmptyString,
    required bool removeEmptyList,
    required bool removeEmptyMap,
  }) {
    if (value is Map) {
      return sanitizeMap(
        value.map((key, val) => MapEntry(key.toString(), val)),
        removeNull: removeNull,
        removeEmptyString: removeEmptyString,
        removeEmptyList: removeEmptyList,
        removeEmptyMap: removeEmptyMap,
      );
    }

    if (value is List) {
      return sanitizeList(
        value,
        removeNull: removeNull,
        removeEmptyString: removeEmptyString,
        removeEmptyList: removeEmptyList,
        removeEmptyMap: removeEmptyMap,
      );
    }

    return value;
  }

  static bool _shouldKeepValue(
    dynamic value, {
    required bool removeNull,
    required bool removeEmptyString,
    required bool removeEmptyList,
    required bool removeEmptyMap,
  }) {
    if (removeNull && value == null) return false;

    if (removeEmptyString && value is String && value.isEmpty) {
      return false;
    }

    if (removeEmptyList && value is List && value.isEmpty) {
      return false;
    }

    if (removeEmptyMap && value is Map && value.isEmpty) {
      return false;
    }

    return true;
  }
}