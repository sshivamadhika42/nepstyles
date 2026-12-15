import 'package:flutter/widgets.dart';

class CustomChartGatewayWidget extends StatelessWidget {
  final bool isChartGenerated;
  final Widget generatedChild;
  final Widget notGeneratedChild;

  const CustomChartGatewayWidget({
    super.key,
    required this.isChartGenerated,
    required this.generatedChild,
    required this.notGeneratedChild,
  });

  @override
  Widget build(BuildContext context) {
    return isChartGenerated ? generatedChild : notGeneratedChild;
  }
}
