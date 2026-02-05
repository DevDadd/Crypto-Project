// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'price_state.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$PriceStateCWProxy {
  PriceState prices(Map<String, CryptoPriceEntity>? prices);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `PriceState(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PriceState(...).copyWith(id: 12, name: "My name")
  /// ```
  PriceState call({Map<String, CryptoPriceEntity>? prices});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfPriceState.copyWith(...)` or call `instanceOfPriceState.copyWith.fieldName(value)` for a single field.
class _$PriceStateCWProxyImpl implements _$PriceStateCWProxy {
  const _$PriceStateCWProxyImpl(this._value);

  final PriceState _value;

  @override
  PriceState prices(Map<String, CryptoPriceEntity>? prices) =>
      call(prices: prices);

  @override
  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `PriceState(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// PriceState(...).copyWith(id: 12, name: "My name")
  /// ```
  PriceState call({Object? prices = const $CopyWithPlaceholder()}) {
    return PriceState(
      prices: prices == const $CopyWithPlaceholder()
          ? _value.prices
          // ignore: cast_nullable_to_non_nullable
          : prices as Map<String, CryptoPriceEntity>?,
    );
  }
}

extension $PriceStateCopyWith on PriceState {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfPriceState.copyWith(...)` or `instanceOfPriceState.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$PriceStateCWProxy get copyWith => _$PriceStateCWProxyImpl(this);
}
