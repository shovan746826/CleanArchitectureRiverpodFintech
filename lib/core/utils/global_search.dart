class GlobalSearch {

  static List<T> byName<T>(
    List<T> items,
    String query,
    String Function(T item) getName,
  ) {
    if (query.trim().isEmpty) return items;

    final q = query.toLowerCase();

    final result = items.where((item) {
      return getName(item).toLowerCase().contains(q);
    }).toList();

    result.sort((a, b) {
      final aName = getName(a).toLowerCase();
      final bName = getName(b).toLowerCase();

      // 1. exact match first
      if (aName == q && bName != q) return -1;
      if (aName != q && bName == q) return 1;

      // 2. startsWith priority
      final aStarts = aName.startsWith(q);
      final bStarts = bName.startsWith(q);

      if (aStarts && !bStarts) return -1;
      if (!aStarts && bStarts) return 1;

      // 3. shorter first
      return aName.length.compareTo(bName.length);
    });

    return result;
  }
}