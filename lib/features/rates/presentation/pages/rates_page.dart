import 'package:currency_exchange/features/rates/presentation/views/rates_view.dart';
import 'package:currency_exchange/shared/presentation/widgets/brand_app_bar.dart';
import 'package:currency_exchange/shared/presentation/widgets/settings_button.dart';
import 'package:flutter/material.dart';

class RatesPage extends StatelessWidget {
  const RatesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: BrandAppBar(actions: [SettingsButton()]),
      body: RatesView(),
    );
  }
}
