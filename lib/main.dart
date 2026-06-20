import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:pendo_sdk/pendo_sdk.dart';
import 'screens/login_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await PendoSDK.setup('7a9b59e8-313c-4711-beaf-f2b75cfac69d');
  runApp(
    PendoActionListener(
      child: const BuyopsyApp(),
    ),
  );
}

class BuyopsyApp extends StatelessWidget {
  const BuyopsyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Buyopsy',
      theme: ThemeData(
        colorSchemeSeed: Colors.teal,
        useMaterial3: true,
      ),
      navigatorObservers: [PendoNavigationObserver()],
      home: const LoginScreen(),
    );
  }
}
