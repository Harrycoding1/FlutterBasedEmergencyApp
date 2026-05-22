
import 'package:emergency_safety_disaster_management_system/constants/app_routes.dart';
import 'package:emergency_safety_disaster_management_system/firebase/firebase_options.dart';
import 'package:emergency_safety_disaster_management_system/providers/alert_provider.dart';
import 'package:emergency_safety_disaster_management_system/providers/auth_provider.dart';
import 'package:emergency_safety_disaster_management_system/providers/notification_provider.dart';
import 'package:emergency_safety_disaster_management_system/providers/theme_provider.dart';
import 'package:emergency_safety_disaster_management_system/routes/app_router.dart';
import 'package:emergency_safety_disaster_management_system/services/notification_service.dart';
import 'package:emergency_safety_disaster_management_system/themes/app_theme.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {                     
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  final sharedPreferences = await SharedPreferences.getInstance();
  await NotificationService().initialize();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider(sharedPreferences)),
        ChangeNotifierProvider(create: (_) => AuthProvider(sharedPreferences)),
        ChangeNotifierProvider(create: (_) => AlertProvider()),
        ChangeNotifierProvider(create: (_) => NotificationProvider()),
      ],
      child: const EmergencyApp(),
    ),
  );
}

class EmergencyApp extends StatelessWidget {
  const EmergencyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();

    return MaterialApp(
      title: 'Emergency Safety & Disaster Management',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeProvider.isDarkMode ? ThemeMode.dark : ThemeMode.light,
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.splash,
      routes: AppRouter.routes,
    );
  }
}
