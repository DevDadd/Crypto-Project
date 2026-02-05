import 'package:crypto_notification/feature/core/data/respository/price_respository_impl.dart';
import 'package:crypto_notification/feature/core/data/respository/cryptopricews_impl.dart';
import 'package:crypto_notification/feature/core/domain/usecase/subscribe_price_usecase.dart';
import 'package:crypto_notification/feature/core/presentation/cubit/price_cubit.dart';
import 'package:crypto_notification/feature/core/presentation/pages/price_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final dataSource = CryptoPriceWsImpl();
        final repository = PriceRepositoryImpl(
          cryptoPriceWsDataSource: dataSource,
        );
        final usecase = SubscribePriceUsecase(priceRepository: repository);
        return PriceCubit(usecase);
      },
      child: MaterialApp(home: PricePage(), debugShowCheckedModeBanner: false),
    );
  }
}
