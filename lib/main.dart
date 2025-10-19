import 'package:flutter/material.dart';
import 'pages/calculator_page.dart';

/// Punto de entrada de la aplicación
void main() {
  runApp(const CalculatorApp());
}

/// Widget raíz de la aplicación
class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.green,
        useMaterial3: true,
      ),
      home: const CalculatorPage(),
    );
  }
}
