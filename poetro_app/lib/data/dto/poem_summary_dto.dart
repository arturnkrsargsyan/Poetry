import 'package:json_annotation/json_annotation.dart';
import 'package:poetro_app/data/dto/poem_dto.dart';
import 'package:poetro_app/domain/entities/poem_summary_entity.dart';

part 'poem_summary_dto.g.dart';

/// A search result: the API asked only for title, author and line count.
@JsonSerializable(createToJson: false)
class PoemSummaryDto {
  final String title;
  final String author;

  @JsonKey(fromJson: PoemDto.parseInt)
  final int linecount;

  const PoemSummaryDto({
    required this.title,
    required this.author,
    required this.linecount,
  });

  factory PoemSummaryDto.fromJson(Map<String, dynamic> json) =>
      _$PoemSummaryDtoFromJson(json);

  PoemSummaryEntity toEntity() =>
      PoemSummaryEntity(title: title, author: author, linecount: linecount);
}
