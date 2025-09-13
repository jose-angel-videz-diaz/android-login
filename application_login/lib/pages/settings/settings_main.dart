import 'package:flutter/material.dart';
import '../auth/change_password.dart';
import 'change_email.dart';
import 'change_theme.dart';
import 'change_language.dart';

class SettingsMainScreen extends StatelessWidget {
  const SettingsMainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Configuración'),
      ),
      body: ListView(
        children: [
          const ListTile(
            title: Text('Cuenta', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
          ListTile(
            leading: const Icon(Icons.email),
            title: const Text('Cambiar Email'),
            subtitle: const Text('Actualiza tu dirección de correo electrónico'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ChangeEmailScreen()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.lock),
            title: const Text('Cambiar Contraseña'),
            subtitle: const Text('Establece una nueva contraseña segura'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ChangePasswordScreen()),
              );
            },
          ),
          const Divider(),
          const ListTile(
            title: Text('Apariencia', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
          ListTile(
            leading: const Icon(Icons.color_lens),
            title: const Text('Tema de la App'),
            subtitle: const Text('Personaliza colores y aspecto'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ChangeThemeScreen()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.language),
            title: const Text('Idioma'),
            subtitle: const Text('Selecciona el idioma de la aplicación'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ChangeLanguageScreen()),
              );
            },
          ),
        ],
      ),
    );
  }
}
