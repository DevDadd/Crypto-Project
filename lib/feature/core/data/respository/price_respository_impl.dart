import 'package:crypto_notification/feature/core/data/datasource/cryptopricews_datasource.dart';
import 'package:crypto_notification/feature/core/domain/crypto_price_entity.dart';
import 'package:crypto_notification/feature/core/domain/resposistory/price_respository.dart';

class PriceRepositoryImpl implements PriceRepository {
  final CryptoPriceWsDataSource cryptoPriceWsDataSource;

  PriceRepositoryImpl({required this.cryptoPriceWsDataSource});

  @override
  Stream<CryptoPriceEntity> subscribe() {
    return cryptoPriceWsDataSource.getCryptoPriceStream();
  }
}
