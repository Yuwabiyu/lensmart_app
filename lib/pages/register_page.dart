import 'package:flutter/material.dart';
import '../services/api_service.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  String message = '';

  void handleRegister() async {
    final success = await ApiService.register(
      usernameController.text,
      passwordController.text,
    );

    setState(() {
      message =
          success ? 'Registrasi berhasil, silakan login' : 'Registrasi gagal';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Register')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: usernameController,
              decoration: const InputDecoration(labelText: 'Username'),
            ),
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Password'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: handleRegister,
              child: const Text('Register'),
            ),
            const SizedBox(height: 10),
            Text(
              message,
              style: TextStyle(
                color:
                    message.contains('berhasil') ? Colors.green : Colors.red,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
