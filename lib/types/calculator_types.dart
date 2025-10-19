import 'package:flutter/material.dart';

/// Enumeración para los tipos de botones de la calculadora
enum ButtonType {
  number,
  operator,
  special,
  equals,
}

/// Configuración de un botón de la calculadora
class CalculatorButton {
  final String label;
  final Color backgroundColor;
  final ButtonType type;
  final dynamic value;

  const CalculatorButton({
    required this.label,
    required this.backgroundColor,
    required this.type,
    this.value,
  });
}

/// Constantes de colores para la calculadora
class CalculatorColors {
  static const Color operator = Color(0xff5f726c);
  static const Color operatorActive = Color(0xff2d7359);
  static const Color number = Color.fromARGB(255, 25, 25, 25);
  static const Color background = Colors.black;
  static const Color textColor = Colors.white;
}

/// Configuración de todos los botones de la calculadora
class CalculatorConfig {
  static const List<CalculatorButton> buttons = [
    CalculatorButton(
      label: "AC",
      backgroundColor: CalculatorColors.operator,
      type: ButtonType.special,
      value: "clear",
    ),
    CalculatorButton(
      label: "()",
      backgroundColor: CalculatorColors.operator,
      type: ButtonType.special,
      value: "parenthesis",
    ),
    CalculatorButton(
      label: "%",
      backgroundColor: CalculatorColors.operator,
      type: ButtonType.operator,
      value: "%",
    ),
    CalculatorButton(
      label: "÷",
      backgroundColor: CalculatorColors.operatorActive,
      type: ButtonType.operator,
      value: "/",
    ),
    CalculatorButton(
      label: "7",
      backgroundColor: CalculatorColors.number,
      type: ButtonType.number,
      value: "7",
    ),
    CalculatorButton(
      label: "8",
      backgroundColor: CalculatorColors.number,
      type: ButtonType.number,
      value: "8",
    ),
    CalculatorButton(
      label: "9",
      backgroundColor: CalculatorColors.number,
      type: ButtonType.number,
      value: "9",
    ),
    CalculatorButton(
      label: "x",
      backgroundColor: CalculatorColors.operatorActive,
      type: ButtonType.operator,
      value: "*",
    ),
    CalculatorButton(
      label: "4",
      backgroundColor: CalculatorColors.number,
      type: ButtonType.number,
      value: "4",
    ),
    CalculatorButton(
      label: "5",
      backgroundColor: CalculatorColors.number,
      type: ButtonType.number,
      value: "5",
    ),
    CalculatorButton(
      label: "6",
      backgroundColor: CalculatorColors.number,
      type: ButtonType.number,
      value: "6",
    ),
    CalculatorButton(
      label: "-",
      backgroundColor: CalculatorColors.operatorActive,
      type: ButtonType.operator,
      value: "-",
    ),
    CalculatorButton(
      label: "1",
      backgroundColor: CalculatorColors.number,
      type: ButtonType.number,
      value: "1",
    ),
    CalculatorButton(
      label: "2",
      backgroundColor: CalculatorColors.number,
      type: ButtonType.number,
      value: "2",
    ),
    CalculatorButton(
      label: "3",
      backgroundColor: CalculatorColors.number,
      type: ButtonType.number,
      value: "3",
    ),
    CalculatorButton(
      label: "+",
      backgroundColor: CalculatorColors.operatorActive,
      type: ButtonType.operator,
      value: "+",
    ),
    CalculatorButton(
      label: ".",
      backgroundColor: CalculatorColors.number,
      type: ButtonType.number,
      value: ".",
    ),
    CalculatorButton(
      label: "0",
      backgroundColor: CalculatorColors.number,
      type: ButtonType.number,
      value: "0",
    ),
    CalculatorButton(
      label: "⌫",
      backgroundColor: CalculatorColors.number,
      type: ButtonType.special,
      value: "backspace",
    ),
    CalculatorButton(
      label: "=",
      backgroundColor: CalculatorColors.operatorActive,
      type: ButtonType.equals,
      value: "equals",
    ),
  ];
}

