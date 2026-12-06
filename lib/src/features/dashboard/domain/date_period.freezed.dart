// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'date_period.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DatePeriod {

 int get year;
/// Create a copy of DatePeriod
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DatePeriodCopyWith<DatePeriod> get copyWith => _$DatePeriodCopyWithImpl<DatePeriod>(this as DatePeriod, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DatePeriod;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DatePeriod&&(identical(other.year, _this.year) || other.year == _this.year));
}


@override
int get hashCode {
  final _this = this as DatePeriod;
  return Object.hash(runtimeType,_this.year);
}

@override
String toString() {
  final _this = this as DatePeriod;
  return 'DatePeriod(year: ${_this.year})';
}


}

/// @nodoc
abstract mixin class $DatePeriodCopyWith<$Res>  {
  factory $DatePeriodCopyWith(DatePeriod value, $Res Function(DatePeriod) _then) = _$DatePeriodCopyWithImpl;
@useResult
$Res call({
 int year
});




}
/// @nodoc
class _$DatePeriodCopyWithImpl<$Res>
    implements $DatePeriodCopyWith<$Res> {
  _$DatePeriodCopyWithImpl(this._self, this._then);

  final DatePeriod _self;
  final $Res Function(DatePeriod) _then;

/// Create a copy of DatePeriod
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? year = null,}) {
  return _then(_self.copyWith(
year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [DatePeriod].
extension DatePeriodPatterns on DatePeriod {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Month value)?  month,TResult Function( _Year value)?  year,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Month() when month != null:
return month(_that);case _Year() when year != null:
return year(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Month value)  month,required TResult Function( _Year value)  year,}){
final _that = this;
switch (_that) {
case _Month():
return month(_that);case _Year():
return year(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Month value)?  month,TResult? Function( _Year value)?  year,}){
final _that = this;
switch (_that) {
case _Month() when month != null:
return month(_that);case _Year() when year != null:
return year(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int year,  int month)?  month,TResult Function( int year)?  year,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Month() when month != null:
return month(_that.year,_that.month);case _Year() when year != null:
return year(_that.year);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int year,  int month)  month,required TResult Function( int year)  year,}) {final _that = this;
switch (_that) {
case _Month():
return month(_that.year,_that.month);case _Year():
return year(_that.year);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int year,  int month)?  month,TResult? Function( int year)?  year,}) {final _that = this;
switch (_that) {
case _Month() when month != null:
return month(_that.year,_that.month);case _Year() when year != null:
return year(_that.year);case _:
  return null;

}
}

}

/// @nodoc


class _Month extends DatePeriod {
  const _Month(this.year, this.month): super._();
  

@override final  int year;
 final  int month;

/// Create a copy of DatePeriod
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MonthCopyWith<_Month> get copyWith => __$MonthCopyWithImpl<_Month>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Month&&(identical(other.year, year) || other.year == year)&&(identical(other.month, month) || other.month == month));
}


@override
int get hashCode {
    return Object.hash(runtimeType,year,month);
}

@override
String toString() {
    return 'DatePeriod.month(year: $year, month: $month)';
}


}

/// @nodoc
abstract mixin class _$MonthCopyWith<$Res> implements $DatePeriodCopyWith<$Res> {
  factory _$MonthCopyWith(_Month value, $Res Function(_Month) _then) = __$MonthCopyWithImpl;
@override @useResult
$Res call({
 int year, int month
});




}
/// @nodoc
class __$MonthCopyWithImpl<$Res>
    implements _$MonthCopyWith<$Res> {
  __$MonthCopyWithImpl(this._self, this._then);

  final _Month _self;
  final $Res Function(_Month) _then;

/// Create a copy of DatePeriod
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? year = null,Object? month = null,}) {
  return _then(_Month(
null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,null == month ? _self.month : month // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _Year extends DatePeriod {
  const _Year(this.year): super._();
  

@override final  int year;

/// Create a copy of DatePeriod
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$YearCopyWith<_Year> get copyWith => __$YearCopyWithImpl<_Year>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Year&&(identical(other.year, year) || other.year == year));
}


@override
int get hashCode {
    return Object.hash(runtimeType,year);
}

@override
String toString() {
    return 'DatePeriod.year(year: $year)';
}


}

/// @nodoc
abstract mixin class _$YearCopyWith<$Res> implements $DatePeriodCopyWith<$Res> {
  factory _$YearCopyWith(_Year value, $Res Function(_Year) _then) = __$YearCopyWithImpl;
@override @useResult
$Res call({
 int year
});




}
/// @nodoc
class __$YearCopyWithImpl<$Res>
    implements _$YearCopyWith<$Res> {
  __$YearCopyWithImpl(this._self, this._then);

  final _Year _self;
  final $Res Function(_Year) _then;

/// Create a copy of DatePeriod
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? year = null,}) {
  return _then(_Year(
null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
