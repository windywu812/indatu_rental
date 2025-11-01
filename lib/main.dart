import 'package:flutter/material.dart';
import 'package:indatu_rental/login/loginpage.dart';
import 'package:indatu_rental/main_page.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:indatu_rental/l1on/app_localizations.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://vozujprcjjzucmwksgki.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InZvenVqcHJjamp6dWNtd2tzZ2tpIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjA5NjU4NTksImV4cCI6MjA3NjU0MTg1OX0.bCNXQfqwcfwzS8LZnvNasaerdz0vHNMRZXjHcfQpMnY',
  );

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isLoggedIn = false;
  Locale _locale = const Locale('id');

  @override
  void initState() {
    super.initState();
    isLoggedIn = Supabase.instance.client.auth.currentSession != null;
  }

  void _onSignedIn() {
    setState(() {
      isLoggedIn = true;
    });
  }

  void _onSignedOut() {
    setState(() {
      isLoggedIn = false;
    });
  }

  void _switchLocale() {
    setState(() {
      _locale = _locale.languageCode == 'id'
          ? const Locale('en')
          : const Locale('id');
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppLocalizations.of(context)?.appTitle ?? 'Indatu Rental',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: _locale,
      home: isLoggedIn
          ? MainPage(
              currentLocale: _locale,
              onLocaleChange: _switchLocale,
              onSignedOut: _onSignedOut,
            )
          : LoginPage(
              onSignedIn: _onSignedIn,
              onSwitchLocale: _switchLocale,
            ),
    );
  }
}
