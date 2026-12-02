// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'saved_poems_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SavedPoemsEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SavedPoemsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SavedPoemsEvent()';
}


}

/// @nodoc
class $SavedPoemsEventCopyWith<$Res>  {
$SavedPoemsEventCopyWith(SavedPoemsEvent _, $Res Function(SavedPoemsEvent) __);
}


/// Adds pattern-matching-related methods to [SavedPoemsEvent].
extension SavedPoemsEventPatterns on SavedPoemsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _LoadPoems value)?  loadPoems,TResult Function( _SavePoem value)?  savePoem,TResult Function( _DeletePoem value)?  deletePoem,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoadPoems() when loadPoems != null:
return loadPoems(_that);case _SavePoem() when savePoem != null:
return savePoem(_that);case _DeletePoem() when deletePoem != null:
return deletePoem(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _LoadPoems value)  loadPoems,required TResult Function( _SavePoem value)  savePoem,required TResult Function( _DeletePoem value)  deletePoem,}){
final _that = this;
switch (_that) {
case _LoadPoems():
return loadPoems(_that);case _SavePoem():
return savePoem(_that);case _DeletePoem():
return deletePoem(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _LoadPoems value)?  loadPoems,TResult? Function( _SavePoem value)?  savePoem,TResult? Function( _DeletePoem value)?  deletePoem,}){
final _that = this;
switch (_that) {
case _LoadPoems() when loadPoems != null:
return loadPoems(_that);case _SavePoem() when savePoem != null:
return savePoem(_that);case _DeletePoem() when deletePoem != null:
return deletePoem(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loadPoems,TResult Function( PoetryEntity poem)?  savePoem,TResult Function( String title)?  deletePoem,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoadPoems() when loadPoems != null:
return loadPoems();case _SavePoem() when savePoem != null:
return savePoem(_that.poem);case _DeletePoem() when deletePoem != null:
return deletePoem(_that.title);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loadPoems,required TResult Function( PoetryEntity poem)  savePoem,required TResult Function( String title)  deletePoem,}) {final _that = this;
switch (_that) {
case _LoadPoems():
return loadPoems();case _SavePoem():
return savePoem(_that.poem);case _DeletePoem():
return deletePoem(_that.title);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loadPoems,TResult? Function( PoetryEntity poem)?  savePoem,TResult? Function( String title)?  deletePoem,}) {final _that = this;
switch (_that) {
case _LoadPoems() when loadPoems != null:
return loadPoems();case _SavePoem() when savePoem != null:
return savePoem(_that.poem);case _DeletePoem() when deletePoem != null:
return deletePoem(_that.title);case _:
  return null;

}
}

}

/// @nodoc


class _LoadPoems implements SavedPoemsEvent {
  const _LoadPoems();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadPoems);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SavedPoemsEvent.loadPoems()';
}


}




/// @nodoc


class _SavePoem implements SavedPoemsEvent {
  const _SavePoem(this.poem);
  

 final  PoetryEntity poem;

/// Create a copy of SavedPoemsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SavePoemCopyWith<_SavePoem> get copyWith => __$SavePoemCopyWithImpl<_SavePoem>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SavePoem&&(identical(other.poem, poem) || other.poem == poem));
}


@override
int get hashCode {
    return Object.hash(runtimeType,poem);
}

@override
String toString() {
    return 'SavedPoemsEvent.savePoem(poem: $poem)';
}


}

/// @nodoc
abstract mixin class _$SavePoemCopyWith<$Res> implements $SavedPoemsEventCopyWith<$Res> {
  factory _$SavePoemCopyWith(_SavePoem value, $Res Function(_SavePoem) _then) = __$SavePoemCopyWithImpl;
@useResult
$Res call({
 PoetryEntity poem
});




}
/// @nodoc
class __$SavePoemCopyWithImpl<$Res>
    implements _$SavePoemCopyWith<$Res> {
  __$SavePoemCopyWithImpl(this._self, this._then);

  final _SavePoem _self;
  final $Res Function(_SavePoem) _then;

/// Create a copy of SavedPoemsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? poem = null,}) {
  return _then(_SavePoem(
null == poem ? _self.poem : poem // ignore: cast_nullable_to_non_nullable
as PoetryEntity,
  ));
}


}

/// @nodoc


class _DeletePoem implements SavedPoemsEvent {
  const _DeletePoem(this.title);
  

 final  String title;

/// Create a copy of SavedPoemsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeletePoemCopyWith<_DeletePoem> get copyWith => __$DeletePoemCopyWithImpl<_DeletePoem>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeletePoem&&(identical(other.title, title) || other.title == title));
}


@override
int get hashCode {
    return Object.hash(runtimeType,title);
}

@override
String toString() {
    return 'SavedPoemsEvent.deletePoem(title: $title)';
}


}

