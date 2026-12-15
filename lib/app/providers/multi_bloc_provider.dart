

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class MultipleBlocProviders extends StatelessWidget {
  const MultipleBlocProviders({super.key, required this._child});
  final Widget _child;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // BlocProvider<SignupCubit>(
        //   create: (context) => SignupCubit(SignupService()),
        // ),

        // BlocProvider<LoginCubit>(
        //   create: (context) => LoginCubit(LoginService()),
        // ),

        // BlocProvider<SocialLoginCubit>(
        //   create: (context) => SocialLoginCubit(SocialLoginService()),
        // ),

        // BlocProvider<LogoutCubit>(
        //   create: (context) => LogoutCubit(LogoutService()),
        // ),

      ],
      child: _child,
    );
  }
}
