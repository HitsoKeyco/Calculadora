import 'package:flutter/material.dart';
import '../types/calculator_types.dart';

/// Componente que muestra la expresión y el resultado de la calculadora
class CalculatorDisplay extends StatelessWidget {
  final String expression;
  final String result;

  const CalculatorDisplay({
    super.key,
    required this.expression,
    required this.result,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: CalculatorColors.background,
      width: double.infinity,
      height: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Expresión actual
          Text(
            expression.isEmpty ? '0' : expression,
            style: const TextStyle(
              fontSize: 35,
              color: Colors.white54,
              fontWeight: FontWeight.w400,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.right,
          ),
          const SizedBox(height: 10),
          // Resultado
          Text(
            result,
            style: const TextStyle(
              fontSize: 65,
              color: CalculatorColors.textColor,
              fontWeight: FontWeight.w700,
            ),
            maxLines: 1,
            overflow: TextOverflow.fade,
            softWrap: false,
            textAlign: TextAlign.right,
          ),
        ],
      ),
    );
  }
}

