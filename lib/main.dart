import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reva_cricket/providers/cricket_provider.dart';
import 'package:reva_cricket/screens/splash_screen.dart';
import 'package:reva_cricket/utils/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const RevaCricketApp());
}

class RevaCricketApp extends StatelessWidget {
  const RevaCricketApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CricketProvider()),
      ],
      child: MaterialApp(
        title: 'Reva Cricket',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const SplashScreen(),
      ),
    );
  }
} 