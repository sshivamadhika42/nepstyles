import 'package:material_ui/material_ui.dart';

class CustomPaidFeatureGatewayWidget extends StatelessWidget {
  final bool isPaid;
  final Widget paidChild;
  final Widget unpaidChild;

  const CustomPaidFeatureGatewayWidget({
    super.key,
    required this.isPaid,
    required this.paidChild,
    required this.unpaidChild,
  });

  @override
  Widget build(BuildContext context) {
    return isPaid ? paidChild : unpaidChild;
  }
}
