import 'package:json_annotation/json_annotation.dart';

part 'experience.g.dart';

/// Portfolio project synchronized with the Django REST Framework API.
@JsonSerializable(fieldRename: FieldRename.snake)
class Experience {
  const Experience({
    required this.position,
    required this.organization,
    required this.description,
    required this.startedAt,
    this.category,
    this.endedAt,
    this.id,
  });

  // delegating to _$ExperienceFromJson(json)
  factory Experience.fromJson(Map<String, dynamic> json) =>
      _$ExperienceFromJson(json);

  @JsonKey(includeToJson: false)
  final String? id;
  final String position;
  final String organization;
  final String description;
  final String startedAt;
  @JsonKey(defaultValue: '')
  final String? category;
  final String? endedAt;

  Map<String, dynamic> toJson() => _$ExperienceToJson(this);
}
