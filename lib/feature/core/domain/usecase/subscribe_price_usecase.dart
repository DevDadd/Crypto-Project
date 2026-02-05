import 'package:crypto_notification/feature/core/domain/crypto_price_entity.dart';
import 'package:crypto_notification/feature/core/domain/resposistory/price_respository.dart';

class SubscribePriceUsecase {
  final PriceRepository priceRepository;

  SubscribePriceUsecase({required this.priceRepository});

  Stream<CryptoPriceEntity> call() {
    return priceRepository.subscribe();
  }
}
