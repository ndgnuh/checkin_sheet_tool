import 'package:flutter/material.dart';

import 'homepage.dart' show AttendantList;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return MaterialApp(
      title: 'Flutter Demo',
      home: const AttendantList(),
      theme: ThemeData(
        snackBarTheme: theme.snackBarTheme.copyWith(
          showCloseIcon: true,
          contentTextStyle: TextStyle(
            fontFamily: theme.textTheme.bodyLarge?.fontFamily,
            fontFamilyFallback: theme.textTheme.bodyLarge?.fontFamilyFallback,
            fontSize: 30,
            color: Colors.black87,
          ),
        ),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.dark,
          dynamicSchemeVariant: DynamicSchemeVariant.content,
        ),
      ),
    );
  }
}
