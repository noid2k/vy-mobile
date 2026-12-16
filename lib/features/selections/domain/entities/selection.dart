import 'package:freezed_annotation/freezed_annotation.dart';

part 'selection.freezed.dart';
part 'selection.g.dart';

@freezed
abstract class Selection with _$Selection {
  const factory Selection({
    required int id,
    required String title,
    required String description,
    String? season,
    String? previewImageUrl,
    required String createdAt,
    @Default(0) int itemCount,
    @Default([]) List<String> itemTypes,
  }) = _Selection;

  factory Selection.fromJson(Map<String, dynamic> json) =>
      _$SelectionFromJson(json);
}
