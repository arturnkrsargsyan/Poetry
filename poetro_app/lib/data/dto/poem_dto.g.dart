// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'poem_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PoemDto _$PoemDtoFromJson(Map<String, dynamic> json) => PoemDto(
  title: json['title'] as String,
  author: json['author'] as String,
  lines: (json['lines'] as List<dynamic>).map((e) => e as String).toList(),
  linecount: PoemDto._parseInt(json['linecount']),
);

Map<String, dynamic> _$PoemDtoToJson(PoemDto instance) => <String, dynamic>{
  'title': instance.title,
  'author': instance.author,
  'lines': instance.lines,
  'linecount': instance.linecount,
};
