import 'package:crypto_notification/feature/core/domain/crypto_price_entity.dart';

abstract class CryptoPriceWsDataSource {
  Stream<CryptoPriceEntity> getCryptoPriceStream();
}
