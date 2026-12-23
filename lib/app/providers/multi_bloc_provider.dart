import 'package:material_ui/material_ui.dart';

class MultipleBlocProviders extends StatelessWidget {
  const MultipleBlocProviders({super.key, required this._child});
  final Widget _child;

  @override
  Widget build(BuildContext context) {
    return _child;
    // return MultiBlocProvider(providers: [], child: _child);
  }
}
