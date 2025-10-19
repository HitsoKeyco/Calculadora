// Test básico para la calculadora Flutter.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:calculadora/main.dart';

void main() {
  testWidgets('Calculator app loads successfully', (WidgetTester tester) async {
    // Construir la app y renderizar
    await tester.pumpWidget(const CalculatorApp());
    await tester.pumpAndSettle();

    // Verificar que la pantalla principal se carga
    expect(find.byType(Scaffold), findsOneWidget);
    
    // Verificar que el display muestra 0 inicialmente
    expect(find.text('0'), findsAtLeastNWidgets(1));
  });
}
