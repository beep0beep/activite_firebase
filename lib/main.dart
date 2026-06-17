import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'views/page_accueil.dart';

void main() async {
  // Nécessaire avant tout appel async dans main()
  WidgetsFlutterBinding.ensureInitialized();

  // Initialisation Firebase — doit être fait avant runApp()
  await Firebase.initializeApp();

  runApp(const MonApplication());
}

class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Magazine Infos',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.pink),
        useMaterial3: true,
      ),
      home: PageAccueil(),
    );
  }
}
