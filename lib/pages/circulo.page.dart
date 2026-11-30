import 'dart:math';
import 'package:flutter/material.dart';

class CirculoPage extends StatefulWidget {
  const CirculoPage({super.key});

  @override
  State<CirculoPage> createState() => _CirculoPageState();
}

class _CirculoPageState extends State<CirculoPage> {
  final TextEditingController _radioController = TextEditingController();

  String _resultado = 'Ingresa el radio y elige una operación.';

  @override
  void dispose() {
    _radioController.dispose();
    super.dispose();
  }

  void _calcularArea() {
    final double? radio = double.tryParse(_radioController.text.trim());

    if (radio == null || radio <= 0) {
      setState(() {
        _resultado = 'Ingresa un valor válido (> 0) para el Radio.';
      });
      return;
    }

    final double area = pi * pow(radio, 2);
    setState(() {
      _resultado = 'Área del círculo: ${area.toStringAsFixed(2)}';
    });
  }

  void _calcularPerimetro() {
    final double? radio = double.tryParse(_radioController.text.trim());

    if (radio == null || radio <= 0) {
      setState(() {
        _resultado = 'Ingresa un valor válido (> 0) para el Radio.';
      });
      return;
    }

    final double perimetro = 2 * pi * radio;
    setState(() {
      _resultado = 'Perímetro del círculo: ${perimetro.toStringAsFixed(2)}';
    });
  }

  void _limpiar() {
    _radioController.clear();
    setState(() {
      _resultado = 'Ingresa el radio y elige una operación.';
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Card(
            elevation: 1,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(color: Colors.grey.shade300),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.circle_outlined, size: 24),
                      SizedBox(width: 8),
                      Text(
                        'Calculadora de Círculo',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Ingresa el radio para calcular el área o el perímetro.',
                    style: TextStyle(color: Colors.grey.shade700),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: _radioController,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: InputDecoration(
                      labelText: 'Radio (r)',
                      prefixIcon: const Icon(Icons.radio_button_unchecked),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: _calcularArea,
                          icon: const Icon(Icons.circle_outlined, size: 18),
                          label: const Text('Área'),
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            backgroundColor: const Color(0xFF4C689E),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _calcularPerimetro,
                          icon: const Icon(Icons.polyline, size: 18),
                          label: const Text('Perímetro'),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton.icon(
                      onPressed: _limpiar,
                      icon: const Icon(Icons.refresh, size: 18),
                      label: const Text('Limpiar'),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Text(
                      _resultado,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}