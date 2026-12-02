import 'package:flutter/material.dart';

class CampoNumero extends StatelessWidget {
  final String titulo;
  final String ayuda;
  final Icon icono;
  final TextEditingController _baseController;

  CampoNumero({
    super.key,
    required TextEditingController baseController,
    required this.titulo,
    required this.ayuda,
    required this.icono,
  }) : _baseController = baseController;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _baseController,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(
        labelText: titulo,
        hintText: ayuda,
        prefixIcon: icono,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}