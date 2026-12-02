part of 'saved_poems_bloc.dart';

@freezed
sealed class SavedPoemsEvent with _$SavedPoemsEvent {
  const factory SavedPoemsEvent.loadPoems() = _LoadPoems;
  const factory SavedPoemsEvent.savePoem(PoetryEntity poem) = _SavePoem;
  const factory SavedPoemsEvent.deletePoem(String title) = _DeletePoem;
}
