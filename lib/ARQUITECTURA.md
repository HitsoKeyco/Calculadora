# Arquitectura de la Calculadora Flutter

## 📁 Estructura del Proyecto

```
lib/
├── main.dart                          # Punto de entrada de la aplicación
├── pages/                             # Páginas completas
│   └── calculator_page.dart           # Página principal con lógica de estado
├── components/                        # Componentes reutilizables de UI
│   ├── calculator_display.dart        # Pantalla de visualización
│   ├── calculator_button_widget.dart  # Botón individual
│   └── calculator_grid.dart           # Grilla de botones
├── utils/                             # Utilidades y lógica de negocio
│   └── calculator_logic.dart          # Lógica de cálculo matemático
└── types/                             # Tipos y constantes
    └── calculator_types.dart          # Enums, modelos y configuración
```

## 🏗️ Descripción de Componentes

### 1. **main.dart**
- Punto de entrada de la aplicación
- Configura el MaterialApp
- Responsabilidad única: inicialización

### 2. **types/calculator_types.dart**
Define:
- `ButtonType`: Enum para tipos de botones (número, operador, especial, igual)
- `CalculatorButton`: Modelo de datos para cada botón
- `CalculatorColors`: Constantes de colores
- `CalculatorConfig`: Configuración de todos los botones

### 3. **utils/calculator_logic.dart**
Clase `CalculatorLogic` con métodos estáticos:
- `evaluate()`: Evalúa expresiones matemáticas
- `canEvaluate()`: Valida si la expresión es evaluable
- Implementa el algoritmo **Shunting Yard** para conversión a RPN
- Maneja precedencia de operadores
- Gestión de errores (división por cero, expresiones inválidas)

### 4. **components/calculator_display.dart**
Componente presentacional que muestra:
- Expresión actual (en gris claro)
- Resultado (en blanco grande)
- StatelessWidget reutilizable

### 5. **components/calculator_button_widget.dart**
Botón individual:
- Recibe un `CalculatorButton` y callback
- Renderiza texto o icono según tipo
- Incluye efectos visuales (InkWell)
- Totalmente reutilizable

### 6. **components/calculator_grid.dart**
Grilla de botones:
- Usa GridView.builder
- 4 columnas, espaciado configurable
- Delega eventos al padre

### 7. **pages/calculator_page.dart**
Página principal con estado:
- `StatefulWidget` para gestión de estado local
- Maneja toda la lógica de interacción
- Métodos específicos:
  - `_handleNumber()`: Entrada de números
  - `_handleOperator()`: Entrada de operadores
  - `_handleSpecial()`: AC, backspace, paréntesis
  - `_handleEquals()`: Cálculo final
  - `_updatePreviewResult()`: Vista previa en tiempo real

## 🎯 Principios Aplicados

### ✅ Single Responsibility Principle (SRP)
- Cada archivo tiene una única responsabilidad
- Componentes pequeños y enfocados
- Lógica de negocio separada de UI

### ✅ Separation of Concerns
- **UI**: Components (presentacional)
- **Lógica**: Utils (calculadora)
- **Estado**: Pages (gestión de estado)
- **Datos**: Types (modelos y constantes)

### ✅ Composition over Inheritance
- Uso de componentes funcionales
- No hay jerarquías de clases complejas
- Todo son StatelessWidget excepto la página principal

### ✅ DRY (Don't Repeat Yourself)
- Botones generados desde configuración
- Estilos centralizados en constantes
- Lógica reutilizable

## 🔄 Flujo de Datos

```
Usuario presiona botón
    ↓
CalculatorGrid detecta evento
    ↓
Callback a CalculatorPage
    ↓
_handleButtonPress() determina tipo
    ↓
Método específico procesa (setState)
    ↓
CalculatorLogic evalúa si necesario
    ↓
Estado actualizado (_expression, _result)
    ↓
CalculatorDisplay muestra resultado
```

## 🚀 Características Implementadas

- ✅ Operaciones básicas: +, -, *, /, %
- ✅ Paréntesis con auto-cierre inteligente
- ✅ Punto decimal con validación
- ✅ Backspace y Clear (AC)
- ✅ Vista previa en tiempo real del resultado
- ✅ Manejo de errores (división por cero)
- ✅ Prevención de múltiples operadores consecutivos
- ✅ Formateo inteligente de resultados
- ✅ Algoritmo Shunting Yard para evaluación correcta

## 📝 Buenas Prácticas Implementadas

1. **Tipado fuerte**: Sin uso de `dynamic` o `any`
2. **Const constructors**: Optimización de rendimiento
3. **Documentación**: Comentarios en clases y métodos
4. **Nombres descriptivos**: Variables y funciones autoexplicativas
5. **Inmutabilidad**: Uso de `const` donde es posible
6. **Manejo de errores**: Try-catch en evaluación
7. **Validación**: Prevención de entradas inválidas

## 🛠️ Cómo Extender

### Agregar un nuevo botón:
1. Añadir en `CalculatorConfig.buttons` (types/calculator_types.dart)
2. Definir comportamiento en `calculator_page.dart` si es necesario

### Agregar nueva operación:
1. Actualizar `_isOperator()` en calculator_logic.dart
2. Agregar caso en el switch de `_evaluateRPN()`
3. Definir precedencia en `_precedence()`

### Cambiar colores:
1. Modificar `CalculatorColors` en types/calculator_types.dart

## 🧪 Testing (Recomendado)

Para implementar tests:
```dart
test/
├── calculator_logic_test.dart  # Tests unitarios de lógica
├── components/                  # Tests de componentes
└── pages/                       # Tests de integración
```

## 📚 Dependencias

Ninguna librería externa necesaria. Solo Flutter SDK.

