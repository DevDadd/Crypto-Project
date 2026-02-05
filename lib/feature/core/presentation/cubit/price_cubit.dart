import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:crypto_notification/feature/core/domain/crypto_price_entity.dart';
import 'package:crypto_notification/feature/core/domain/usecase/subscribe_price_usecase.dart';
import 'package:crypto_notification/feature/core/presentation/cubit/price_state.dart';

class PriceCubit extends Cubit<PriceState> {
  final SubscribePriceUsecase subscribePriceUsecase;
  StreamSubscription<CryptoPriceEntity>? _subscription;

  PriceCubit(this.subscribePriceUsecase) : super(const PriceState());

  void start() {
    _subscription = subscribePriceUsecase.call().listen((price) {
      final updated = Map<String, CryptoPriceEntity>.from(state.prices ?? {});
      updated[price.symbol] = price;
      emit(PriceState(prices: updated));
    });
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
