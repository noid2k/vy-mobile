import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:vy_mobile/features/home/domain/entities/page_section.dart';

part 'home_page_data.freezed.dart';
part 'home_page_data.g.dart';

@freezed
abstract class HomePageData with _$HomePageData {
  const factory HomePageData({
    required int id,
    required String slug,
    required String status,
    required int version,
    Map<String, dynamic>? hero,
    Map<String, dynamic>? about,
    String? bottomImage,
    @Default([]) List<PageSection> sections,
    String? updatedAt,
  }) = _HomePageData;

  factory HomePageData.fromJson(Map<String, dynamic> json) =>
      _$HomePageDataFromJson(json);
}
