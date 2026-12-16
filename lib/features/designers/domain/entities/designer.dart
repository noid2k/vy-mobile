import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:vy_mobile/core/models/file_model.dart';

part 'designer.freezed.dart';
part 'designer.g.dart';

@freezed
abstract class Designer with _$Designer {
  const factory Designer({
    required int id,
    required String name,
    String? bio,
    String? videoUrl,
    @JsonKey(name: 'origin_country') String? originCountry,
    @JsonKey(name: 'origin_year') String? originYear,
    String? type,
    String? leadDesigner,
    String? products,
    String? team,
    String? stores,
    @Default([]) List<FileModel> files,
    String? createdAt,
  }) = _Designer;

  factory Designer.fromJson(Map<String, dynamic> json) =>
      _$DesignerFromJson(json);
}
