import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';

class SplashScreen extends StatelessWidget {
  final VoidCallback onEnter;
  const SplashScreen({super.key, required this.onEnter});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.menu_book_rounded, size: 96, color: Colors.teal),
              const SizedBox(height: 24),
              Text(l10n.bookCatalog, style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold, color: Colors.teal)),
              const SizedBox(height: 16),
              const Card(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  child: Column(
                    children: [
                      Text('Virgi Al Farizky Saputra', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      SizedBox(height: 4),
                      Text('NIM: 20240801063 (NIM Ganjil)', style: TextStyle(fontSize: 15)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),
              FilledButton.icon(onPressed: onEnter, icon: const Icon(Icons.arrow_forward), label: Text(l10n.enterApp)),
            ],
          ),
        ),
      ),
    );
  }
}
