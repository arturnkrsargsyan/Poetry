// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reading_settings_performer_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ReadingSettingsPerformerEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ReadingSettingsPerformerEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ReadingSettingsPerformerEvent()';
}


}

/// @nodoc
class $ReadingSettingsPerformerEventCopyWith<$Res>  {
$ReadingSettingsPerformerEventCopyWith(ReadingSettingsPerformerEvent _, $Res Function(ReadingSettingsPerformerEvent) __);
}


/// Adds pattern-matching-related methods to [ReadingSettingsPerformerEvent].
extension ReadingSettingsPerformerEventPatterns on ReadingSettingsPerformerEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _TextScaleChanged value)?  textScaleChanged,TResult Function( _LineSpacingChanged value)?  lineSpacingChanged,TResult Function( _FontChanged value)?  fontChanged,TResult Function( _Reset value)?  reset,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TextScaleChanged() when textScaleChanged != null:
return textScaleChanged(_that);case _LineSpacingChanged() when lineSpacingChanged != null:
return lineSpacingChanged(_that);case _FontChanged() when fontChanged != null:
return fontChanged(_that);case _Reset() when reset != null:
return reset(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _TextScaleChanged value)  textScaleChanged,required TResult Function( _LineSpacingChanged value)  lineSpacingChanged,required TResult Function( _FontChanged value)  fontChanged,required TResult Function( _Reset value)  reset,}){
final _that = this;
switch (_that) {
case _TextScaleChanged():
return textScaleChanged(_that);case _LineSpacingChanged():
return lineSpacingChanged(_that);case _FontChanged():
return fontChanged(_that);case _Reset():
return reset(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _TextScaleChanged value)?  textScaleChanged,TResult? Function( _LineSpacingChanged value)?  lineSpacingChanged,TResult? Function( _FontChanged value)?  fontChanged,TResult? Function( _Reset value)?  reset,}){
final _that = this;
switch (_that) {
case _TextScaleChanged() when textScaleChanged != null:
return textScaleChanged(_that);case _LineSpacingChanged() when lineSpacingChanged != null:
return lineSpacingChanged(_that);case _FontChanged() when fontChanged != null:
return fontChanged(_that);case _Reset() when reset != null:
return reset(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( double textScale)?  textScaleChanged,TResult Function( LineSpacing lineSpacing)?  lineSpacingChanged,TResult Function( PoemFont font)?  fontChanged,TResult Function()?  reset,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TextScaleChanged() when textScaleChanged != null:
return textScaleChanged(_that.textScale);case _LineSpacingChanged() when lineSpacingChanged != null:
return lineSpacingChanged(_that.lineSpacing);case _FontChanged() when fontChanged != null:
return fontChanged(_that.font);case _Reset() when reset != null:
return reset();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( double textScale)  textScaleChanged,required TResult Function( LineSpacing lineSpacing)  lineSpacingChanged,required TResult Function( PoemFont font)  fontChanged,required TResult Function()  reset,}) {final _that = this;
switch (_that) {
case _TextScaleChanged():
return textScaleChanged(_that.textScale);case _LineSpacingChanged():
return lineSpacingChanged(_that.lineSpacing);case _FontChanged():
return fontChanged(_that.font);case _Reset():
return reset();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( double textScale)?  textScaleChanged,TResult? Function( LineSpacing lineSpacing)?  lineSpacingChanged,TResult? Function( PoemFont font)?  fontChanged,TResult? Function()?  reset,}) {final _that = this;
switch (_that) {
case _TextScaleChanged() when textScaleChanged != null:
return textScaleChanged(_that.textScale);case _LineSpacingChanged() when lineSpacingChanged != null:
return lineSpacingChanged(_that.lineSpacing);case _FontChanged() when fontChanged != null:
return fontChanged(_that.font);case _Reset() when reset != null:
return reset();case _:
  return null;

}
}

}

/// @nodoc


class _TextScaleChanged implements ReadingSettingsPerformerEvent {
  const _TextScaleChanged(this.textScale);
  

 final  double textScale;

/// Create a copy of ReadingSettingsPerformerEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TextScaleChangedCopyWith<_TextScaleChanged> get copyWith => __$TextScaleChangedCopyWithImpl<_TextScaleChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TextScaleChanged&&(identical(other.textScale, textScale) || other.textScale == textScale));
}


@override
int get hashCode {
    return Object.hash(runtimeType,textScale);
}

@override
String toString() {
    return 'ReadingSettingsPerformerEvent.textScaleChanged(textScale: $textScale)';
}


}

