class PaginatedResponse<T> {
  final List<T> items;
  final int total;

  const PaginatedResponse({required this.items, required this.total});

  factory PaginatedResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic>) fromJsonT,
  ) {
    return PaginatedResponse(
      items: (json['items'] as List).map((e) => fromJsonT(e)).toList(),
      total: json['total'] as int,
    );
  }
}
