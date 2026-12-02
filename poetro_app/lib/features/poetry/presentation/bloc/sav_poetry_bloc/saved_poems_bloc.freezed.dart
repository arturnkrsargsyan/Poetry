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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Started value)?  started,TResult Function( _DeletePoem value)?  deletePoem,TResult Function( _DeleteAllPoems value)?  deleteAllPoems,TResult Function( _LoadPoems value)?  loadPoems,TResult Function( _SavePoem value)?  savePoem,TResult Function( _UpdatePoem value)?  updatePoem,TResult Function( _SearchPoem value)?  searchPoem,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _DeletePoem() when deletePoem != null:
return deletePoem(_that);case _DeleteAllPoems() when deleteAllPoems != null:
return deleteAllPoems(_that);case _LoadPoems() when loadPoems != null:
return loadPoems(_that);case _SavePoem() when savePoem != null:
return savePoem(_that);case _UpdatePoem() when updatePoem != null:
return updatePoem(_that);case _SearchPoem() when searchPoem != null:
return searchPoem(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Started value)  started,required TResult Function( _DeletePoem value)  deletePoem,required TResult Function( _DeleteAllPoems value)  deleteAllPoems,required TResult Function( _LoadPoems value)  loadPoems,required TResult Function( _SavePoem value)  savePoem,required TResult Function( _UpdatePoem value)  updatePoem,required TResult Function( _SearchPoem value)  searchPoem,}){
final _that = this;
switch (_that) {
case _Started():
return started(_that);case _DeletePoem():
return deletePoem(_that);case _DeleteAllPoems():
return deleteAllPoems(_that);case _LoadPoems():
return loadPoems(_that);case _SavePoem():
return savePoem(_that);case _UpdatePoem():
return updatePoem(_that);case _SearchPoem():
return searchPoem(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Started value)?  started,TResult? Function( _DeletePoem value)?  deletePoem,TResult? Function( _DeleteAllPoems value)?  deleteAllPoems,TResult? Function( _LoadPoems value)?  loadPoems,TResult? Function( _SavePoem value)?  savePoem,TResult? Function( _UpdatePoem value)?  updatePoem,TResult? Function( _SearchPoem value)?  searchPoem,}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _DeletePoem() when deletePoem != null:
return deletePoem(_that);case _DeleteAllPoems() when deleteAllPoems != null:
return deleteAllPoems(_that);case _LoadPoems() when loadPoems != null:
return loadPoems(_that);case _SavePoem() when savePoem != null:
return savePoem(_that);case _UpdatePoem() when updatePoem != null:
return updatePoem(_that);case _SearchPoem() when searchPoem != null:
return searchPoem(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( String title)?  deletePoem,TResult Function()?  deleteAllPoems,TResult Function()?  loadPoems,TResult Function( PoetryModel poetry)?  savePoem,TResult Function( PoetryModel poetry)?  updatePoem,TResult Function( String title)?  searchPoem,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _DeletePoem() when deletePoem != null:
return deletePoem(_that.title);case _DeleteAllPoems() when deleteAllPoems != null:
return deleteAllPoems();case _LoadPoems() when loadPoems != null:
return loadPoems();case _SavePoem() when savePoem != null:
return savePoem(_that.poetry);case _UpdatePoem() when updatePoem != null:
return updatePoem(_that.poetry);case _SearchPoem() when searchPoem != null:
return searchPoem(_that.title);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( String title)  deletePoem,required TResult Function()  deleteAllPoems,required TResult Function()  loadPoems,required TResult Function( PoetryModel poetry)  savePoem,required TResult Function( PoetryModel poetry)  updatePoem,required TResult Function( String title)  searchPoem,}) {final _that = this;
switch (_that) {
case _Started():
return started();case _DeletePoem():
return deletePoem(_that.title);case _DeleteAllPoems():
return deleteAllPoems();case _LoadPoems():
return loadPoems();case _SavePoem():
return savePoem(_that.poetry);case _UpdatePoem():
return updatePoem(_that.poetry);case _SearchPoem():
return searchPoem(_that.title);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( String title)?  deletePoem,TResult? Function()?  deleteAllPoems,TResult? Function()?  loadPoems,TResult? Function( PoetryModel poetry)?  savePoem,TResult? Function( PoetryModel poetry)?  updatePoem,TResult? Function( String title)?  searchPoem,}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _DeletePoem() when deletePoem != null:
return deletePoem(_that.title);case _DeleteAllPoems() when deleteAllPoems != null:
return deleteAllPoems();case _LoadPoems() when loadPoems != null:
return loadPoems();case _SavePoem() when savePoem != null:
return savePoem(_that.poetry);case _UpdatePoem() when updatePoem != null:
return updatePoem(_that.poetry);case _SearchPoem() when searchPoem != null:
return searchPoem(_that.title);case _:
  return null;

}
}

}

/// @nodoc


class _Started implements SavedPoemsEvent {
  const _Started();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SavedPoemsEvent.started()';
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


class _DeleteAllPoems implements SavedPoemsEvent {
  const _DeleteAllPoems();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteAllPoems);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SavedPoemsEvent.deleteAllPoems()';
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
  const _SavePoem(this.poetry);
  

 final  PoetryModel poetry;

/// Create a copy of SavedPoemsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SavePoemCopyWith<_SavePoem> get copyWith => __$SavePoemCopyWithImpl<_SavePoem>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SavePoem&&(identical(other.poetry, poetry) || other.poetry == poetry));
}


@override
int get hashCode {
    return Object.hash(runtimeType,poetry);
}

