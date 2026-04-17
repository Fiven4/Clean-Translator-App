import 'package:flutter/material.dart';
import 'core/di/service_locator.dart' as di;
import 'feature/translation/presentation/translation_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: TranslationPage(),
    );
  }
}
