import 'package:flutter/material.dart';
import 'package:indatu_rental/l1on/app_localizations.dart';

class LocalizationDemo extends StatelessWidget {
  const LocalizationDemo({super.key});

  @override
  Widget build(BuildContext context) {
    // This is how you access localized strings in your widgets
    final localizations = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(localizations!.greeting),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              localizations.greeting,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {},
              child: Text(localizations.bookNow),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () {},
              child: Text(localizations.login),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () {},
              child: Text(localizations.register),
            ),
            const SizedBox(height: 16),
            Text(
                '${localizations.date}: ${DateTime.now().toString().split(' ')[0]}'),
            const SizedBox(height: 16),
            Text(localizations.changeLanguage),
          ],
        ),
      ),
    );
  }
}