@override
String toString() {
    return 'SavedPoemsEvent.savePoem(poetry: $poetry)';
}


}

/// @nodoc
abstract mixin class _$SavePoemCopyWith<$Res> implements $SavedPoemsEventCopyWith<$Res> {
  factory _$SavePoemCopyWith(_SavePoem value, $Res Function(_SavePoem) _then) = __$SavePoemCopyWithImpl;
@useResult
$Res call({
 PoetryModel poetry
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
@pragma('vm:prefer-inline') $Res call({Object? poetry = null,}) {
  return _then(_SavePoem(
null == poetry ? _self.poetry : poetry // ignore: cast_nullable_to_non_nullable
as PoetryModel,
  ));
}


}

/// @nodoc


class _UpdatePoem implements SavedPoemsEvent {
  const _UpdatePoem(this.poetry);
  

 final  PoetryModel poetry;

/// Create a copy of SavedPoemsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdatePoemCopyWith<_UpdatePoem> get copyWith => __$UpdatePoemCopyWithImpl<_UpdatePoem>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdatePoem&&(identical(other.poetry, poetry) || other.poetry == poetry));
}


@override
int get hashCode {
    return Object.hash(runtimeType,poetry);
}

@override
String toString() {
    return 'SavedPoemsEvent.updatePoem(poetry: $poetry)';
}


}

/// @nodoc
abstract mixin class _$UpdatePoemCopyWith<$Res> implements $SavedPoemsEventCopyWith<$Res> {
  factory _$UpdatePoemCopyWith(_UpdatePoem value, $Res Function(_UpdatePoem) _then) = __$UpdatePoemCopyWithImpl;
@useResult
$Res call({
 PoetryModel poetry
});




}
/// @nodoc
class __$UpdatePoemCopyWithImpl<$Res>
    implements _$UpdatePoemCopyWith<$Res> {
  __$UpdatePoemCopyWithImpl(this._self, this._then);

  final _UpdatePoem _self;
  final $Res Function(_UpdatePoem) _then;

/// Create a copy of SavedPoemsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? poetry = null,}) {
  return _then(_UpdatePoem(
null == poetry ? _self.poetry : poetry // ignore: cast_nullable_to_non_nullable
as PoetryModel,
  ));
}


}

/// @nodoc


class _SearchPoem implements SavedPoemsEvent {
  const _SearchPoem(this.title);
  

 final  String title;

/// Create a copy of SavedPoemsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchPoemCopyWith<_SearchPoem> get copyWith => __$SearchPoemCopyWithImpl<_SearchPoem>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SearchPoem&&(identical(other.title, title) || other.title == title));
}


@override
int get hashCode {
    return Object.hash(runtimeType,title);
}

@override
String toString() {
    return 'SavedPoemsEvent.searchPoem(title: $title)';
}


}

/// @nodoc
abstract mixin class _$SearchPoemCopyWith<$Res> implements $SavedPoemsEventCopyWith<$Res> {
  factory _$SearchPoemCopyWith(_SearchPoem value, $Res Function(_SearchPoem) _then) = __$SearchPoemCopyWithImpl;
@useResult
$Res call({
 String title
});




}
/// @nodoc
class __$SearchPoemCopyWithImpl<$Res>
    implements _$SearchPoemCopyWith<$Res> {
  __$SearchPoemCopyWithImpl(this._self, this._then);

  final _SearchPoem _self;
  final $Res Function(_SearchPoem) _then;

/// Create a copy of SavedPoemsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? title = null,}) {
  return _then(_SearchPoem(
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _Loading value)?  loading,TResult Function( _Loaded value)?  loaded,TResult Function( _Failure value)?  failure,TResult Function( _Success value)?  success,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Loaded() when loaded != null:
return loaded(_that);case _Failure() when failure != null:
return failure(_that);case _Success() when success != null:
return success(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _Loading value)  loading,required TResult Function( _Loaded value)  loaded,required TResult Function( _Failure value)  failure,required TResult Function( _Success value)  success,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _Loading():
return loading(_that);case _Loaded():
return loaded(_that);case _Failure():
return failure(_that);case _Success():
return success(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _Loading value)?  loading,TResult? Function( _Loaded value)?  loaded,TResult? Function( _Failure value)?  failure,TResult? Function( _Success value)?  success,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Loaded() when loaded != null:
return loaded(_that);case _Failure() when failure != null:
return failure(_that);case _Success() when success != null:
return success(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<PoetryModel> poems)?  loaded,TResult Function( String message)?  failure,TResult Function()?  success,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Loaded() when loaded != null:
return loaded(_that.poems);case _Failure() when failure != null:
return failure(_that.message);case _Success() when success != null:
return success();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<PoetryModel> poems)  loaded,required TResult Function( String message)  failure,required TResult Function()  success,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _Loading():
return loading();case _Loaded():
return loaded(_that.poems);case _Failure():
return failure(_that.message);case _Success():
return success();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<PoetryModel> poems)?  loaded,TResult? Function( String message)?  failure,TResult? Function()?  success,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Loaded() when loaded != null:
return loaded(_that.poems);case _Failure() when failure != null:
return failure(_that.message);case _Success() when success != null:
return success();case _:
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
  const _Loaded( List<PoetryModel> poems): _poems = poems;
  

 final  List<PoetryModel> _poems;
 List<PoetryModel> get poems {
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
 List<PoetryModel> poems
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
as List<PoetryModel>,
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

/// @nodoc


class _Success implements SavedPoemsState {
  const _Success();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Success);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SavedPoemsState.success()';
}


}




// dart format on
