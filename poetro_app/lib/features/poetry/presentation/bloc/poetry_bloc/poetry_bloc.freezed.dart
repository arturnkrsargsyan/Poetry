// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'poetry_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PoetryEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PoetryEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PoetryEvent()';
}


}

/// @nodoc
class $PoetryEventCopyWith<$Res>  {
$PoetryEventCopyWith(PoetryEvent _, $Res Function(PoetryEvent) __);
}


/// Adds pattern-matching-related methods to [PoetryEvent].
extension PoetryEventPatterns on PoetryEvent {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Started value)?  started,TResult Function( _FetchPoetry value)?  fetchPoetryByKeyword,TResult Function( _FetchPoetryByTitle value)?  fetchPoetryByTitle,TResult Function( _FetchPoetryByAuthor value)?  fetchPoetryByAuthor,TResult Function( _FetchPoetryListWithCount value)?  fetchPoetryListWithCount,TResult Function( _FetchPoetryList value)?  fetchPoetryList,TResult Function( _FetchRandomSequencePoems value)?  fetchRandomSequencePoems,TResult Function( _FetchRandomPoem value)?  fetchRandomPoem,TResult Function( _SavePoetry value)?  savePoetry,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _FetchPoetry() when fetchPoetryByKeyword != null:
return fetchPoetryByKeyword(_that);case _FetchPoetryByTitle() when fetchPoetryByTitle != null:
return fetchPoetryByTitle(_that);case _FetchPoetryByAuthor() when fetchPoetryByAuthor != null:
return fetchPoetryByAuthor(_that);case _FetchPoetryListWithCount() when fetchPoetryListWithCount != null:
return fetchPoetryListWithCount(_that);case _FetchPoetryList() when fetchPoetryList != null:
return fetchPoetryList(_that);case _FetchRandomSequencePoems() when fetchRandomSequencePoems != null:
return fetchRandomSequencePoems(_that);case _FetchRandomPoem() when fetchRandomPoem != null:
return fetchRandomPoem(_that);case _SavePoetry() when savePoetry != null:
return savePoetry(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Started value)  started,required TResult Function( _FetchPoetry value)  fetchPoetryByKeyword,required TResult Function( _FetchPoetryByTitle value)  fetchPoetryByTitle,required TResult Function( _FetchPoetryByAuthor value)  fetchPoetryByAuthor,required TResult Function( _FetchPoetryListWithCount value)  fetchPoetryListWithCount,required TResult Function( _FetchPoetryList value)  fetchPoetryList,required TResult Function( _FetchRandomSequencePoems value)  fetchRandomSequencePoems,required TResult Function( _FetchRandomPoem value)  fetchRandomPoem,required TResult Function( _SavePoetry value)  savePoetry,}){
final _that = this;
switch (_that) {
case _Started():
return started(_that);case _FetchPoetry():
return fetchPoetryByKeyword(_that);case _FetchPoetryByTitle():
return fetchPoetryByTitle(_that);case _FetchPoetryByAuthor():
return fetchPoetryByAuthor(_that);case _FetchPoetryListWithCount():
return fetchPoetryListWithCount(_that);case _FetchPoetryList():
return fetchPoetryList(_that);case _FetchRandomSequencePoems():
return fetchRandomSequencePoems(_that);case _FetchRandomPoem():
return fetchRandomPoem(_that);case _SavePoetry():
return savePoetry(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Started value)?  started,TResult? Function( _FetchPoetry value)?  fetchPoetryByKeyword,TResult? Function( _FetchPoetryByTitle value)?  fetchPoetryByTitle,TResult? Function( _FetchPoetryByAuthor value)?  fetchPoetryByAuthor,TResult? Function( _FetchPoetryListWithCount value)?  fetchPoetryListWithCount,TResult? Function( _FetchPoetryList value)?  fetchPoetryList,TResult? Function( _FetchRandomSequencePoems value)?  fetchRandomSequencePoems,TResult? Function( _FetchRandomPoem value)?  fetchRandomPoem,TResult? Function( _SavePoetry value)?  savePoetry,}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _FetchPoetry() when fetchPoetryByKeyword != null:
return fetchPoetryByKeyword(_that);case _FetchPoetryByTitle() when fetchPoetryByTitle != null:
return fetchPoetryByTitle(_that);case _FetchPoetryByAuthor() when fetchPoetryByAuthor != null:
return fetchPoetryByAuthor(_that);case _FetchPoetryListWithCount() when fetchPoetryListWithCount != null:
return fetchPoetryListWithCount(_that);case _FetchPoetryList() when fetchPoetryList != null:
return fetchPoetryList(_that);case _FetchRandomSequencePoems() when fetchRandomSequencePoems != null:
return fetchRandomSequencePoems(_that);case _FetchRandomPoem() when fetchRandomPoem != null:
return fetchRandomPoem(_that);case _SavePoetry() when savePoetry != null:
return savePoetry(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( String keyword)?  fetchPoetryByKeyword,TResult Function( String title)?  fetchPoetryByTitle,TResult Function( String author)?  fetchPoetryByAuthor,TResult Function( int count)?  fetchPoetryListWithCount,TResult Function()?  fetchPoetryList,TResult Function( int count)?  fetchRandomSequencePoems,TResult Function()?  fetchRandomPoem,TResult Function( PoetryModel poetry)?  savePoetry,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _FetchPoetry() when fetchPoetryByKeyword != null:
return fetchPoetryByKeyword(_that.keyword);case _FetchPoetryByTitle() when fetchPoetryByTitle != null:
return fetchPoetryByTitle(_that.title);case _FetchPoetryByAuthor() when fetchPoetryByAuthor != null:
return fetchPoetryByAuthor(_that.author);case _FetchPoetryListWithCount() when fetchPoetryListWithCount != null:
return fetchPoetryListWithCount(_that.count);case _FetchPoetryList() when fetchPoetryList != null:
return fetchPoetryList();case _FetchRandomSequencePoems() when fetchRandomSequencePoems != null:
return fetchRandomSequencePoems(_that.count);case _FetchRandomPoem() when fetchRandomPoem != null:
return fetchRandomPoem();case _SavePoetry() when savePoetry != null:
return savePoetry(_that.poetry);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( String keyword)  fetchPoetryByKeyword,required TResult Function( String title)  fetchPoetryByTitle,required TResult Function( String author)  fetchPoetryByAuthor,required TResult Function( int count)  fetchPoetryListWithCount,required TResult Function()  fetchPoetryList,required TResult Function( int count)  fetchRandomSequencePoems,required TResult Function()  fetchRandomPoem,required TResult Function( PoetryModel poetry)  savePoetry,}) {final _that = this;
switch (_that) {
case _Started():
return started();case _FetchPoetry():
return fetchPoetryByKeyword(_that.keyword);case _FetchPoetryByTitle():
return fetchPoetryByTitle(_that.title);case _FetchPoetryByAuthor():
return fetchPoetryByAuthor(_that.author);case _FetchPoetryListWithCount():
return fetchPoetryListWithCount(_that.count);case _FetchPoetryList():
return fetchPoetryList();case _FetchRandomSequencePoems():
return fetchRandomSequencePoems(_that.count);case _FetchRandomPoem():
return fetchRandomPoem();case _SavePoetry():
return savePoetry(_that.poetry);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( String keyword)?  fetchPoetryByKeyword,TResult? Function( String title)?  fetchPoetryByTitle,TResult? Function( String author)?  fetchPoetryByAuthor,TResult? Function( int count)?  fetchPoetryListWithCount,TResult? Function()?  fetchPoetryList,TResult? Function( int count)?  fetchRandomSequencePoems,TResult? Function()?  fetchRandomPoem,TResult? Function( PoetryModel poetry)?  savePoetry,}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _FetchPoetry() when fetchPoetryByKeyword != null:
return fetchPoetryByKeyword(_that.keyword);case _FetchPoetryByTitle() when fetchPoetryByTitle != null:
return fetchPoetryByTitle(_that.title);case _FetchPoetryByAuthor() when fetchPoetryByAuthor != null:
return fetchPoetryByAuthor(_that.author);case _FetchPoetryListWithCount() when fetchPoetryListWithCount != null:
return fetchPoetryListWithCount(_that.count);case _FetchPoetryList() when fetchPoetryList != null:
return fetchPoetryList();case _FetchRandomSequencePoems() when fetchRandomSequencePoems != null:
return fetchRandomSequencePoems(_that.count);case _FetchRandomPoem() when fetchRandomPoem != null:
return fetchRandomPoem();case _SavePoetry() when savePoetry != null:
return savePoetry(_that.poetry);case _:
  return null;

}
}

}

