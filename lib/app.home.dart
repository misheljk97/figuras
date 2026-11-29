import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppHome extends StatefulWidget {
  const AppHome({super.key, required this.title});

  final String title;

  @override
  State<AppHome> createState() => _AppHomeState();
}

class _AppHomeState extends State<AppHome> {
  final TextEditingController num1 = TextEditingController();
  final TextEditingController num2 = TextEditingController();
  final TextEditingController num3 = TextEditingController();
  double resultado = 0;

  @override
  void dispose() {
    num1.dispose();
    num2.dispose();
    num3.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: const [
                    Icon(Icons.change_history),
                    SizedBox(width: 8),
                    Text("Triangulo"),
                  ],
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: num1,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
                  ],
                  decoration: InputDecoration(
                    labelText: 'Base',
                    prefixIcon: const Icon(Icons.straighten),
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: num2,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
                  ],
                  decoration: InputDecoration(
                    labelText: 'Altura',
                    prefixIcon: const Icon(Icons.height),
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: num3,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
                  ],
                  decoration: InputDecoration(
                    labelText: 'Lado 3 (Perimetro)',
                    prefixIcon: const Icon(Icons.architecture),
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        double b = double.tryParse(num1.text) ?? 0;
                        double h = double.tryParse(num2.text) ?? 0;
                        setState(() {
                          resultado = (b * h) / 2;
                        });
                      },
                      child: Text('Area'),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        double lado1 = double.tryParse(num1.text) ?? 0;
                        double lado2 = double.tryParse(num2.text) ?? 0;
                        double lado3 = double.tryParse(num3.text) ?? 0;
                        setState(() {
                          resultado = lado1 + lado2 + lado3;
                        });
                      },
                      child: Text('Perimetro'),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    const Icon(Icons.calculate),
                    const SizedBox(width: 8),
                    Text("Resultado :$resultado"),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}