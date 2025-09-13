import 'package:flutter/material.dart';

class ChangeLanguageScreen extends StatefulWidget {
  const ChangeLanguageScreen({super.key});

  @override
  State<ChangeLanguageScreen> createState() => _ChangeLanguageScreenState();
}

class _ChangeLanguageScreenState extends State<ChangeLanguageScreen> {
  String _selectedLanguage = 'es';

  void _changeLanguage(String? value) {
    if (value != null) {
      setState(() {
        _selectedLanguage = value;
        // TODO: Implement language change logic globally
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Idioma cambiado a ${_selectedLanguage == 'es' ? 'Español' : 'Inglés'}')),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Idioma'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            RadioListTile<String>(
              title: const Text('Español'),
              value: 'es',
              groupValue: _selectedLanguage,
              onChanged: _changeLanguage,
            ),
            RadioListTile<String>(
              title: const Text('Inglés'),
              value: 'en',
              groupValue: _selectedLanguage,
              onChanged: _changeLanguage,
            ),
          ],
        ),
      ),
    );
  }
}
