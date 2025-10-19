/// Clase que maneja toda la lógica de cálculo de la calculadora
class CalculatorLogic {
  /// Evalúa una expresión matemática y retorna el resultado
  static String evaluate(String expression) {
    try {
      if (expression.isEmpty) return "0";
      
      // Reemplazar símbolos de visualización por operadores válidos
      String cleanExpression = expression
          .replaceAll('÷', '/')
          .replaceAll('x', '*')
          .replaceAll('×', '*');
      
      // Eliminar espacios
      cleanExpression = cleanExpression.replaceAll(' ', '');
      
      // Validar que la expresión no esté vacía después de limpiar
      if (cleanExpression.isEmpty) return "0";
      
      // Evaluar la expresión
      double result = _evaluateExpression(cleanExpression);
      
      // Formatear el resultado
      return _formatResult(result);
    } catch (e) {
      return "Error";
    }
  }

  /// Evalúa una expresión matemática usando el algoritmo Shunting Yard
  static double _evaluateExpression(String expression) {
    // Convertir a notación polaca inversa (RPN)
    List<String> tokens = _tokenize(expression);
    List<String> rpn = _toRPN(tokens);
    
    // Evaluar RPN
    return _evaluateRPN(rpn);
  }

  /// Divide la expresión en tokens individuales
  static List<String> _tokenize(String expression) {
    List<String> tokens = [];
    String currentNumber = '';
    
    for (int i = 0; i < expression.length; i++) {
      String char = expression[i];
      
      if (_isDigit(char) || char == '.') {
        currentNumber += char;
      } else if (_isOperator(char)) {
        if (currentNumber.isNotEmpty) {
          tokens.add(currentNumber);
          currentNumber = '';
        }
        tokens.add(char);
      } else if (char == '(' || char == ')') {
        if (currentNumber.isNotEmpty) {
          tokens.add(currentNumber);
          currentNumber = '';
        }
        tokens.add(char);
      }
    }
    
    if (currentNumber.isNotEmpty) {
      tokens.add(currentNumber);
    }
    
    return tokens;
  }

  /// Convierte tokens a notación polaca inversa (RPN)
  static List<String> _toRPN(List<String> tokens) {
    List<String> output = [];
    List<String> operators = [];
    
    for (String token in tokens) {
      if (_isNumber(token)) {
        output.add(token);
      } else if (_isOperator(token)) {
        while (operators.isNotEmpty &&
            _isOperator(operators.last) &&
            _precedence(operators.last) >= _precedence(token)) {
          output.add(operators.removeLast());
        }
        operators.add(token);
      } else if (token == '(') {
        operators.add(token);
      } else if (token == ')') {
        while (operators.isNotEmpty && operators.last != '(') {
          output.add(operators.removeLast());
        }
        if (operators.isNotEmpty && operators.last == '(') {
          operators.removeLast();
        }
      }
    }
    
    while (operators.isNotEmpty) {
      output.add(operators.removeLast());
    }
    
    return output;
  }

  /// Evalúa una expresión en notación polaca inversa
  static double _evaluateRPN(List<String> rpn) {
    List<double> stack = [];
    
    for (String token in rpn) {
      if (_isNumber(token)) {
        stack.add(double.parse(token));
      } else if (_isOperator(token)) {
        if (stack.length < 2) {
          throw Exception("Expresión inválida");
        }
        
        double b = stack.removeLast();
        double a = stack.removeLast();
        
        switch (token) {
          case '+':
            stack.add(a + b);
            break;
          case '-':
            stack.add(a - b);
            break;
          case '*':
            stack.add(a * b);
            break;
          case '/':
            if (b == 0) throw Exception("División por cero");
            stack.add(a / b);
            break;
          case '%':
            stack.add(a % b);
            break;
        }
      }
    }
    
    if (stack.length != 1) {
      throw Exception("Expresión inválida");
    }
    
    return stack[0];
  }

  /// Formatea el resultado para mostrarlo
  static String _formatResult(double result) {
    // Si es un número entero, mostrar sin decimales
    if (result == result.toInt()) {
      return result.toInt().toString();
    }
    
    // Limitar a 8 decimales y eliminar ceros innecesarios
    String formatted = result.toStringAsFixed(8);
    formatted = formatted.replaceAll(RegExp(r'0+$'), '');
    formatted = formatted.replaceAll(RegExp(r'\.$'), '');
    
    return formatted;
  }

  /// Verifica si un carácter es un dígito
  static bool _isDigit(String char) {
    return char.codeUnitAt(0) >= 48 && char.codeUnitAt(0) <= 57;
  }

  /// Verifica si un token es un número
  static bool _isNumber(String token) {
    return double.tryParse(token) != null;
  }

  /// Verifica si un carácter es un operador
  static bool _isOperator(String char) {
    return char == '+' || char == '-' || char == '*' || char == '/' || char == '%';
  }

  /// Retorna la precedencia de un operador
  static int _precedence(String operator) {
    switch (operator) {
      case '+':
      case '-':
        return 1;
      case '*':
      case '/':
      case '%':
        return 2;
      default:
        return 0;
    }
  }

  /// Valida si la expresión es válida para evaluar
  static bool canEvaluate(String expression) {
    if (expression.isEmpty) return false;
    
    // No puede terminar en operador
    String lastChar = expression[expression.length - 1];
    if (_isOperator(lastChar)) return false;
    
    return true;
  }
}

