import 'package:flutter/material.dart';

class ChangeThemeScreen extends StatefulWidget {
  const ChangeThemeScreen({super.key});

  @override
  State<ChangeThemeScreen> createState() => _ChangeThemeScreenState();
}

class _ChangeThemeScreenState extends State<ChangeThemeScreen> {
  bool _isDarkTheme = false;

  void _toggleTheme(bool value) {
    setState(() {
      _isDarkTheme = value;
      // TODO: Implement theme change logic globally
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_isDarkTheme ? 'Tema oscuro activado' : 'Tema claro activado'),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tema de la App'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: ListTile(
          title: const Text('Tema oscuro'),
          trailing: Switch(
            value: _isDarkTheme,
            onChanged: _toggleTheme,
          ),
        ),
      ),
    );
  }
}
