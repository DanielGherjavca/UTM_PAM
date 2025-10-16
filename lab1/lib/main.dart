import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Temperature Converter',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const TemperatureConverter(),
    );
  }
}

enum TemperatureUnit { celsius, fahrenheit, kelvin }

class TemperatureConverter extends StatefulWidget {
  const TemperatureConverter({super.key});

  @override
  State<TemperatureConverter> createState() => _TemperatureConverterState();
}

class _TemperatureConverterState extends State<TemperatureConverter> {
  final TextEditingController _controller = TextEditingController();
  TemperatureUnit _fromUnit = TemperatureUnit.celsius;
  TemperatureUnit _toUnit = TemperatureUnit.fahrenheit;
  String _result = '';

  double convert(double value, TemperatureUnit from, TemperatureUnit to) {
    double tempInCelsius;

    switch (from) {
      case TemperatureUnit.celsius:
        tempInCelsius = value;
        break;
      case TemperatureUnit.fahrenheit:
        tempInCelsius = (value - 32) * 5 / 9;
        break;
      case TemperatureUnit.kelvin:
        tempInCelsius = value - 273.15;
        break;
    }

    switch (to) {
      case TemperatureUnit.celsius:
        return tempInCelsius;
      case TemperatureUnit.fahrenheit:
        return tempInCelsius * 9 / 5 + 32;
      case TemperatureUnit.kelvin:
        return tempInCelsius + 273.15;
    }
  }

  void _calculate() {
    if (_controller.text.isEmpty) return;
    final input = double.tryParse(_controller.text);
    if (input == null) return;

    final resultValue = convert(input, _fromUnit, _toUnit);
    setState(() {
      _result = resultValue.toStringAsFixed(2);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Temperature Converter')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Enter temperature',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    children: [
                      const Text(
                        'From:',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      RadioListTile<TemperatureUnit>(
                        title: const Text('Celsius'),
                        value: TemperatureUnit.celsius,
                        groupValue: _fromUnit,
                        onChanged: (value) {
                          setState(() {
                            _fromUnit = value!;
                          });
                        },
                      ),
                      RadioListTile<TemperatureUnit>(
                        title: const Text('Fahrenheit'),
                        value: TemperatureUnit.fahrenheit,
                        groupValue: _fromUnit,
                        onChanged: (value) {
                          setState(() {
                            _fromUnit = value!;
                          });
                        },
                      ),
                      RadioListTile<TemperatureUnit>(
                        title: const Text('Kelvin'),
                        value: TemperatureUnit.kelvin,
                        groupValue: _fromUnit,
                        onChanged: (value) {
                          setState(() {
                            _fromUnit = value!;
                          });
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    children: [
                      const Text(
                        'To:',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      RadioListTile<TemperatureUnit>(
                        title: const Text('Celsius'),
                        value: TemperatureUnit.celsius,
                        groupValue: _toUnit,
                        onChanged: (value) {
                          setState(() {
                            _toUnit = value!;
                          });
                        },
                      ),
                      RadioListTile<TemperatureUnit>(
                        title: const Text('Fahrenheit'),
                        value: TemperatureUnit.fahrenheit,
                        groupValue: _toUnit,
                        onChanged: (value) {
                          setState(() {
                            _toUnit = value!;
                          });
                        },
                      ),
                      RadioListTile<TemperatureUnit>(
                        title: const Text('Kelvin'),
                        value: TemperatureUnit.kelvin,
                        groupValue: _toUnit,
                        onChanged: (value) {
                          setState(() {
                            _toUnit = value!;
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ElevatedButton(onPressed: _calculate, child: const Text('Convert')),
            const SizedBox(height: 24),
            Text(
              _result.isEmpty ? '' : 'Result: $_result',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
