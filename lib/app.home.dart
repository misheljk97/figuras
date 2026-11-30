import 'package:flutter/material.dart';
import 'pages/circulo.page.dart';
import 'pages/rectangulo.page.dart';
import 'pages/triangulo.page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Figuras Geométricas',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF4C689E)),
        useMaterial3: true,
      ),
      home: const FigurasHomeWidget(),
    );
  }
}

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
    RectanguloPage(),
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
        type: BottomNavigationBarType.fixed,
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.change_history),
            label: 'Triángulo',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.circle_outlined),
            label: 'Círculo',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.crop_16_9),
            label: 'Rectángulo',
          ),
        ],
      ),
    );
  }
}