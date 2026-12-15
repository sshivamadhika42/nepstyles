import 'dart:developer';

import 'package:device_preview/device_preview.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nepstyles/app/providers/multi_bloc_provider.dart';
import 'package:nepstyles/app/routes/app_router.dart';
import 'package:nepstyles/app/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  ErrorWidget.builder = (FlutterErrorDetails details) {
    log('Error in the application (used in main): ${details.exception}');

    return const Directionality(
      textDirection: TextDirection.ltr,
      child: Material(
        child: Center(
          child: Text(
            'Something went wrong.\nPlease try again later.',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  };

  runApp(
    MultipleBlocProviders(
      child: DevicePreview(enabled: false, builder: (context) => const MyApp()),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp.router(
          locale: DevicePreview.locale(context),
          builder: DevicePreview.appBuilder,

          debugShowCheckedModeBanner: false,
          routerConfig: AppRouter.router,
          title: 'NepStyles',
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: ThemeMode.system,
        );
      },
    );
  }
}
