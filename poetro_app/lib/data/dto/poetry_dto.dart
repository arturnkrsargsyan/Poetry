import 'package:json_annotation/json_annotation.dart';
import 'package:poetro_app/domain/entities/poetry_entity.dart';

part 'poetry_dto.g.dart';

@JsonSerializable()
class PoetryDTO {
  final String title;
  final String author;
  final List<String> lines;
  final int linecount;

  const PoetryDTO({
    required this.title,
    required this.author,
    required this.lines,
    required this.linecount,
  });

  factory PoetryDTO.fromJson(Map<String, dynamic> json) =>
      _$PoetryDTOFromJson(json);

  Map<String, dynamic> toJson() => _$PoetryDTOToJson(this);

  factory PoetryDTO.fromEntity(PoetryEntity entity) => PoetryDTO(
    title: entity.title,
    author: entity.author,
    lines: entity.lines,
    linecount: entity.linecount,
  );

  PoetryEntity toEntity() => PoetryEntity(
    title: title,
    author: author,
    lines: lines,
    linecount: linecount,
  );
}
