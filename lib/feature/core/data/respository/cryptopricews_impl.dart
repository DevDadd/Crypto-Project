import 'dart:convert';

import 'package:crypto_notification/feature/core/data/datasource/cryptopricews_datasource.dart';
import 'package:crypto_notification/feature/core/data/dtos/crypto_price_dto.dart';
import 'package:crypto_notification/feature/core/data/mapper/crypto_price_mapper.dart';
import 'package:crypto_notification/feature/core/domain/crypto_price_entity.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

class CryptoPriceWsImpl implements CryptoPriceWsDataSource {
  @override
  Stream<CryptoPriceEntity> getCryptoPriceStream() {
    final uri = Uri.parse(
      "wss://stream.binance.com:9443/stream"
      "?streams=btcusdt@kline_1s/ethusdt@kline_1s/bnbusdt@kline_1s",
    );
    final channel = WebSocketChannel.connect(uri);
    return channel.stream.map((event) {
      final raw = jsonDecode(event) as Map<String, dynamic>;
      final dto = CryptoCode.fromJson(raw['data']['k']);
      return dto.toEntity();
    });
  }
}
