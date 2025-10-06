import 'package:flutter/material.dart';

class AppConstants {
  // Colors
  static const Color primaryOrange = Color.fromARGB(255, 255, 94, 0);
  static const Color white = Colors.white;
  static const Color black87 = Color.fromARGB(255, 0, 0, 0);
  static const Color blue = Color.fromARGB(255, 0, 68, 255);
  static const Color grey = Colors.grey;
  static const Color green = Color.fromARGB(255, 0, 255, 8);
  static const Color red = Colors.red;
  
  // License Activation Colors
  static Color get blueTransparent => Colors.blue.withOpacity(0.1);
  static Color get blueBorder => Colors.blue.withOpacity(0.3);
  
  // Splash Screen Constants
  static const double splashIconSize = 200.0;
  static const double splashFontSize = 32.0;
  static const double splashLetterSpacing = 2.0;
  static const double splashIconSpacing = 20.0;
  
  // License Activation Constants
  static const double licenseTitleFontSize = 32.0;
  static const double licenseSubtitleFontSize = 16.0;
  static const double licenseBoxTitleFontSize = 18.0;
  static const double licenseBoxSubtextFontSize = 12.0;
  static const double licenseInputFontSize = 16.0;
  static const double licenseLinkFontSize = 14.0;
  static const double licenseFeatureFontSize = 14.0;
  
  // Icon Sizes
  static const double licenseSecurityIconSize = 24.0;
  static const double licenseCheckIconSize = 24.0;
  static const double licenseLockIconSize = 20.0;
  
  // Spacing
  static const double licenseTitleSpacing = 20.0;
  static const double licenseSubtitleSpacing = 40.0;
  static const double licenseLinkSpacing = 12.0;
  static const double licenseFeatureSpacing = 40.0;
  static const double licenseBoxPadding = 20.0;
  static const double licenseInputPadding = 16.0;
  static const double licenseFeaturePadding = 20.0;
  static const double licenseFeatureHeight = 120.0;
  
  // App Configuration
  static const String appName = 'SEENVE';
  static const String appTitle = 'SEENVE POS';
  static const String splashWelcomeText = 'Bienvenido a SEENVE POS';
  
  // Assets
  static const String posImagePath = 'assets/pos_port.jpg';
  static const String licenseWelcomeText = 'Bienvenido :)';
  static const String licenseSubtitleText = 'Bienvenido, activa tu producto y empieza a usar con las mejores funciones';
  static const String licenseActivateText = 'Activa tu producto';
  static const String licenseActivateSubtext = 'Ingresa la licencia de tu producto';
  static const String licensePlaceholderText = 'WERT-12DE-RTYO-VBNM';
  static const String licenseRequestText1 = 'No tengo licencia, ';
  static const String licenseRequestText2 = 'solicitar';
  // Carrusel de características del POS
  static final List<Map<String, dynamic>> posFeatures = [
    {
      'title': 'Gestión de Inventario',
      'description': 'Controla tu stock en tiempo real con alertas automáticas',
      'icon': Icons.inventory_2,
      'color': Color(0xFF4CAF50),
    },
    {
      'title': 'Ventas Rápidas',
      'description': 'Procesa ventas de forma ágil con códigos de barras',
      'icon': Icons.speed,
      'color': Color(0xFF2196F3),
    },
    {
      'title': 'Reportes Detallados',
      'description': 'Analiza tus ventas con gráficos y estadísticas',
      'icon': Icons.analytics,
      'color': Color(0xFF9C27B0),
    },
    {
      'title': 'Clientes VIP',
      'description': 'Gestiona tu base de clientes y programas de lealtad',
      'icon': Icons.people,
      'color': Color(0xFFFF9800),
    },
    {
      'title': 'Backup Automático',
      'description': 'Tus datos siempre seguros en la nube',
      'icon': Icons.cloud_sync,
      'color': Color(0xFF607D8B),
    },
  ];
  
  // Navigation
  static const int splashDuration = 2000; // milliseconds
  
  // Icons
  static const IconData plantIcon = Icons.eco;
  static const IconData securityIcon = Icons.security;
  static const IconData checkIcon = Icons.check_circle;
  static const IconData lockIcon = Icons.lock;
  
  // Text Styles
  static const TextStyle licenseTitleStyle = TextStyle(
    fontSize: licenseTitleFontSize,
    fontWeight: FontWeight.bold,
    color: grey,
  );
  
  static const TextStyle licenseSubtitleStyle = TextStyle(
    fontSize: licenseSubtitleFontSize,
    color: black87,
    height: 1.5,
  );
  
  static const TextStyle licenseBoxTitleStyle = TextStyle(
    color: white,
    fontSize: licenseBoxTitleFontSize,
    fontWeight: FontWeight.bold,
  );
  
  static const TextStyle licenseBoxSubtextStyle = TextStyle(
    color: white,
    fontSize: licenseBoxSubtextFontSize,
    fontWeight: FontWeight.normal,
  );
  
  static const TextStyle licenseInputStyle = TextStyle(
    fontSize: licenseInputFontSize,
  );
  
  static const TextStyle licenseInputHintStyle = TextStyle(
    color: grey,
    fontSize: licenseInputFontSize,
  );
  
  static const TextStyle licenseLinkStyle1 = TextStyle(
    color: grey,
    fontSize: licenseLinkFontSize,
    fontWeight: FontWeight.normal,
  );
  
  static const TextStyle licenseLinkStyle2 = TextStyle(
    color: blue,
    fontSize: licenseLinkFontSize,
    fontWeight: FontWeight.bold,
  );
  
  static const TextStyle licenseFeatureStyle = TextStyle(
    color: black87,
    fontSize: licenseFeatureFontSize,
    fontWeight: FontWeight.w500,
  );
}
