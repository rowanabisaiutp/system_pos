import 'package:flutter/material.dart';

class UIHelpers {
  
  // Widget reutilizable para imagen con padding
  static Widget buildImageContainer({
    required String imagePath,
    double padding = 20.0,
    Color backgroundColor = Colors.white,
  }) {
    return Container(
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        color: backgroundColor,
      ),
      child: Image.asset(
        imagePath,
        fit: BoxFit.contain,
        width: double.infinity,
        height: double.infinity,
      ),
    );
  }

  // Widget reutilizable para layout de dos columnas
  static Widget buildTwoColumnLayout({
    required Widget leftWidget,
    required Widget rightWidget,
    int leftFlex = 3,
    int rightFlex = 2,
  }) {
    return Row(
      children: [
        Expanded(
          flex: leftFlex,
          child: leftWidget,
        ),
        Expanded(
          flex: rightFlex,
          child: rightWidget,
        ),
      ],
    );
  }

  // Widget reutilizable para contenedor de formulario
  static Widget buildFormContainer({
    required Widget child,
    Color backgroundColor = Colors.white,
    EdgeInsets padding = const EdgeInsets.all(40.0),
  }) {
    return Container(
      color: backgroundColor,
      padding: padding,
      child: child,
    );
  }

  // Función para simular carga asíncrona
  static Future<void> simulateAsyncOperation({
    required int seconds,
    required VoidCallback onComplete,
  }) async {
    await Future.delayed(Duration(seconds: seconds));
    onComplete();
  }

  // Widget reutilizable para botón de carga
  static Widget buildLoadingButton({
    required String text,
    required VoidCallback? onPressed,
    required bool isLoading,
    Color backgroundColor = Colors.blue,
    Color textColor = Colors.white,
    double height = 50.0,
  }) {
    return SizedBox(
      width: double.infinity,
      height: height,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: textColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: isLoading
            ? CircularProgressIndicator(color: textColor)
            : Text(
                text,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
      ),
    );
  }
}
