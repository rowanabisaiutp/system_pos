import 'package:flutter/material.dart';
import 'error_messages.dart';

class ValidationUtils {
  
  // Valida si un campo de texto está vacío
  static bool isFieldEmpty(String? value) {
    return value == null || value.trim().isEmpty;
  }

  // Valida formato de licencia (formato básico)
  static bool isValidLicenseFormat(String license) {
    // Formato esperado: XXXX-XXXX-XXXX-XXXX
    final licenseRegex = RegExp(r'^[A-Z0-9]{4}-[A-Z0-9]{4}-[A-Z0-9]{4}-[A-Z0-9]{4}$');
    return licenseRegex.hasMatch(license.toUpperCase());
  }

  // Muestra snackbar de error
  static void showErrorSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  // Muestra snackbar de éxito
  static void showSuccessSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  // Valida campos del formulario de licencia
  static String? validateLicenseFields(String? licenseKey) {
    if (isFieldEmpty(licenseKey)) {
      return ErrorMessages.licenseRequired;
    }
    
    if (!isValidLicenseFormat(licenseKey!)) {
      return ErrorMessages.licenseInvalidFormat;
    }
    
    return null; // Sin errores
  }
}
