import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';

import 'firebase_options.dart';

import 'presentation/providers/favorite_provider.dart';
import 'presentation/providers/profile_provider.dart';
import 'presentation/providers/auth_provider.dart';

import 'presentation/screens/auth/auth_gate.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options:
        DefaultFirebaseOptions
            .currentPlatform,
  );

  await Hive.initFlutter();

  await Hive.openBox(
    'favorites',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create:
              (_) =>
                  FavoriteProvider(),
        ),

        ChangeNotifierProvider(
          create:
              (_) =>
                  ProfileProvider()
                    ..loadProfile(),
        ),

        ChangeNotifierProvider(
          create:
              (_) => AuthProvider(),
        ),
      ],

      child: MaterialApp(
        debugShowCheckedModeBanner:
            false,

        theme: ThemeData.dark(),

        home: const AuthGate(),
      ),
    );
  }
}