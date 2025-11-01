import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../widgets/custom_text_field.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();

  void _register() {
    final name = nameController.text.trim();
    final email = emailController.text.trim();
    final phone = phoneController.text.trim();
    final password = passwordController.text.trim();

    final emailRegex = RegExp(r'^[\w\.\-]+@unah\.hn$');
    final passwordRegex = RegExp(r'^(?=.*[!@#\$%^&*(),.?":{}|<>]).{6,}$-_');

    if (name.isEmpty || email.isEmpty || phone.isEmpty || password.isEmpty) {
      _showSnack('Todos los campos son obligatorios');
    } else if (!emailRegex.hasMatch(email)) {
      _showSnack('El correo debe ser institucional (@unah.hn)');
    } else if (!passwordRegex.hasMatch(password)) {
      _showSnack(
          'La contraseña debe tener al menos 6 caracteres y un caracter especial');
    } else {
      _showSnack('Registro exitoso');
      context.go('/login');
    }
  }

  void _showSnack(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registro', style: TextStyle(
        color: Colors.black,
        fontStyle: FontStyle.normal,

        )),),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            CustomTextField(label: 'Nombre', controller: nameController),
            const SizedBox(height: 10),
            CustomTextField(
                label: 'Correo', controller: emailController, keyboardType: TextInputType.emailAddress),
            const SizedBox(height: 10),
            CustomTextField(
                label: 'Teléfono',
                controller: phoneController,
                keyboardType: TextInputType.phone),
            const SizedBox(height: 10),
            CustomTextField(
                label: 'Contraseña',
                controller: passwordController,
                isPassword: true),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _register,
              child: const Text('Registrar'),
            ),
            TextButton(
              onPressed: () => context.go('/login'),
              child: const Text('¿Ya tienes cuenta? Inicia sesión'),
            )
          ],
        ),
      ),
    );
  }
}
