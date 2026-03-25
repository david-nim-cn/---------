import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prospect_app/core/config/app_config.dart';
import 'package:prospect_app/presentation/routes/app_router.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    const ProviderScope(
      child: ProspectApp(),
    ),
  );
}

/// 勘察云应用主入口
class ProspectApp extends ConsumerWidget {
  const ProspectApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: AppConfig.appName,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1890FF),
          brightness: Brightness.light,
        ),
        fontFamily: 'PingFang SC',
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1890FF),
          brightness: Brightness.dark,
        ),
        fontFamily: 'PingFang SC',
      ),
      themeMode: ThemeMode.light,
      routerConfig: router,
    );
  }
}
