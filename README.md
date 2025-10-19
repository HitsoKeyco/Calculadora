# 🧮 Calculadora Flutter

Una calculadora moderna y funcional desarrollada con Flutter, con arquitectura limpia y modular.

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Android](https://img.shields.io/badge/Android-3DDC84?style=for-the-badge&logo=android&logoColor=white)
![iOS](https://img.shields.io/badge/iOS-000000?style=for-the-badge&logo=ios&logoColor=white)

## ✨ Características

- ✅ **Operaciones básicas**: Suma, resta, multiplicación, división y módulo
- ✅ **Paréntesis**: Soporte completo con auto-cierre inteligente
- ✅ **Punto decimal**: Validación para evitar errores
- ✅ **Vista previa en tiempo real**: Ve el resultado mientras escribes
- ✅ **Backspace y Clear (AC)**: Corrección fácil de errores
- ✅ **Algoritmo Shunting Yard**: Evaluación matemática correcta con precedencia de operadores
- ✅ **Manejo de errores**: Prevención de división por cero y expresiones inválidas
- ✅ **Interfaz moderna**: Diseño oscuro con acentos verdes

## 📱 Capturas de Pantalla

_Próximamente_

## 🏗️ Arquitectura

Proyecto estructurado siguiendo los principios de Clean Architecture y mejores prácticas de Flutter:

```
lib/
├── main.dart                          # Punto de entrada
├── pages/                             # Páginas completas
│   └── calculator_page.dart           # Página principal con gestión de estado
├── components/                        # Componentes reutilizables
│   ├── calculator_display.dart        # Pantalla de visualización
│   ├── calculator_button_widget.dart  # Botón individual
│   └── calculator_grid.dart           # Grilla de botones
├── utils/                             # Lógica de negocio
│   └── calculator_logic.dart          # Motor de cálculo matemático
└── types/                             # Tipos y constantes
    └── calculator_types.dart          # Enums, modelos y configuración
```

### Principios Aplicados

- **Single Responsibility Principle (SRP)**: Cada archivo tiene una única responsabilidad
- **Separation of Concerns**: UI separada de la lógica de negocio
- **Composition over Inheritance**: Componentes reutilizables
- **Clean Code**: Nombres descriptivos, tipado fuerte, sin `any` ni `dynamic`

## 🚀 Instalación y Uso

### Requisitos

- Flutter SDK 3.9.2 o superior
- Dart 3.0 o superior
- Android Studio / VS Code con extensiones de Flutter
- Dispositivo Android 5.0+ o iOS 11.0+

### Clonar el repositorio

```bash
git clone https://github.com/HitsoKeyco/calculadora.git
cd calculadora
```

### Instalar dependencias

```bash
flutter pub get
```

### Ejecutar la aplicación

```bash
# En modo debug
flutter run

# En modo release
flutter run --release
```

### Generar APK (Android)

```bash
# APK de release (recomendado)
flutter build apk --release

# APK de debug
flutter build apk --debug

# APK por arquitectura (más pequeño)
flutter build apk --release --split-per-abi
```

El APK se generará en: `build/app/outputs/flutter-apk/`

### Ejecutar tests

```bash
flutter test
```

### Análisis de código

```bash
flutter analyze
```

## 🎨 Personalización

### Cambiar colores

Edita los colores en `lib/types/calculator_types.dart`:

```dart
class CalculatorColors {
  static const Color operator = Color(0xff5f726c);
  static const Color operatorActive = Color(0xff2d7359);
  static const Color number = Color.fromARGB(255, 25, 25, 25);
  // ...
}
```

### Agregar nuevos botones

1. Añade el botón en `CalculatorConfig.buttons` en `lib/types/calculator_types.dart`
2. Implementa la lógica en `lib/pages/calculator_page.dart`

### Cambiar icono de la app

1. Reemplaza el archivo `assets/icon/calculator_icon.png` (1024x1024 recomendado)
2. Ejecuta: `dart run flutter_launcher_icons`

## 🛠️ Tecnologías

- **Flutter**: Framework UI multiplataforma
- **Dart**: Lenguaje de programación
- **Material Design 3**: Sistema de diseño
- **Algoritmo Shunting Yard**: Para evaluación de expresiones matemáticas

## 📦 Dependencias

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^5.0.0
  flutter_launcher_icons: ^0.14.4
```

## 🧪 Testing

El proyecto incluye tests básicos para verificar la funcionalidad:

```bash
flutter test
```

## 📝 Roadmap

- [ ] Agregar historial de cálculos
- [ ] Modo científico con funciones avanzadas
- [ ] Temas personalizables (claro/oscuro)
- [ ] Soporte para expresiones más complejas
- [ ] Copiar/pegar resultados
- [ ] Guardar cálculos favoritos

## 🤝 Contribuciones

Las contribuciones son bienvenidas. Por favor:

1. Fork el proyecto
2. Crea una rama para tu feature (`git checkout -b feature/AmazingFeature`)
3. Commit tus cambios (`git commit -m 'Add: nueva característica'`)
4. Push a la rama (`git push origin feature/AmazingFeature`)
5. Abre un Pull Request

## 📄 Licencia

Este proyecto está bajo la Licencia MIT. Ver el archivo `LICENSE` para más detalles.

## 👨‍💻 Autor

**Sergio Olivo**

## 🌟 Agradecimientos

- Flutter Team por el increíble framework
- Comunidad de Flutter por los recursos y ejemplos

---

⭐ Si te gustó este proyecto, dale una estrella en GitHub!

