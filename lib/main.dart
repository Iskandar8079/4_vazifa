import 'package:di_lesson/core/app/di/injection_container.dart';
import 'package:di_lesson/features/random_fox/presentation/provider/fox_provider.dart';
import 'package:di_lesson/features/random_fox/presentation/screens/random_fox_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initDI();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => locator<FoxProvider>(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: RandomFoxScreen(),
      ),
    );
  }
}
