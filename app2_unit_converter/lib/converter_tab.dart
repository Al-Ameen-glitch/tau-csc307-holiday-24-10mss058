import 'package:flutter/material.dart';

class ConverterTab extends StatefulWidget {
  const ConverterTab({super.key});

  @override
  State<ConverterTab> createState() => _ConverterTabState();
}

class _ConverterTabState extends State<ConverterTab> {
  final formKey = GlobalKey<FormState>();
  final input = TextEditingController();
  String type = 'Celsius to Fahrenheit';
  String result = '';

  final Map<String, double Function(double)> conversions = {
    'Celsius to Fahrenheit': (v) => v * 9 / 5 + 32,
    'Fahrenheit to Celsius': (v) => (v - 32) * 5 / 9,
    'Metres to Feet': (v) => v * 3.28084,
    'Feet to Metres': (v) => v / 3.28084,
    'Metres to Centimetres': (v) => v * 100,
    'Centimetres to Metres': (v) => v / 100,
    'Kilograms to Pounds': (v) => v * 2.20462,
    'Pounds to Kilograms': (v) => v / 2.20462,
  };

  void convert() {
    if (!formKey.currentState!.validate()) {
      setState(() => result = '');
      return;
    }
    final value = double.parse(input.text);
    setState(() {
      result = conversions[type]!(value).toStringAsFixed(2);
    });
  }

  String? checkInput(String? text) {
    final value = double.tryParse(text ?? '');
    if (value == null) return 'Enter a valid number';
    final isTemperature = type.contains('Celsius');
    if (!isTemperature && value < 0) return 'Value cannot be negative';
    return null;
  }

  @override
  void dispose() {
    input.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Form(
        key: formKey,
        child: Column(
          children: [
            DropdownButton<String>(
              value: type,
              isExpanded: true,
              items: conversions.keys
                  .map((k) => DropdownMenuItem(value: k, child: Text(k)))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  type = value!;
                  result = '';
                });
              },
            ),
            TextFormField(
              controller: input,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Value'),
              validator: checkInput,
            ),
            const SizedBox(height: 16),
            ElevatedButton(onPressed: convert, child: const Text('Convert')),
            const SizedBox(height: 16),
            Text('Result: $result', style: const TextStyle(fontSize: 22)),
          ],
        ),
      ),
    );
  }
}
