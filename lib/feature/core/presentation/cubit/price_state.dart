import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:crypto_notification/feature/core/domain/crypto_price_entity.dart';
import 'package:equatable/equatable.dart';

part 'price_state.g.dart';

@CopyWith()
class PriceState extends Equatable {
  final Map<String, CryptoPriceEntity>? prices;
  const PriceState({this.prices});

  @override
  List<Object?> get props => [prices];
}
