import 'package:flutter/material.dart';
import '../pages/circulo.page.dart';
import '../pages/triangulo.page.dart';

class FigurasHomeWidget extends StatefulWidget {
  const FigurasHomeWidget({super.key});

  @override
  State<FigurasHomeWidget> createState() => _FigurasHomeWidgetState();
}

class _FigurasHomeWidgetState extends State<FigurasHomeWidget> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    TrianguloPage(),
    CirculoPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Figuras Geométricas'),
        backgroundColor: const Color(0xFF87AFC7),
        foregroundColor: Colors.black87,
      ),
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Suma',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.group),
            label: 'Resta',
          ),
        ],
      ),
    );
  }
}