/// @nodoc
abstract mixin class _$TextScaleChangedCopyWith<$Res> implements $ReadingSettingsPerformerEventCopyWith<$Res> {
  factory _$TextScaleChangedCopyWith(_TextScaleChanged value, $Res Function(_TextScaleChanged) _then) = __$TextScaleChangedCopyWithImpl;
@useResult
$Res call({
 double textScale
});




}
/// @nodoc
class __$TextScaleChangedCopyWithImpl<$Res>
    implements _$TextScaleChangedCopyWith<$Res> {
  __$TextScaleChangedCopyWithImpl(this._self, this._then);

  final _TextScaleChanged _self;
  final $Res Function(_TextScaleChanged) _then;

/// Create a copy of ReadingSettingsPerformerEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? textScale = null,}) {
  return _then(_TextScaleChanged(
null == textScale ? _self.textScale : textScale // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc


class _LineSpacingChanged implements ReadingSettingsPerformerEvent {
  const _LineSpacingChanged(this.lineSpacing);
  

 final  LineSpacing lineSpacing;

/// Create a copy of ReadingSettingsPerformerEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LineSpacingChangedCopyWith<_LineSpacingChanged> get copyWith => __$LineSpacingChangedCopyWithImpl<_LineSpacingChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LineSpacingChanged&&(identical(other.lineSpacing, lineSpacing) || other.lineSpacing == lineSpacing));
}


@override
int get hashCode {
    return Object.hash(runtimeType,lineSpacing);
}

@override
String toString() {
    return 'ReadingSettingsPerformerEvent.lineSpacingChanged(lineSpacing: $lineSpacing)';
}


}

/// @nodoc
abstract mixin class _$LineSpacingChangedCopyWith<$Res> implements $ReadingSettingsPerformerEventCopyWith<$Res> {
  factory _$LineSpacingChangedCopyWith(_LineSpacingChanged value, $Res Function(_LineSpacingChanged) _then) = __$LineSpacingChangedCopyWithImpl;
@useResult
$Res call({
 LineSpacing lineSpacing
});




}
/// @nodoc
class __$LineSpacingChangedCopyWithImpl<$Res>
    implements _$LineSpacingChangedCopyWith<$Res> {
  __$LineSpacingChangedCopyWithImpl(this._self, this._then);

  final _LineSpacingChanged _self;
  final $Res Function(_LineSpacingChanged) _then;

/// Create a copy of ReadingSettingsPerformerEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? lineSpacing = null,}) {
  return _then(_LineSpacingChanged(
null == lineSpacing ? _self.lineSpacing : lineSpacing // ignore: cast_nullable_to_non_nullable
as LineSpacing,
  ));
}


}

/// @nodoc


class _FontChanged implements ReadingSettingsPerformerEvent {
  const _FontChanged(this.font);
  

 final  PoemFont font;

/// Create a copy of ReadingSettingsPerformerEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FontChangedCopyWith<_FontChanged> get copyWith => __$FontChangedCopyWithImpl<_FontChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FontChanged&&(identical(other.font, font) || other.font == font));
}


@override
int get hashCode {
    return Object.hash(runtimeType,font);
}

@override
String toString() {
    return 'ReadingSettingsPerformerEvent.fontChanged(font: $font)';
}


}

/// @nodoc
abstract mixin class _$FontChangedCopyWith<$Res> implements $ReadingSettingsPerformerEventCopyWith<$Res> {
  factory _$FontChangedCopyWith(_FontChanged value, $Res Function(_FontChanged) _then) = __$FontChangedCopyWithImpl;
@useResult
$Res call({
 PoemFont font
});




}
/// @nodoc
class __$FontChangedCopyWithImpl<$Res>
    implements _$FontChangedCopyWith<$Res> {
  __$FontChangedCopyWithImpl(this._self, this._then);

  final _FontChanged _self;
  final $Res Function(_FontChanged) _then;

/// Create a copy of ReadingSettingsPerformerEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? font = null,}) {
  return _then(_FontChanged(
null == font ? _self.font : font // ignore: cast_nullable_to_non_nullable
as PoemFont,
  ));
}


}

/// @nodoc


class _Reset implements ReadingSettingsPerformerEvent {
  const _Reset();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Reset);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ReadingSettingsPerformerEvent.reset()';
}


}




/// @nodoc
mixin _$ReadingSettingsPerformerState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ReadingSettingsPerformerState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ReadingSettingsPerformerState()';
}


}

/// @nodoc
class $ReadingSettingsPerformerStateCopyWith<$Res>  {
$ReadingSettingsPerformerStateCopyWith(ReadingSettingsPerformerState _, $Res Function(ReadingSettingsPerformerState) __);
}


/// Adds pattern-matching-related methods to [ReadingSettingsPerformerState].
extension ReadingSettingsPerformerStatePatterns on ReadingSettingsPerformerState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _InProgress value)?  inProgress,TResult Function( _Success value)?  success,TResult Function( _Failure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _InProgress() when inProgress != null:
return inProgress(_that);case _Success() when success != null:
return success(_that);case _Failure() when failure != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _InProgress value)  inProgress,required TResult Function( _Success value)  success,required TResult Function( _Failure value)  failure,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _InProgress():
return inProgress(_that);case _Success():
return success(_that);case _Failure():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _InProgress value)?  inProgress,TResult? Function( _Success value)?  success,TResult? Function( _Failure value)?  failure,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _InProgress() when inProgress != null:
return inProgress(_that);case _Success() when success != null:
return success(_that);case _Failure() when failure != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  inProgress,TResult Function()?  success,TResult Function( String message)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _InProgress() when inProgress != null:
return inProgress();case _Success() when success != null:
return success();case _Failure() when failure != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  inProgress,required TResult Function()  success,required TResult Function( String message)  failure,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _InProgress():
return inProgress();case _Success():
return success();case _Failure():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  inProgress,TResult? Function()?  success,TResult? Function( String message)?  failure,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _InProgress() when inProgress != null:
return inProgress();case _Success() when success != null:
return success();case _Failure() when failure != null:
return failure(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements ReadingSettingsPerformerState {
  const _Initial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ReadingSettingsPerformerState.initial()';
}


}




/// @nodoc


class _InProgress implements ReadingSettingsPerformerState {
  const _InProgress();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InProgress);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ReadingSettingsPerformerState.inProgress()';
}


}




/// @nodoc


class _Success implements ReadingSettingsPerformerState {
  const _Success();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Success);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ReadingSettingsPerformerState.success()';
}


}




/// @nodoc


class _Failure implements ReadingSettingsPerformerState {
  const _Failure(this.message);
  

 final  String message;

/// Create a copy of ReadingSettingsPerformerState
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
    return 'ReadingSettingsPerformerState.failure(message: $message)';
}


}

/// @nodoc
abstract mixin class _$FailureCopyWith<$Res> implements $ReadingSettingsPerformerStateCopyWith<$Res> {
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

/// Create a copy of ReadingSettingsPerformerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Failure(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
