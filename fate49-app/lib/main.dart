import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/language_selection.dart';
import 'services/api_service.dart';

void main() {
  runApp(const Fate49App());
}

class Fate49App extends StatelessWidget {
  const Fate49App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ApiService()),
      ],
      child: MaterialApp(
        title: 'FATE49 AI',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          useMaterial3: true,
        ),
        home: const LanguageSelectionScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
