import 'package:flutter/material.dart';


class ImcScreen extends StatefulWidget {
const ImcScreen({super.key});
@override
State<ImcScreen> createState() => _ImcScreenState();
}


class _ImcScreenState extends State<ImcScreen> {
final _pesoCtrl = TextEditingController();
final _alturaCtrl = TextEditingController();
double? _imc;
String? _categoria;


void _calcular() {
final peso = double.tryParse(_pesoCtrl.text.replaceAll(',', '.'));
final altura = double.tryParse(_alturaCtrl.text.replaceAll(',', '.'));
if (peso == null || altura == null || altura <= 0) return;
final imc = peso / (altura * altura);
String cat;
if (imc < 18.5) cat = 'Bajo peso';
else if (imc < 25) cat = 'Normal';
else if (imc < 30) cat = 'Sobrepeso';
else cat = 'Obesidad';
setState(() {
_imc = double.parse(imc.toStringAsFixed(2));
_categoria = cat;
});
}


@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(title: const Text('Calculadora de IMC')),
body: Padding(
padding: const EdgeInsets.all(16.0),
child: Column(children: [
TextField(controller: _pesoCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Peso (kg)')),
TextField(controller: _alturaCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Altura (m)')),
const SizedBox(height: 12),
ElevatedButton(onPressed: _calcular, child: const Text('Calcular')),
const SizedBox(height: 12),
if (_imc != null)
Card(
child: Padding(
padding: const EdgeInsets.all(12.0),
child: Column(children: [
Text('IMC: $_imc', style: const TextStyle(fontSize: 20)),
Text('Categoría: $_categoria')
]),
),
)
]),
),      
);
}
}