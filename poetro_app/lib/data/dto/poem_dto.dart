import 'package:json_annotation/json_annotation.dart';
import 'package:poetro_app/domain/entities/poem_entity.dart';

part 'poem_dto.g.dart';

@JsonSerializable()
class PoemDto {
  final String title;
  final String author;
  final List<String> lines;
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
}
