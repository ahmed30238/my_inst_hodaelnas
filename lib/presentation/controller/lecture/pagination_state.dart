// class PaginationState<T> {
//   final List<T> items;
//   final int currentPage;
//   final int totalPages;
//   final bool isLoadingMore;
//   final bool hasMore;
//
//   PaginationState({
//     List<T>? items,
//     this.currentPage = 1,
//     this.totalPages = 1,
//     this.isLoadingMore = false,
//     this.hasMore = true,
//   }) : items = items ?? <T>[];
//
//   PaginationState<T> copyWith({
//     List<T>? items,
//     int? currentPage,
//     int? totalPages,
//     bool? isLoadingMore,
//     bool? hasMore,
//   }) {
//     return PaginationState<T>(
//       items: items,
//       currentPage: currentPage ?? this.currentPage,
//       totalPages: totalPages ?? this.totalPages,
//       isLoadingMore: isLoadingMore ?? this.isLoadingMore,
//       hasMore: hasMore ?? this.hasMore,
//     );
//   }
// }
