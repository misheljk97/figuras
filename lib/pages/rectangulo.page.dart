import 'package:flutter/material.dart';

class RectanguloPage extends StatefulWidget {
  const RectanguloPage({super.key});

  @override
  State<RectanguloPage> createState() => _RectanguloPageState();
}

class _RectanguloPageState extends State<RectanguloPage> {
  final TextEditingController _baseController = TextEditingController();
  final TextEditingController _alturaController = TextEditingController();

  String _resultado = 'Ingresa base y altura y elige una operación.';

  @override
  void dispose() {
    _baseController.dispose();
    _alturaController.dispose();
    super.dispose();
  }

  void _calcularArea() {
    final double? base = double.tryParse(_baseController.text.trim());
    final double? altura = double.tryParse(_alturaController.text.trim());

    if (base == null || altura == null || base <= 0 || altura <= 0) {
      setState(() {
        _resultado = 'Ingresa valores válidos (> 0) para Base y Altura.';
      });
      return;
    }

    final double area = base * altura;
    setState(() {
      _resultado = 'Área del rectángulo: ${area.toStringAsFixed(2)}';
    });
  }

  void _calcularPerimetro() {
    final double? base = double.tryParse(_baseController.text.trim());
    final double? altura = double.tryParse(_alturaController.text.trim());

    if (base == null || altura == null || base <= 0 || altura <= 0) {
      setState(() {
        _resultado = 'Ingresa valores válidos (> 0) para Base y Altura.';
      });
      return;
    }

    final double perimetro = 2 * (base + altura);
    setState(() {
      _resultado = 'Perímetro del rectángulo: ${perimetro.toStringAsFixed(2)}';
    });
  }

  void _limpiar() {
    _baseController.clear();
    _alturaController.clear();
    setState(() {
      _resultado = 'Ingresa base y altura y elige una operación.';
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
                      Icon(Icons.crop_16_9, size: 24),
                      SizedBox(width: 8),
                      Text(
                        'Calculadora de Rectángulo',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Ingresa la base y la altura para calcular el área o el perímetro.',
                    style: TextStyle(color: Colors.grey.shade700),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: _baseController,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: InputDecoration(
                      labelText: 'Base',
                      prefixIcon: const Icon(Icons.straighten),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: _alturaController,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: InputDecoration(
                      labelText: 'Altura',
                      prefixIcon: const Icon(Icons.height),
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
                          icon: const Icon(Icons.crop_16_9, size: 18),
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