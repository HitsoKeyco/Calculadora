import 'package:flutter/material.dart';
import '../types/calculator_types.dart';

/// Componente individual de un botón de la calculadora
class CalculatorButtonWidget extends StatelessWidget {
  final CalculatorButton button;
  final VoidCallback onPressed;

  const CalculatorButtonWidget({
    super.key,
    required this.button,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          decoration: BoxDecoration(
            color: button.backgroundColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: _buildButtonContent(),
          ),
        ),
      ),
    );
  }

  Widget _buildButtonContent() {
    // Si el botón es el backspace, mostrar icono
    if (button.label == '⌫') {
      return const Icon(
        Icons.backspace_rounded,
        color: CalculatorColors.textColor,
        size: 28,
      );
    }

    // Para el resto, mostrar texto
    return Text(
      button.label,
      style: TextStyle(
        color: CalculatorColors.textColor,
        fontSize: button.type == ButtonType.equals ? 35 : 28,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}

