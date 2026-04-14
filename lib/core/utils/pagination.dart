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

