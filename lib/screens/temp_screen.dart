import 'package:flutter/material.dart';
import '../utils/temp_converter.dart';

class TempScreen extends StatefulWidget {
  const TempScreen({super.key});
  
  @override
  State<TempScreen> createState() => _TempScreenState();
}

class _TempScreenState extends State<TempScreen> {
  final _ctrl = TextEditingController();
  TempUnit _from = TempUnit.celsius;
  TempUnit _to = TempUnit.fahrenheit;
  double? _result;

  void _convert() {
    final v = double.tryParse(_ctrl.text.replaceAll(',', '.'));
    if (v == null) return;
    final r = TempConverter.convert(v, _from, _to);
    setState(() {
      _result = r;
    });
  }

  String _label(TempUnit u) {
    switch (u) {
      case TempUnit.celsius:
        return 'Celsius';
      case TempUnit.fahrenheit:
        return 'Fahrenheit';
      case TempUnit.kelvin:
        return 'Kelvin';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Conversor de temperatura')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _ctrl,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(labelText: 'Valor'),
              onSubmitted: (_) => _convert(),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: DropdownButton<TempUnit>(
                    value: _from,
                    isExpanded: true,
                    onChanged: (v) {
                      if (v == null) return;
                      setState(() => _from = v);
                    },
                    items: TempUnit.values
                        .map((e) => DropdownMenuItem(value: e, child: Text(_label(e))))
                        .toList(),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DropdownButton<TempUnit>(
                    value: _to,
                    isExpanded: true,
                    onChanged: (v) {
                      if (v == null) return;
                      setState(() => _to = v);
                    },
                    items: TempUnit.values
                        .map((e) => DropdownMenuItem(value: e, child: Text(_label(e))))
                        .toList(),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ElevatedButton(onPressed: _convert, child: const Text('Convertir')),
            const SizedBox(height: 20),
            if (_result != null)
              Text(
                'Resultado: ${_result!.toStringAsFixed(2)} ${_label(_to)}',
                style: const TextStyle(fontSize: 18),
              ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }
}