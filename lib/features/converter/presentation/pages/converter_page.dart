import 'package:currency_exchange/features/converter/presentation/views/converter_view.dart';
import 'package:currency_exchange/shared/presentation/widgets/brand_app_bar.dart';
import 'package:flutter/material.dart';

class ConverterPage extends StatelessWidget {
  const ConverterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(appBar: BrandAppBar(), body: ConverterView());
  }
}
