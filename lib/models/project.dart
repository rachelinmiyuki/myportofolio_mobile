import 'package:json_annotation/json_annotation.dart';

part 'project.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class Project {
  const Project({
    this.id,
    required this.title,
    required this.description,
    required this.projectType,
    this.thumbnail = '',
    this.tag1 = '',
    this.tag2 = '',
    this.tag3 = '',
    this.tag4 = '',
    this.detailUrl = '',
    this.projectTypeDisplay = '',
    this.starCount = 0,
    this.isStarred = false,
    this.starredByNames = '',
  });

  factory Project.fromJson(Map<String, dynamic> json) =>
      _$ProjectFromJson(json);

  // read-only dari server: jangan ikut dikirim saat POST
  @JsonKey(includeToJson: false)
  final String? id; // ganti ke int? kalau pk-nya integer
  @JsonKey(includeToJson: false, defaultValue: '')
  final String projectTypeDisplay;
  @JsonKey(includeToJson: false, defaultValue: 0)
  final int starCount;
  @JsonKey(includeToJson: false, defaultValue: false)
  final bool isStarred;
  @JsonKey(includeToJson: false, defaultValue: '')
  final String starredByNames;

  final String title;
  final String description;
  final String projectType;
  @JsonKey(defaultValue: '')
  final String thumbnail;
  @JsonKey(defaultValue: '')
  final String tag1;
  @JsonKey(defaultValue: '')
  final String tag2;
  @JsonKey(defaultValue: '')
  final String tag3;
  @JsonKey(defaultValue: '')
  final String tag4;
  @JsonKey(defaultValue: '')
  final String detailUrl;

  /// Helper untuk UI: tag yang tidak kosong saja.
  List<String> get tags =>
      [tag1, tag2, tag3, tag4].where((t) => t.isNotEmpty).toList();

  Map<String, dynamic> toJson() => _$ProjectToJson(this);
}
