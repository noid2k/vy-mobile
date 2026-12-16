import 'package:freezed_annotation/freezed_annotation.dart';

part 'page_section.freezed.dart';
part 'page_section.g.dart';

@freezed
abstract class PageSection with _$PageSection {
  const factory PageSection({
    required int id,
    required String type,
    required int order,
    required bool isEnabled,
    @Default({}) Map<String, dynamic> data,
  }) = _PageSection;

  factory PageSection.fromJson(Map<String, dynamic> json) =>
      _$PageSectionFromJson(json);
}
