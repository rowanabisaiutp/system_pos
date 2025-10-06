class ErrorMessages {
  // License validation errors
  static const String licenseRequired = 'La clave de licencia es requerida';
  static const String licenseInvalidFormat = 'El formato de la licencia no es válido (XXXX-XXXX-XXXX-XXXX)';
  static const String licenseInvalid = 'La licencia ingresada no es válida';
  static const String licenseExpired = 'La licencia ha expirado';
  static const String licenseAlreadyUsed = 'Esta licencia ya está siendo utilizada';
  static const String licenseNotFound = 'Licencia no encontrada en el sistema';
  
  // Network errors
  static const String networkError = 'Error de conexión. Verifica tu internet';
  static const String serverError = 'Error del servidor. Intenta más tarde';
  static const String timeoutError = 'Tiempo de espera agotado';
  
  // General errors
  static const String unknownError = 'Ha ocurrido un error inesperado';
  static const String validationError = 'Error de validación';
  static const String activationError = 'Error durante la activación';
  
  // Success messages
  static const String licenseActivated = 'Licencia activada exitosamente';
  static const String activationSuccess = '¡Activación completada!';
  static const String welcomeMessage = 'Bienvenido a SEENVE POS';
  
  // Info messages
  static const String checkingLicense = 'Verificando licencia...';
  static const String activatingLicense = 'Activando licencia...';
  static const String pleaseWait = 'Por favor espera...';
  
  // License request messages
  static const String licenseRequestTitle = 'Solicitar Licencia';
  static const String licenseRequestMessage = 'Para obtener una licencia, contacta al soporte técnico';
  static const String contactSupport = 'Contactar Soporte';
  
  // Field validation errors
  static const String fieldRequired = 'Este campo es requerido';
  static const String fieldTooShort = 'Este campo es muy corto';
  static const String fieldTooLong = 'Este campo es muy largo';
  
  // License format examples
  static const String licenseFormatExample = 'Ejemplo: WERT-12DE-RTYO-VBNM';
  static const String licenseFormatHelp = 'Ingresa tu licencia en el formato: XXXX-XXXX-XXXX-XXXX';
}

class SuccessMessages {
  // Activation success
  static const String licenseActivated = '¡Licencia activada exitosamente!';
  static const String welcomeToApp = 'Bienvenido a SEENVE POS';
  static const String activationComplete = 'Activación completada correctamente';
  
  // General success
  static const String operationSuccess = 'Operación completada exitosamente';
  static const String dataSaved = 'Datos guardados correctamente';
  static const String settingsUpdated = 'Configuración actualizada';
}

class InfoMessages {
  // License info
  static const String licenseInfo = 'Ingresa tu clave de licencia para activar el producto';
  static const String licenseHelp = 'Si no tienes una licencia, puedes solicitarla al soporte';
  
  // App info
  static const String appDescription = 'Sistema de Punto de Venta SEENVE';
  static const String versionInfo = 'Versión 1.0.0';
  
  // Feature info
  static const String featuresComingSoon = 'Más funciones próximamente';
  static const String updatesAvailable = 'Actualizaciones disponibles';
}
