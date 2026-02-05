import 'package:json_annotation/json_annotation.dart';

part 'crypto_price_dto.g.dart';

@JsonSerializable()
class CryptoCode {
  @JsonKey(name: "s")
  String? symbol;

  @JsonKey(name: "i")
  String? interval;

  @JsonKey(name: "t")
  int? openTime;

  @JsonKey(name: "T")
  int? closeTime;

  @JsonKey(name: "o", fromJson: _toDouble)
  double? open;

  @JsonKey(name: "c", fromJson: _toDouble)
  double? close;

  @JsonKey(name: "h", fromJson: _toDouble)
  double? high;

  @JsonKey(name: "l", fromJson: _toDouble)
  double? low;

  @JsonKey(name: "v", fromJson: _toDouble)
  double? volume;

  @JsonKey(name: "q", fromJson: _toDouble)
  double? quoteVolume;

  @JsonKey(name: "n")
  int? trades;

  @JsonKey(name: "x")
  bool? isClosed;

  CryptoCode({
    this.symbol,
    this.interval,
    this.openTime,
    this.closeTime,
    this.open,
    this.close,
    this.high,
    this.low,
    this.volume,
    this.quoteVolume,
    this.trades,
    this.isClosed,
  });

  factory CryptoCode.fromJson(Map<String, dynamic> json) =>
      _$CryptoCodeFromJson(json);

  Map<String, dynamic> toJson() => _$CryptoCodeToJson(this);
}

double? _toDouble(dynamic v) => v == null ? null : double.parse(v.toString());