/// @nodoc


class _Started implements PoetryEvent {
  const _Started();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PoetryEvent.started()';
}


}




/// @nodoc


class _FetchPoetry implements PoetryEvent {
  const _FetchPoetry(this.keyword);
  

 final  String keyword;

/// Create a copy of PoetryEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FetchPoetryCopyWith<_FetchPoetry> get copyWith => __$FetchPoetryCopyWithImpl<_FetchPoetry>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FetchPoetry&&(identical(other.keyword, keyword) || other.keyword == keyword));
}


@override
int get hashCode {
    return Object.hash(runtimeType,keyword);
}

@override
String toString() {
    return 'PoetryEvent.fetchPoetryByKeyword(keyword: $keyword)';
}


}

/// @nodoc
abstract mixin class _$FetchPoetryCopyWith<$Res> implements $PoetryEventCopyWith<$Res> {
  factory _$FetchPoetryCopyWith(_FetchPoetry value, $Res Function(_FetchPoetry) _then) = __$FetchPoetryCopyWithImpl;
@useResult
$Res call({
 String keyword
});




}
/// @nodoc
class __$FetchPoetryCopyWithImpl<$Res>
    implements _$FetchPoetryCopyWith<$Res> {
  __$FetchPoetryCopyWithImpl(this._self, this._then);

  final _FetchPoetry _self;
  final $Res Function(_FetchPoetry) _then;

/// Create a copy of PoetryEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? keyword = null,}) {
  return _then(_FetchPoetry(
null == keyword ? _self.keyword : keyword // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _FetchPoetryByTitle implements PoetryEvent {
  const _FetchPoetryByTitle(this.title);
  

 final  String title;

/// Create a copy of PoetryEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FetchPoetryByTitleCopyWith<_FetchPoetryByTitle> get copyWith => __$FetchPoetryByTitleCopyWithImpl<_FetchPoetryByTitle>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FetchPoetryByTitle&&(identical(other.title, title) || other.title == title));
}


@override
int get hashCode {
    return Object.hash(runtimeType,title);
}

@override
String toString() {
    return 'PoetryEvent.fetchPoetryByTitle(title: $title)';
}


}

/// @nodoc
abstract mixin class _$FetchPoetryByTitleCopyWith<$Res> implements $PoetryEventCopyWith<$Res> {
  factory _$FetchPoetryByTitleCopyWith(_FetchPoetryByTitle value, $Res Function(_FetchPoetryByTitle) _then) = __$FetchPoetryByTitleCopyWithImpl;
@useResult
$Res call({
 String title
});




}
/// @nodoc
class __$FetchPoetryByTitleCopyWithImpl<$Res>
    implements _$FetchPoetryByTitleCopyWith<$Res> {
  __$FetchPoetryByTitleCopyWithImpl(this._self, this._then);

  final _FetchPoetryByTitle _self;
  final $Res Function(_FetchPoetryByTitle) _then;

/// Create a copy of PoetryEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? title = null,}) {
  return _then(_FetchPoetryByTitle(
null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _FetchPoetryByAuthor implements PoetryEvent {
  const _FetchPoetryByAuthor(this.author);
  

 final  String author;

/// Create a copy of PoetryEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FetchPoetryByAuthorCopyWith<_FetchPoetryByAuthor> get copyWith => __$FetchPoetryByAuthorCopyWithImpl<_FetchPoetryByAuthor>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FetchPoetryByAuthor&&(identical(other.author, author) || other.author == author));
}


@override
int get hashCode {
    return Object.hash(runtimeType,author);
}

@override
String toString() {
    return 'PoetryEvent.fetchPoetryByAuthor(author: $author)';
}


}

/// @nodoc
abstract mixin class _$FetchPoetryByAuthorCopyWith<$Res> implements $PoetryEventCopyWith<$Res> {
  factory _$FetchPoetryByAuthorCopyWith(_FetchPoetryByAuthor value, $Res Function(_FetchPoetryByAuthor) _then) = __$FetchPoetryByAuthorCopyWithImpl;
@useResult
$Res call({
 String author
});




}
/// @nodoc
class __$FetchPoetryByAuthorCopyWithImpl<$Res>
    implements _$FetchPoetryByAuthorCopyWith<$Res> {
  __$FetchPoetryByAuthorCopyWithImpl(this._self, this._then);

  final _FetchPoetryByAuthor _self;
  final $Res Function(_FetchPoetryByAuthor) _then;

/// Create a copy of PoetryEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? author = null,}) {
  return _then(_FetchPoetryByAuthor(
null == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _FetchPoetryListWithCount implements PoetryEvent {
  const _FetchPoetryListWithCount(this.count);
  

 final  int count;

/// Create a copy of PoetryEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FetchPoetryListWithCountCopyWith<_FetchPoetryListWithCount> get copyWith => __$FetchPoetryListWithCountCopyWithImpl<_FetchPoetryListWithCount>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FetchPoetryListWithCount&&(identical(other.count, count) || other.count == count));
}


@override
int get hashCode {
    return Object.hash(runtimeType,count);
}

@override
String toString() {
    return 'PoetryEvent.fetchPoetryListWithCount(count: $count)';
}


}

/// @nodoc
abstract mixin class _$FetchPoetryListWithCountCopyWith<$Res> implements $PoetryEventCopyWith<$Res> {
  factory _$FetchPoetryListWithCountCopyWith(_FetchPoetryListWithCount value, $Res Function(_FetchPoetryListWithCount) _then) = __$FetchPoetryListWithCountCopyWithImpl;
@useResult
$Res call({
 int count
});




}
/// @nodoc
class __$FetchPoetryListWithCountCopyWithImpl<$Res>
    implements _$FetchPoetryListWithCountCopyWith<$Res> {
  __$FetchPoetryListWithCountCopyWithImpl(this._self, this._then);

  final _FetchPoetryListWithCount _self;
  final $Res Function(_FetchPoetryListWithCount) _then;

/// Create a copy of PoetryEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? count = null,}) {
  return _then(_FetchPoetryListWithCount(
null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _FetchPoetryList implements PoetryEvent {
  const _FetchPoetryList();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FetchPoetryList);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PoetryEvent.fetchPoetryList()';
}


}




/// @nodoc


class _FetchRandomSequencePoems implements PoetryEvent {
  const _FetchRandomSequencePoems(this.count);
  

 final  int count;

/// Create a copy of PoetryEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FetchRandomSequencePoemsCopyWith<_FetchRandomSequencePoems> get copyWith => __$FetchRandomSequencePoemsCopyWithImpl<_FetchRandomSequencePoems>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FetchRandomSequencePoems&&(identical(other.count, count) || other.count == count));
}


@override
int get hashCode {
    return Object.hash(runtimeType,count);
}

@override
String toString() {
    return 'PoetryEvent.fetchRandomSequencePoems(count: $count)';
}


}

/// @nodoc
abstract mixin class _$FetchRandomSequencePoemsCopyWith<$Res> implements $PoetryEventCopyWith<$Res> {
  factory _$FetchRandomSequencePoemsCopyWith(_FetchRandomSequencePoems value, $Res Function(_FetchRandomSequencePoems) _then) = __$FetchRandomSequencePoemsCopyWithImpl;
@useResult
$Res call({
 int count
});




}
/// @nodoc
class __$FetchRandomSequencePoemsCopyWithImpl<$Res>
    implements _$FetchRandomSequencePoemsCopyWith<$Res> {
  __$FetchRandomSequencePoemsCopyWithImpl(this._self, this._then);

  final _FetchRandomSequencePoems _self;
  final $Res Function(_FetchRandomSequencePoems) _then;

/// Create a copy of PoetryEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? count = null,}) {
  return _then(_FetchRandomSequencePoems(
null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _FetchRandomPoem implements PoetryEvent {
  const _FetchRandomPoem();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FetchRandomPoem);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PoetryEvent.fetchRandomPoem()';
}


}




/// @nodoc


class _SavePoetry implements PoetryEvent {
  const _SavePoetry(this.poetry);
  

 final  PoetryModel poetry;

/// Create a copy of PoetryEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SavePoetryCopyWith<_SavePoetry> get copyWith => __$SavePoetryCopyWithImpl<_SavePoetry>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SavePoetry&&(identical(other.poetry, poetry) || other.poetry == poetry));
}


@override
int get hashCode {
    return Object.hash(runtimeType,poetry);
}

@override
String toString() {
    return 'PoetryEvent.savePoetry(poetry: $poetry)';
}


}

/// @nodoc
abstract mixin class _$SavePoetryCopyWith<$Res> implements $PoetryEventCopyWith<$Res> {
  factory _$SavePoetryCopyWith(_SavePoetry value, $Res Function(_SavePoetry) _then) = __$SavePoetryCopyWithImpl;
@useResult
$Res call({
 PoetryModel poetry
});




}
/// @nodoc
class __$SavePoetryCopyWithImpl<$Res>
    implements _$SavePoetryCopyWith<$Res> {
  __$SavePoetryCopyWithImpl(this._self, this._then);

  final _SavePoetry _self;
  final $Res Function(_SavePoetry) _then;

/// Create a copy of PoetryEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? poetry = null,}) {
  return _then(_SavePoetry(
null == poetry ? _self.poetry : poetry // ignore: cast_nullable_to_non_nullable
as PoetryModel,
  ));
}


}

/// @nodoc
mixin _$PoetryState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PoetryState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PoetryState()';
}


}

/// @nodoc
class $PoetryStateCopyWith<$Res>  {
$PoetryStateCopyWith(PoetryState _, $Res Function(PoetryState) __);
}


/// Adds pattern-matching-related methods to [PoetryState].
extension PoetryStatePatterns on PoetryState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _Loading value)?  loading,TResult Function( _Fetched value)?  fetched,TResult Function( _Failure value)?  failure,TResult Function( _Saved value)?  saved,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Fetched() when fetched != null:
return fetched(_that);case _Failure() when failure != null:
return failure(_that);case _Saved() when saved != null:
return saved(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _Loading value)  loading,required TResult Function( _Fetched value)  fetched,required TResult Function( _Failure value)  failure,required TResult Function( _Saved value)  saved,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _Loading():
return loading(_that);case _Fetched():
return fetched(_that);case _Failure():
return failure(_that);case _Saved():
return saved(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _Loading value)?  loading,TResult? Function( _Fetched value)?  fetched,TResult? Function( _Failure value)?  failure,TResult? Function( _Saved value)?  saved,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Fetched() when fetched != null:
return fetched(_that);case _Failure() when failure != null:
return failure(_that);case _Saved() when saved != null:
return saved(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<PoetryModel> poetryList)?  fetched,TResult Function( String message)?  failure,TResult Function()?  saved,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Fetched() when fetched != null:
return fetched(_that.poetryList);case _Failure() when failure != null:
return failure(_that.message);case _Saved() when saved != null:
return saved();case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<PoetryModel> poetryList)  fetched,required TResult Function( String message)  failure,required TResult Function()  saved,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _Loading():
return loading();case _Fetched():
return fetched(_that.poetryList);case _Failure():
return failure(_that.message);case _Saved():
return saved();case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<PoetryModel> poetryList)?  fetched,TResult? Function( String message)?  failure,TResult? Function()?  saved,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Fetched() when fetched != null:
return fetched(_that.poetryList);case _Failure() when failure != null:
return failure(_that.message);case _Saved() when saved != null:
return saved();case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements PoetryState {
  const _Initial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PoetryState.initial()';
}


}




