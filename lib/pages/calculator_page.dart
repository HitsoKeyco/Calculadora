import 'package:flutter/material.dart';
import '../components/calculator_display.dart';
import '../components/calculator_grid.dart';
import '../types/calculator_types.dart';
import '../utils/calculator_logic.dart';

/// Página principal de la calculadora con gestión de estado
class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String _expression = '';
  String _result = '0';
  bool _shouldResetOnNextInput = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          color: CalculatorColors.background,
          height: double.infinity,
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Display (pantalla)
              Expanded(
                flex: 4,
                child: CalculatorDisplay(
                  expression: _expression,
                  result: _result,
                ),
              ),
              // Grid de botones
              Expanded(
                flex: 7,
                child: CalculatorGrid(
                  onButtonPressed: _handleButtonPress,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Maneja la presión de un botón
  void _handleButtonPress(CalculatorButton button) {
    setState(() {
      switch (button.type) {
        case ButtonType.number:
          _handleNumber(button.value as String);
          break;
        case ButtonType.operator:
          _handleOperator(button.value as String);
          break;
        case ButtonType.special:
          _handleSpecial(button.value as String);
          break;
        case ButtonType.equals:
          _handleEquals();
          break;
      }
    });
  }

  /// Maneja la entrada de números y el punto decimal
  void _handleNumber(String value) {
    if (_shouldResetOnNextInput) {
      _expression = value;
      _result = value;
      _shouldResetOnNextInput = false;
      return;
    }

    // Evitar múltiples puntos decimales en un mismo número
    if (value == '.') {
      List<String> parts = _expression.split(RegExp(r'[+\-*/()]'));
      String lastNumber = parts.isNotEmpty ? parts.last : '';
      if (lastNumber.contains('.')) {
        return;
      }
    }

    _expression += value;
    _updatePreviewResult();
  }

  /// Maneja la entrada de operadores
  void _handleOperator(String operator) {
    // Si está en modo reset (después de =), usar el resultado como base
    if (_shouldResetOnNextInput) {
      _expression = _result + operator;
      _shouldResetOnNextInput = false;
      _updatePreviewResult();
      return;
    }

    if (_expression.isEmpty) {
      return;
    }

    // Si el último carácter es un operador, reemplazarlo
    String lastChar = _expression[_expression.length - 1];
    if (_isOperatorChar(lastChar)) {
      _expression = _expression.substring(0, _expression.length - 1) + operator;
    } else {
      _expression += operator;
    }

    _updatePreviewResult();
  }

  /// Maneja botones especiales (AC, backspace, paréntesis)
  void _handleSpecial(String action) {
    switch (action) {
      case 'clear':
        _expression = '';
        _result = '0';
        _shouldResetOnNextInput = false;
        break;
      case 'backspace':
        if (_expression.isNotEmpty && !_shouldResetOnNextInput) {
          _expression = _expression.substring(0, _expression.length - 1);
          _updatePreviewResult();
        }
        break;
      case 'parenthesis':
        _handleParenthesis();
        break;
    }
  }

  /// Maneja la lógica de paréntesis
  void _handleParenthesis() {
    int openCount = '('.allMatches(_expression).length;
    int closeCount = ')'.allMatches(_expression).length;

    if (_expression.isEmpty || _isOperatorChar(_expression[_expression.length - 1])) {
      _expression += '(';
    } else if (openCount > closeCount) {
      _expression += ')';
    } else {
      _expression += '(';
    }

    _updatePreviewResult();
  }

  /// Maneja el botón igual
  void _handleEquals() {
    if (_expression.isEmpty) return;

    if (CalculatorLogic.canEvaluate(_expression)) {
      String evaluatedResult = CalculatorLogic.evaluate(_expression);
      // Reemplazar la expresión con el resultado
      _expression = evaluatedResult;
      _result = evaluatedResult;
      _shouldResetOnNextInput = true;
    }
  }

  /// Actualiza el resultado de vista previa mientras se escribe
  void _updatePreviewResult() {
    if (_expression.isEmpty) {
      _result = '0';
      return;
    }

    if (CalculatorLogic.canEvaluate(_expression)) {
      String previewResult = CalculatorLogic.evaluate(_expression);
      if (previewResult != 'Error') {
        _result = previewResult;
      }
    }
  }

  /// Verifica si un carácter es un operador
  bool _isOperatorChar(String char) {
    return char == '+' || char == '-' || char == '*' || char == '/' || char == '%';
  }
}

