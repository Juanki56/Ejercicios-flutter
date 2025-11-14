import 'package:flutter/material.dart';
import '../utils/validators.dart';


class PasswordScreen extends StatefulWidget {
const PasswordScreen({super.key});
@override
State<PasswordScreen> createState() => _PasswordScreenState();
}


class _PasswordScreenState extends State<PasswordScreen> {
final _ctrl = TextEditingController();


@override
Widget build(BuildContext context) {
final s = _ctrl.text;
final minLen = Validators.hasMinLength(s);
final upper = Validators.hasUppercase(s);
final lower = Validators.hasLowercase(s);
final digit = Validators.hasDigit(s);
final special = Validators.hasSpecial(s);
final valid = Validators.isValidPassword(s);


return Scaffold(
appBar: AppBar(title: const Text('Validador de Contraseñas')),
body: Padding(
padding: const EdgeInsets.all(16.0),
child: Column(children: [
TextField(controller: _ctrl, onChanged: (_) => setState(() {}), decoration: const InputDecoration(labelText: 'Contraseña'), obscureText: true),
const SizedBox(height: 12),
_row('Mínimo 8 caracteres', minLen),
_row('Al menos una mayúscula', upper),
_row('Al menos una minúscula', lower),
_row('Al menos un número', digit),
_row('Al menos un carácter especial', special),
const SizedBox(height: 12),
Text(valid ? 'Contraseña válida' : 'Contraseña inválida', style: TextStyle(color: valid ? Colors.green : Colors.red))
]),
),
);
}


Widget _row(String text, bool ok) => Row(children: [Icon(ok ? Icons.check_circle : Icons.cancel, color: ok ? Colors.green : Colors.red), const SizedBox(width: 8), Text(text)]);
}