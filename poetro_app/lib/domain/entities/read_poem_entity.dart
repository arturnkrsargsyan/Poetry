import 'package:poetro_app/domain/entities/poem_entity.dart';

/// A poem from the reading history, and when it was last opened.
class ReadPoemEntity {
  final PoemEntity poem;
  final DateTime readAt;

  const ReadPoemEntity({required this.poem, required this.readAt});
}