/// @nodoc


class _Loading implements PoetryState {
  const _Loading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PoetryState.loading()';
}


}




/// @nodoc


class _Fetched implements PoetryState {
  const _Fetched( List<PoetryModel> poetryList): _poetryList = poetryList;
  

 final  List<PoetryModel> _poetryList;
 List<PoetryModel> get poetryList {
  if (_poetryList is EqualUnmodifiableListView) return _poetryList;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_poetryList);
}


/// Create a copy of PoetryState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FetchedCopyWith<_Fetched> get copyWith => __$FetchedCopyWithImpl<_Fetched>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Fetched&&const DeepCollectionEquality().equals(other.poetryList, _poetryList));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_poetryList));
}

@override
String toString() {
    return 'PoetryState.fetched(poetryList: $poetryList)';
}


}

/// @nodoc
abstract mixin class _$FetchedCopyWith<$Res> implements $PoetryStateCopyWith<$Res> {
  factory _$FetchedCopyWith(_Fetched value, $Res Function(_Fetched) _then) = __$FetchedCopyWithImpl;
@useResult
$Res call({
 List<PoetryModel> poetryList
});




}
/// @nodoc
class __$FetchedCopyWithImpl<$Res>
    implements _$FetchedCopyWith<$Res> {
  __$FetchedCopyWithImpl(this._self, this._then);

  final _Fetched _self;
  final $Res Function(_Fetched) _then;

/// Create a copy of PoetryState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? poetryList = null,}) {
  return _then(_Fetched(
null == poetryList ? _self._poetryList : poetryList // ignore: cast_nullable_to_non_nullable
as List<PoetryModel>,
  ));
}


}

/// @nodoc


class _Failure implements PoetryState {
  const _Failure(this.message);
  

 final  String message;

/// Create a copy of PoetryState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FailureCopyWith<_Failure> get copyWith => __$FailureCopyWithImpl<_Failure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Failure&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString() {
    return 'PoetryState.failure(message: $message)';
}


}

/// @nodoc
abstract mixin class _$FailureCopyWith<$Res> implements $PoetryStateCopyWith<$Res> {
  factory _$FailureCopyWith(_Failure value, $Res Function(_Failure) _then) = __$FailureCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$FailureCopyWithImpl<$Res>
    implements _$FailureCopyWith<$Res> {
  __$FailureCopyWithImpl(this._self, this._then);

  final _Failure _self;
  final $Res Function(_Failure) _then;

/// Create a copy of PoetryState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Failure(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _Saved implements PoetryState {
  const _Saved();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Saved);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PoetryState.saved()';
}


}




// dart format on
