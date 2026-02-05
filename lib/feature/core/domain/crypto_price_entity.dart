class CryptoPriceEntity {
  final String symbol;
  final String interval;
  final DateTime openTime;
  final DateTime closeTime;
  final double open;
  final double close;
  final double high;
  final double low;
  final double volume;
  final double quoteVolume;
  final int trades;
  final bool isClosed;

  const CryptoPriceEntity({
    required this.symbol,
    required this.interval,
    required this.openTime,
    required this.closeTime,
    required this.open,
    required this.close,
    required this.high,
    required this.low,
    required this.volume,
    required this.quoteVolume,
    required this.trades,
    required this.isClosed,
  });
}
