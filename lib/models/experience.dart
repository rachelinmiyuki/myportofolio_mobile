import 'package:json_annotation/json_annotation.dart';

part 'experience.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class Experience {
  const Experience({
    this.id,
    required this.title,
    required this.description,
    required this.category,
    this.thumbnail = '',
    this.startedAt,
    this.endedAt,
    this.isOngoing = false,
    this.categoryDisplay = '',
    this.starCount = 0,
    this.isStarred = false,
    this.starredByNames = '',
  });

  factory Experience.fromJson(Map<String, dynamic> json) =>
      _$ExperienceFromJson(json);

  // Field read-only dari server: tidak ikut dikirim saat POST.
  @JsonKey(includeToJson: false)
  final String? id;
  final String? startedAt; // auto_now_add di Django
  @JsonKey(includeToJson: false, defaultValue: false)
  final bool isOngoing;
  @JsonKey(includeToJson: false, defaultValue: '')
  final String categoryDisplay;
  @JsonKey(includeToJson: false, defaultValue: 0)
  final int starCount;
  @JsonKey(includeToJson: false, defaultValue: false)
  final bool isStarred;
  @JsonKey(includeToJson: false, defaultValue: '')
  final String starredByNames;

  final String title;
  final String description;
  final String category;
  @JsonKey(defaultValue: '')
  final String thumbnail;
  final String? endedAt; // ISO 8601, null = masih berlangsung

  Map<String, dynamic> toJson() => _$ExperienceToJson(this);

  static String _fmt(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}/'
      '${d.month.toString().padLeft(2, '0')}/${d.year}';

  /// Contoh: "12/03/2025 - Sekarang"
  String get periodLabel {
    final start = startedAt == null ? null : DateTime.tryParse(startedAt!);
    final end = endedAt == null ? null : DateTime.tryParse(endedAt!);
    final startText = start == null ? '-' : _fmt(start.toLocal());
    final endText = end == null ? 'Sekarang' : _fmt(end.toLocal());
    return '$startText - $endText';
  }
}
