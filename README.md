# Flutter Calculator

A simple yet functional calculator app built with Flutter that performs basic arithmetic operations on four numbers simultaneously.

## Features

- **Multi-Number Operations**: Perform calculations on up to 4 numbers at once
- **Basic Arithmetic**: Addition, Subtraction, Multiplication, and Division
- **Real-time Input**: Live input validation and calculation
- **Cross-Platform**: Runs on Android, iOS, Web, Windows, macOS, and Linux
- **Clean UI**: Modern Material Design interface with custom styling

## Screenshots

The calculator features a clean interface with:
- Four input fields for numbers
- Four operation buttons (+, -, *, /)
- Real-time result display
- Blue-themed design with green action buttons

## Project Structure

```
lib/
├── main.dart          # App entry point and MaterialApp configuration
├── HomePage.dart      # Main calculator UI and logic
└── style.dart         # Custom styling and theme definitions
```

## Key Components

### HomePage.dart
- Main calculator interface with StatefulWidget
- Handles user input and arithmetic operations
- Manages state for four input numbers and results
- Contains business logic for all mathematical operations

### style.dart
- Custom input field decoration (`AppInputDecoration`)
- Text styling for headers (`HeadTextStyle`)
- Button styling for operations (`AppButtonStyle`)

### main.dart
- App initialization and routing
- MaterialApp configuration
- Debug banner disabled for clean presentation

## Technical Details

- **Flutter SDK**: ^3.10.0
- **Language**: Dart
- **Architecture**: StatefulWidget with local state management
- **Styling**: Custom Material Design components
- **Platform Support**: All Flutter-supported platforms

## Installation & Setup

1. **Prerequisites**
   ```bash
   flutter --version  # Ensure Flutter is installed
   ```

2. **Clone and Setup**
   ```bash
   git clone <repository-url>
   cd calculator
   flutter pub get
   ```

3. **Run the App**
   ```bash
   # For development
   flutter run
   
   # For specific platforms
   flutter run -d chrome          # Web
   flutter run -d windows         # Windows
   flutter run -d android         # Android
   ```

## How to Use

1. **Input Numbers**: Enter values in the four number fields
2. **Select Operation**: Tap one of the operation buttons (+, -, *, /)
3. **View Result**: The result appears instantly at the top of the screen

### Operation Logic
- **Addition**: Num1 + Num2 + Num3 + Num4
- **Subtraction**: Num1 - Num2 - Num3 - Num4
- **Multiplication**: Num1 × Num2 × Num3 × Num4
- **Division**: Num1 ÷ Num2 ÷ Num3 ÷ Num4

## Build Commands

```bash
# Debug builds
flutter build apk --debug          # Android APK
flutter build web                  # Web application
flutter build windows             # Windows executable

# Release builds
flutter build apk --release        # Android release
flutter build web --release        # Web release
flutter build windows --release    # Windows release
```

## Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^6.0.0
```

## Development Notes

- Uses `setState()` for state management
- Input validation handles string to double conversion
- Custom styling provides consistent UI theme
- Responsive design works across different screen sizes

## Future Enhancements

- [ ] Add more mathematical operations (power, square root, etc.)
- [ ] Implement calculation history
- [ ] Add keyboard shortcuts for desktop platforms
- [ ] Include scientific calculator mode
- [ ] Add unit tests for calculation logic
- [ ] Implement dark/light theme toggle

## Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/new-feature`)
3. Commit changes (`git commit -am 'Add new feature'`)
4. Push to branch (`git push origin feature/new-feature`)
5. Create a Pull Request

## License

This project is open source and available under the [MIT License](LICENSE).

## Support

For support, please open an issue in the GitHub repository or contact the development team.

---

**Built with ❤️ using Flutter**