/// @nodoc
abstract mixin class _$DeletePoemCopyWith<$Res> implements $SavedPoemsEventCopyWith<$Res> {
  factory _$DeletePoemCopyWith(_DeletePoem value, $Res Function(_DeletePoem) _then) = __$DeletePoemCopyWithImpl;
@useResult
$Res call({
 String title
});




}
/// @nodoc
class __$DeletePoemCopyWithImpl<$Res>
    implements _$DeletePoemCopyWith<$Res> {
  __$DeletePoemCopyWithImpl(this._self, this._then);

  final _DeletePoem _self;
  final $Res Function(_DeletePoem) _then;

/// Create a copy of SavedPoemsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? title = null,}) {
  return _then(_DeletePoem(
null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$SavedPoemsState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SavedPoemsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SavedPoemsState()';
}


}

/// @nodoc
class $SavedPoemsStateCopyWith<$Res>  {
$SavedPoemsStateCopyWith(SavedPoemsState _, $Res Function(SavedPoemsState) __);
}


/// Adds pattern-matching-related methods to [SavedPoemsState].
extension SavedPoemsStatePatterns on SavedPoemsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _Loading value)?  loading,TResult Function( _Loaded value)?  loaded,TResult Function( _Saved value)?  saved,TResult Function( _Failure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Loaded() when loaded != null:
return loaded(_that);case _Saved() when saved != null:
return saved(_that);case _Failure() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _Loading value)  loading,required TResult Function( _Loaded value)  loaded,required TResult Function( _Saved value)  saved,required TResult Function( _Failure value)  failure,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _Loading():
return loading(_that);case _Loaded():
return loaded(_that);case _Saved():
return saved(_that);case _Failure():
return failure(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _Loading value)?  loading,TResult? Function( _Loaded value)?  loaded,TResult? Function( _Saved value)?  saved,TResult? Function( _Failure value)?  failure,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Loaded() when loaded != null:
return loaded(_that);case _Saved() when saved != null:
return saved(_that);case _Failure() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<PoetryEntity> poems)?  loaded,TResult Function( PoetryEntity poem)?  saved,TResult Function( String message)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Loaded() when loaded != null:
return loaded(_that.poems);case _Saved() when saved != null:
return saved(_that.poem);case _Failure() when failure != null:
return failure(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<PoetryEntity> poems)  loaded,required TResult Function( PoetryEntity poem)  saved,required TResult Function( String message)  failure,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _Loading():
return loading();case _Loaded():
return loaded(_that.poems);case _Saved():
return saved(_that.poem);case _Failure():
return failure(_that.message);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<PoetryEntity> poems)?  loaded,TResult? Function( PoetryEntity poem)?  saved,TResult? Function( String message)?  failure,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Loaded() when loaded != null:
return loaded(_that.poems);case _Saved() when saved != null:
return saved(_that.poem);case _Failure() when failure != null:
return failure(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements SavedPoemsState {
  const _Initial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SavedPoemsState.initial()';
}


}




/// @nodoc


class _Loading implements SavedPoemsState {
  const _Loading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SavedPoemsState.loading()';
}


}




/// @nodoc


class _Loaded implements SavedPoemsState {
  const _Loaded( List<PoetryEntity> poems): _poems = poems;
  

 final  List<PoetryEntity> _poems;
 List<PoetryEntity> get poems {
  if (_poems is EqualUnmodifiableListView) return _poems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_poems);
}


/// Create a copy of SavedPoemsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadedCopyWith<_Loaded> get copyWith => __$LoadedCopyWithImpl<_Loaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loaded&&const DeepCollectionEquality().equals(other.poems, _poems));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_poems));
}

@override
String toString() {
    return 'SavedPoemsState.loaded(poems: $poems)';
}


}

/// @nodoc
abstract mixin class _$LoadedCopyWith<$Res> implements $SavedPoemsStateCopyWith<$Res> {
  factory _$LoadedCopyWith(_Loaded value, $Res Function(_Loaded) _then) = __$LoadedCopyWithImpl;
@useResult
$Res call({
 List<PoetryEntity> poems
});




}
/// @nodoc
class __$LoadedCopyWithImpl<$Res>
    implements _$LoadedCopyWith<$Res> {
  __$LoadedCopyWithImpl(this._self, this._then);

  final _Loaded _self;
  final $Res Function(_Loaded) _then;

/// Create a copy of SavedPoemsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? poems = null,}) {
  return _then(_Loaded(
null == poems ? _self._poems : poems // ignore: cast_nullable_to_non_nullable
as List<PoetryEntity>,
  ));
}


}

/// @nodoc


class _Saved implements SavedPoemsState {
  const _Saved(this.poem);
  

 final  PoetryEntity poem;

/// Create a copy of SavedPoemsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SavedCopyWith<_Saved> get copyWith => __$SavedCopyWithImpl<_Saved>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Saved&&(identical(other.poem, poem) || other.poem == poem));
}


@override
int get hashCode {
    return Object.hash(runtimeType,poem);
}

@override
String toString() {
    return 'SavedPoemsState.saved(poem: $poem)';
}


}

/// @nodoc
abstract mixin class _$SavedCopyWith<$Res> implements $SavedPoemsStateCopyWith<$Res> {
  factory _$SavedCopyWith(_Saved value, $Res Function(_Saved) _then) = __$SavedCopyWithImpl;
@useResult
$Res call({
 PoetryEntity poem
});




}
/// @nodoc
class __$SavedCopyWithImpl<$Res>
    implements _$SavedCopyWith<$Res> {
  __$SavedCopyWithImpl(this._self, this._then);

  final _Saved _self;
  final $Res Function(_Saved) _then;

/// Create a copy of SavedPoemsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? poem = null,}) {
  return _then(_Saved(
null == poem ? _self.poem : poem // ignore: cast_nullable_to_non_nullable
as PoetryEntity,
  ));
}


}

/// @nodoc


class _Failure implements SavedPoemsState {
  const _Failure(this.message);
  

 final  String message;

/// Create a copy of SavedPoemsState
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
    return 'SavedPoemsState.failure(message: $message)';
}


}

/// @nodoc
abstract mixin class _$FailureCopyWith<$Res> implements $SavedPoemsStateCopyWith<$Res> {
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

/// Create a copy of SavedPoemsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Failure(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
