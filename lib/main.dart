import 'package:uts/providers/theme_provider.dart';
import 'package:uts/screens/add_edit_note_screen.dart';
import 'package:uts/screens/login_screen.dart';
import 'package:uts/screens/notes_screen.dart';
import 'package:uts/screens/register_screen.dart';
import 'package:uts/screens/settings_screen.dart';
import 'package:uts/screens/splash_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uts/firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ThemeProvider(),
      child: Consumer<ThemeProvider>(
        builder: (context, themeProv, _) {
          return MaterialApp(
            title: 'Catatanku',
            theme: ThemeData.light().copyWith(
              primaryColor: Colors.teal,
              colorScheme: ColorScheme.fromSwatch().copyWith(secondary: Colors.teal),
            ),
            darkTheme: ThemeData.dark().copyWith(
              primaryColor: Colors.teal,
            ),
            themeMode: themeProv.isDark ? ThemeMode.dark : ThemeMode.light,
            routes: {
              '/': (_) => const SplashScreen(),
              '/login': (_) => const LoginScreen(),
              '/register': (_) => const RegisterScreen(),
              '/notes': (_) => const NotesScreen(),
              '/add': (_) => const AddEditNoteScreen(),
              '/settings': (_) => const SettingsScreen(),
            },
            initialRoute: '/',
          );
        },
      ),
    );
  }
}
