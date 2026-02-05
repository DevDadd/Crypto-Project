import 'package:crypto_notification/feature/core/presentation/cubit/price_cubit.dart';
import 'package:crypto_notification/feature/core/presentation/cubit/price_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PricePage extends StatefulWidget {
  const PricePage({super.key});

  @override
  State<PricePage> createState() => _PricePageState();
}

class _PricePageState extends State<PricePage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<PriceCubit>().start();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PriceCubit, PriceState>(
      buildWhen: (previous, current) => previous.prices != current.prices,
      builder: (context, state) {
        return Scaffold(
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: (state.prices ?? {}).values.map((coin) {
                final isUp = coin.close >= coin.open;
                return Card(
                  child: ListTile(
                    title: Text(
                      coin.symbol,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text("Interval: ${coin.interval}"),
                    trailing: Text(
                      coin.close.toStringAsFixed(4),
                      style: TextStyle(
                        fontSize: 18,
                        color: isUp ? Colors.green : Colors.red,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        );
      },
    );
  }
}
