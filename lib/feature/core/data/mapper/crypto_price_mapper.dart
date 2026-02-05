import 'package:crypto_notification/feature/core/data/dtos/crypto_price_dto.dart';
import 'package:crypto_notification/feature/core/domain/crypto_price_entity.dart';

extension CryptoPriceMapper on CryptoCode {
  CryptoPriceEntity toEntity() {
    return CryptoPriceEntity(
      symbol: symbol ?? '',
      interval: interval ?? '',
      openTime: openTime != null
          ? DateTime.fromMillisecondsSinceEpoch(openTime!)
          : DateTime.now(),
      closeTime: closeTime != null
          ? DateTime.fromMillisecondsSinceEpoch(closeTime!)
          : DateTime.now(),
      open: open ?? 0.0,
      close: close ?? 0.0,
      high: high ?? 0.0,
      low: low ?? 0.0,
      volume: volume ?? 0.0,
      quoteVolume: quoteVolume ?? 0.0,
      trades: trades ?? 0,
      isClosed: isClosed ?? false,
    );
  }
}
