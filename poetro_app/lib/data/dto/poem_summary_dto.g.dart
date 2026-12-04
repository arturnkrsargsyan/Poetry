// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'poem_summary_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PoemSummaryDto _$PoemSummaryDtoFromJson(Map<String, dynamic> json) =>
    PoemSummaryDto(
      title: json['title'] as String,
      author: json['author'] as String,
      linecount: PoemDto.parseInt(json['linecount']),
    );
