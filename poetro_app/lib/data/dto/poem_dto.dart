import 'package:json_annotation/json_annotation.dart';
import 'package:poetro_app/domain/entities/poem_entity.dart';

part 'poem_dto.g.dart';

@JsonSerializable()
class PoemDto {
  final String title;
  final String author;
  final List<String> lines;

  /// PoetryDB sends this as a string (`"14"`), so it's parsed here.
  @JsonKey(fromJson: _parseInt)
  final int linecount;

  const PoemDto({
    required this.title,
    required this.author,
    required this.lines,
    required this.linecount,
  });

  factory PoemDto.fromJson(Map<String, dynamic> json) =>
      _$PoemDtoFromJson(json);

  Map<String, dynamic> toJson() => _$PoemDtoToJson(this);

  PoemEntity toEntity() => PoemEntity(
    title: title,
    author: author,
    lines: lines,
    linecount: linecount,
  );

  /// Accepts `14` or `"14"`; anything unparsable becomes 0.
  static int _parseInt(Object? value) => switch (value) {
    int() => value,
    String() => int.tryParse(value) ?? 0,
    _ => 0,
  };
}
