// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'crypto_price_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CryptoCode _$CryptoCodeFromJson(Map<String, dynamic> json) => CryptoCode(
  symbol: json['s'] as String?,
  interval: json['i'] as String?,
  openTime: (json['t'] as num?)?.toInt(),
  closeTime: (json['T'] as num?)?.toInt(),
  open: _toDouble(json['o']),
  close: _toDouble(json['c']),
  high: _toDouble(json['h']),
  low: _toDouble(json['l']),
  volume: _toDouble(json['v']),
  quoteVolume: _toDouble(json['q']),
  trades: (json['n'] as num?)?.toInt(),
  isClosed: json['x'] as bool?,
);

Map<String, dynamic> _$CryptoCodeToJson(CryptoCode instance) =>
    <String, dynamic>{
      's': instance.symbol,
      'i': instance.interval,
      't': instance.openTime,
      'T': instance.closeTime,
      'o': instance.open,
      'c': instance.close,
      'h': instance.high,
      'l': instance.low,
      'v': instance.volume,
      'q': instance.quoteVolume,
      'n': instance.trades,
      'x': instance.isClosed,
    };
