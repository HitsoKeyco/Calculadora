import 'package:flutter/material.dart';
import '../types/calculator_types.dart';
import 'calculator_button_widget.dart';

/// Componente que muestra la grilla de botones de la calculadora
class CalculatorGrid extends StatelessWidget {
  final Function(CalculatorButton) onButtonPressed;

  const CalculatorGrid({
    super.key,
    required this.onButtonPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: CalculatorColors.background,
      width: double.infinity,
      height: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          crossAxisSpacing: 20,
          mainAxisSpacing: 16,
        ),
        itemCount: CalculatorConfig.buttons.length,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          final button = CalculatorConfig.buttons[index];
          return CalculatorButtonWidget(
            button: button,
            onPressed: () => onButtonPressed(button),
          );
        },
      ),
    );
  }
}

