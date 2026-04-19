/// Immutable result of slicing an in-memory collection into pages.
class PageSlice<T> {
  const PageSlice({
    required this.items,
    required this.page,
    required this.pageSize,
    required this.totalItems,
  });

  final List<T> items;
  final int page;
  final int pageSize;
  final int totalItems;

  int get totalPages => totalItems <= 0 ? 1 : (totalItems / pageSize).ceil();
  bool get hasNextPage => page < totalPages;
  bool get hasPreviousPage => page > 1;
}

/// Pure pagination and list-merging utilities.
class Pagination {
  Pagination._();

  /// Clamps [page] into the valid inclusive range `1..totalPages`.
  static int clampPage(int page, int totalItems, int pageSize) {
    final safeSize = pageSize <= 0 ? 1 : pageSize;
    final totalPages = totalItems <= 0 ? 1 : (totalItems / safeSize).ceil();
    if (page < 1) return 1;
    if (page > totalPages) return totalPages;
    return page;
  }

  /// Slices [source] into a 1-indexed [PageSlice].
  static PageSlice<T> paginate<T>(
    List<T> source, {
    required int page,
    required int pageSize,
  }) {
    final safeSize = pageSize <= 0 ? 10 : pageSize;
    final safePage = clampPage(page, source.length, safeSize);
    if (source.isEmpty) {
      return PageSlice<T>(
        items: const [],
        page: 1,
        pageSize: safeSize,
        totalItems: 0,
      );
    }
    final start = (safePage - 1) * safeSize;
    final end = (start + safeSize).clamp(0, source.length);
    return PageSlice<T>(
      items: source.sublist(start, end),
      page: safePage,
      pageSize: safeSize,
      totalItems: source.length,
    );
  }

  /// Returns whether another page can be fetched given current item count.
  static bool hasMorePages({
    required int loadedCount,
    required int totalCount,
  }) {
    return loadedCount < totalCount;
  }

  /// Appends items from [incoming] whose ID is not already present in [existing].
  static List<T> mergeUniqueById<T>(
    List<T> existing,
    List<T> incoming,
    String Function(T item) idOf,
  ) {
    final seen = <String>{};
    final merged = <T>[];
    for (final item in existing) {
      final id = idOf(item);
      if (seen.add(id)) merged.add(item);
    }
    for (final item in incoming) {
      final id = idOf(item);
      if (seen.add(id)) merged.add(item);
    }
    return merged;
  }
}
