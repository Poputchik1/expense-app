import 'package:flutter/material.dart';
import 'package:expense_app/screens/expenses.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

var kColorScheme = ColorScheme.fromSeed(
  seedColor: Color.fromARGB(255, 255, 255, 255),
);
var kDarkColorScheme = ColorScheme.fromSeed(
  brightness: Brightness.dark,
  seedColor: Color.fromARGB(255, 5, 99, 125),
);

class _AppState extends State<App> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      darkTheme: ThemeData.dark().copyWith(colorScheme: kDarkColorScheme),

      theme: ThemeData().copyWith(
        colorScheme: kColorScheme,

        appBarTheme: AppBarTheme().copyWith(
          backgroundColor: kColorScheme.inversePrimary,
          foregroundColor: kColorScheme.onPrimaryContainer,
        ),
        cardTheme: CardThemeData().copyWith(
          color: kColorScheme.secondaryContainer,
          margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: kColorScheme.primaryContainer,
            foregroundColor: Colors.black,
          ),
        ),
        textTheme: TextTheme().copyWith(
          titleLarge: TextStyle().copyWith(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
          bodyLarge: TextStyle().copyWith(
            color: Colors.black,
            fontWeight: FontWeight.normal,
          ),
          bodyMedium: TextStyle().copyWith(
            color: Colors.black,
            fontWeight: FontWeight.normal,
          ),
          labelLarge: TextStyle().copyWith(
            color: Colors.black,
            fontWeight: FontWeight.normal,
          ),
        ),
      ),

      themeMode: ThemeMode.system,

      home: Expenses(),
    );
  }
}
