import 'package:expense_tracker/widgets/expenses.dart';
import 'package:flutter/material.dart';

var kColorScheme = ColorScheme.fromSeed(
  seedColor: Color.fromARGB(255, 96, 59, 181),
);

// dark mode theme
var kDarkModeColorScheme = ColorScheme.fromSeed(
  brightness: Brightness.dark,
  seedColor: Color.fromARGB(255, 5, 95, 125),
);
void main() {
  runApp(
    MaterialApp(
      darkTheme: ThemeData.dark().copyWith(
        colorScheme: kDarkModeColorScheme,
        appBarTheme: AppBarTheme(
          backgroundColor: kDarkModeColorScheme.outline,
          foregroundColor: kDarkModeColorScheme.onPrimary,
        ),
        cardTheme: CardThemeData().copyWith(
          color: kDarkModeColorScheme.onSecondary,
          margin: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: kDarkModeColorScheme.primaryContainer,
            textStyle: TextStyle(fontWeight: FontWeight(600)),
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            backgroundColor: kDarkModeColorScheme.outline,
            foregroundColor: kDarkModeColorScheme.onError,
            textStyle: TextStyle(fontWeight: FontWeight(600)),
          ),
        ),
        textTheme: TextTheme().copyWith(),
      ),
      theme: ThemeData().copyWith(
        colorScheme: kColorScheme,
        appBarTheme: AppBarTheme(
          backgroundColor: kColorScheme.onPrimaryContainer,
          foregroundColor: kColorScheme.primaryFixedDim,
        ),
        cardTheme: CardThemeData().copyWith(
          color: kColorScheme.secondaryContainer,
          margin: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: kColorScheme.primaryContainer,
            textStyle: TextStyle(fontWeight: FontWeight(600)),
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            backgroundColor: kColorScheme.outline,
            foregroundColor: kColorScheme.onError,
            textStyle: TextStyle(fontWeight: FontWeight(600)),
          ),
        ),
      ),
      themeMode: ThemeMode.system,
      home: Expenses(),
    ),
  );
}
