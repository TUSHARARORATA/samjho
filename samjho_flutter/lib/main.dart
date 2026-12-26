// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'client.dart';
import 'screens/home_screen.dart';
import 'screens/student_screen.dart';
import 'screens/teacher_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const SamjhoApp());
}

const brand = Color(0xFF0E7C66);
const lostRed = Color(0xFFE5484D);
const night = Color(0xFF0F1A17);

ThemeData _theme(Brightness b) {
  final scheme = ColorScheme.fromSeed(seedColor: brand, brightness: b);
  final base = ThemeData(colorScheme: scheme, useMaterial3: true);
  return base.copyWith(
    textTheme: GoogleFonts.interTextTheme(base.textTheme),
    inputDecorationTheme: const InputDecorationTheme(
      border: OutlineInputBorder(),
    ),
  );
}

/// Deep links: ?join=CODE (student) and ?teach=CODE (teacher, this browser).
Widget startScreen(Uri uri) {
  final q = uri.queryParameters;
  if (q['teach'] != null) return TeacherScreen(code: q['teach']!);
  if (q['join'] != null) return StudentScreen(code: q['join']!);
  return const HomeScreen();
}

class SamjhoApp extends StatelessWidget {
  const SamjhoApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Samjho: every student, their own language',
    debugShowCheckedModeBanner: false,
    theme: _theme(Brightness.light),
    darkTheme: _theme(Brightness.dark),
    home: startScreen(Uri.base),
  );
}
