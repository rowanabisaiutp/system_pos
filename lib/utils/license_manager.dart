import 'error_messages.dart';

class LicenseManager {
  // Licencias de prueba hardcodeadas
  static const Map<String, bool> _testLicenses = {
    'WERT-12DE-RTYO-VBNM': true,
    'TEST-1234-ABCD-5678': true,
    'DEMO-9999-XXXX-YYYY': true,
    'FREE-0000-TEST-0000': true,
  };

  // Verificar si una licencia es válida
  static Future<LicenseValidationResult> validateLicense(String licenseKey) async {
    try {
      // Simular delay de red
      await Future.delayed(const Duration(milliseconds: 1500));

      // Limpiar la licencia (remover espacios y convertir a mayúsculas)
      final cleanLicense = licenseKey.trim().toUpperCase();

      // Verificar formato básico
      if (!_isValidFormat(cleanLicense)) {
        return LicenseValidationResult(
          isValid: false,
          errorMessage: ErrorMessages.licenseInvalidFormat,
        );
      }

      // Verificar si la licencia existe en las licencias de prueba
      if (_testLicenses.containsKey(cleanLicense)) {
        if (_testLicenses[cleanLicense] == true) {
          return LicenseValidationResult(
            isValid: true,
            message: SuccessMessages.licenseActivated,
          );
        } else {
          return LicenseValidationResult(
            isValid: false,
            errorMessage: ErrorMessages.licenseAlreadyUsed,
          );
        }
      }

      // Licencia no encontrada
      return LicenseValidationResult(
        isValid: false,
        errorMessage: ErrorMessages.licenseNotFound,
      );

    } catch (e) {
      return LicenseValidationResult(
        isValid: false,
        errorMessage: ErrorMessages.networkError,
      );
    }
  }

  // Verificar formato de licencia
  static bool _isValidFormat(String license) {
    final licenseRegex = RegExp(r'^[A-Z0-9]{4}-[A-Z0-9]{4}-[A-Z0-9]{4}-[A-Z0-9]{4}$');
    return licenseRegex.hasMatch(license);
  }

  // Obtener licencias de prueba disponibles
  static List<String> getTestLicenses() {
    return _testLicenses.keys.toList();
  }

  // Verificar si es una licencia de prueba
  static bool isTestLicense(String licenseKey) {
    return _testLicenses.containsKey(licenseKey.trim().toUpperCase());
  }

  // Obtener información de la licencia
  static LicenseInfo getLicenseInfo(String licenseKey) {
    final cleanLicense = licenseKey.trim().toUpperCase();
    
    if (isTestLicense(cleanLicense)) {
      return LicenseInfo(
        licenseKey: cleanLicense,
        type: LicenseType.test,
        isValid: true,
        expirationDate: DateTime.now().add(const Duration(days: 365)),
      );
    }

    return LicenseInfo(
      licenseKey: cleanLicense,
      type: LicenseType.unknown,
      isValid: false,
      expirationDate: null,
    );
  }
}

// Clase para el resultado de validación
class LicenseValidationResult {
  final bool isValid;
  final String? errorMessage;
  final String? message;

  LicenseValidationResult({
    required this.isValid,
    this.errorMessage,
    this.message,
  });
}

// Clase para información de licencia
class LicenseInfo {
  final String licenseKey;
  final LicenseType type;
  final bool isValid;
  final DateTime? expirationDate;

  LicenseInfo({
    required this.licenseKey,
    required this.type,
    required this.isValid,
    this.expirationDate,
  });
}

// Enum para tipos de licencia
enum LicenseType {
  test,
  production,
  demo,
  unknown,
}
