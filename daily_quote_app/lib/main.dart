import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/quote_provider.dart';
import 'providers/theme_provider.dart';
import 'screens/main_screen.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => QuoteProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp(
            title: 'Daily Quote App',
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              useMaterial3: true,
              brightness: Brightness.light,
              scaffoldBackgroundColor: const Color(0xFFF5F5F5),
              colorScheme: ColorScheme.fromSeed(
                seedColor: const Color(0xFF00D2C1),
                brightness: Brightness.light,
                primary: const Color(0xFF00D2C1),
                secondary: const Color(0xFF00D2C1),
              ),
              textTheme: GoogleFonts.interTextTheme().copyWith(
                 headlineSmall: GoogleFonts.playfairDisplay(
                   fontStyle: FontStyle.italic,
                 ),
                 headlineMedium: GoogleFonts.playfairDisplay(
                   fontStyle: FontStyle.italic,
                 ),
              ),
              appBarTheme: AppBarTheme(
                centerTitle: true,
                elevation: 0,
                backgroundColor: const Color(0xFFF5F5F5),
                titleTextStyle: GoogleFonts.inter(
                  color: Colors.black,
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
                iconTheme: const IconThemeData(color: Colors.black),
              ),
            ),
            darkTheme: ThemeData(
              useMaterial3: true,
              brightness: Brightness.dark,
              scaffoldBackgroundColor: const Color(0xFF121212),
              colorScheme: ColorScheme.fromSeed(
                seedColor: const Color(0xFF00D2C1),
                brightness: Brightness.dark,
                primary: const Color(0xFF00D2C1),
                secondary: const Color(0xFF00D2C1),
                surface: const Color(0xFF1E1E1E), 
              ),
               textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme).copyWith(
                 headlineSmall: GoogleFonts.playfairDisplay(
                   fontStyle: FontStyle.italic,
                   color: Colors.white,
                 ),
                  headlineMedium: GoogleFonts.playfairDisplay(
                   fontStyle: FontStyle.italic,
                   color: Colors.white,
                 ),
               ),
               appBarTheme: AppBarTheme(
                centerTitle: true,
                elevation: 0,
                backgroundColor: const Color(0xFF121212),
                titleTextStyle: GoogleFonts.inter(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
                iconTheme: const IconThemeData(color: Colors.white),
              ),
            ),
            themeMode: themeProvider.themeMode,
            home:  MainScreen(),
          );
        },
      ),
    );
  }
}
