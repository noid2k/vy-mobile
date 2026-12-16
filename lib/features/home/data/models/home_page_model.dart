import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:vy_mobile/features/home/domain/entities/home_page_data.dart';
import 'package:vy_mobile/features/home/domain/entities/page_section.dart';

part 'home_page_model.freezed.dart';
part 'home_page_model.g.dart';

@freezed
abstract class HomePageModel with _$HomePageModel {
  const HomePageModel._();

  const factory HomePageModel({
    required int id,
    required String slug,
    required String status,
    required int version,
    Map<String, dynamic>? hero,
    Map<String, dynamic>? about,
    String? bottomImage,
    @Default([]) List<PageSectionModel> sections,
    String? updatedAt,
  }) = _HomePageModel;

  factory HomePageModel.fromJson(Map<String, dynamic> json) =>
      _$HomePageModelFromJson(json);

  HomePageData toEntity() => HomePageData(
        id: id,
        slug: slug,
        status: status,
        version: version,
        hero: hero,
        about: about,
        bottomImage: bottomImage,
        sections: sections.map((s) => s.toEntity()).toList(),
        updatedAt: updatedAt,
      );
}

@freezed
abstract class PageSectionModel with _$PageSectionModel {
  const PageSectionModel._();

  const factory PageSectionModel({
    required int id,
    required String type,
    required int order,
    required bool isEnabled,
    @Default({}) Map<String, dynamic> data,
  }) = _PageSectionModel;

  factory PageSectionModel.fromJson(Map<String, dynamic> json) =>
      _$PageSectionModelFromJson(json);

  PageSection toEntity() => PageSection(
        id: id,
        type: type,
        order: order,
        isEnabled: isEnabled,
        data: data,
      );
}
