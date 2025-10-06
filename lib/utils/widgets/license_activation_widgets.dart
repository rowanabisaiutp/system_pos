import 'dart:async';
import 'package:flutter/material.dart';
import '../../constants/app_constants.dart';
import '../validation_utils.dart';
import '../license_manager.dart';
import '../../home/login.dart';

class LicenseActivationWidgets {
  
  // Widget reutilizable para la caja de activación
  static Widget buildActivationBox() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppConstants.licenseBoxPadding),
      decoration: const BoxDecoration(
        color: AppConstants.blue,
      ),
      child: Row(
        children: [
          const Icon(
            AppConstants.securityIcon,
            color: AppConstants.white,
            size: AppConstants.licenseSecurityIconSize,
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppConstants.licenseActivateSubtext,
                  style: AppConstants.licenseBoxSubtextStyle,
                ),
                Text(
                  AppConstants.licenseActivateText,
                  style: AppConstants.licenseBoxTitleStyle,
                ),
              ],
            ),
          ),
          const Icon(
            AppConstants.checkIcon,
            color: AppConstants.green,
            size: AppConstants.licenseCheckIconSize,
          ),
        ],
      ),
    );
  }

  // Widget reutilizable para el campo de licencia
  static Widget buildLicenseInputField(TextEditingController controller, {Function(bool)? onValidationChanged}) {
    return StatefulBuilder(
      builder: (context, setState) {
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(AppConstants.licenseInputPadding),
          decoration: BoxDecoration(
            color: _getBackgroundColor(controller.text),
            border: Border.all(color: _getBorderColor(controller.text)),
          ),
          child: Row(
            children: [
              Icon(
                _getIcon(controller.text),
                color: _getIconColor(controller.text),
                size: AppConstants.licenseLockIconSize,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  style: AppConstants.licenseInputStyle,
                  controller: controller,
                  onChanged: (value) async {
                    setState(() {});
                    if (onValidationChanged != null) {
                      final isValid = ValidationUtils.isValidLicenseFormat(value);
                      onValidationChanged(isValid);
                    }
                  },
                  decoration: InputDecoration(
                    hintText: AppConstants.licensePlaceholderText,
                    border: InputBorder.none,
                    hintStyle: AppConstants.licenseInputHintStyle,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // Métodos para determinar colores e iconos según el estado de validación
  static Color _getBackgroundColor(String text) {
    if (text.isEmpty) return AppConstants.blueTransparent;
    
    if (ValidationUtils.isValidLicenseFormat(text)) {
      // Verificar si es una licencia válida en nuestro sistema
      if (LicenseManager.isTestLicense(text)) {
        return Colors.green.withOpacity(0.1);
      } else {
        return Colors.orange.withOpacity(0.1);
      }
    }
    
    if (text.length >= 19) return Colors.red.withOpacity(0.1);
    return AppConstants.blueTransparent;
  }

  static Color _getBorderColor(String text) {
    if (text.isEmpty) return AppConstants.blueBorder;
    
    if (ValidationUtils.isValidLicenseFormat(text)) {
      // Verificar si es una licencia válida en nuestro sistema
      if (LicenseManager.isTestLicense(text)) {
        return Colors.green.withOpacity(0.5);
      } else {
        return Colors.orange.withOpacity(0.5);
      }
    }
    
    if (text.length >= 19) return Colors.red.withOpacity(0.5);
    return AppConstants.blueBorder;
  }

  static IconData _getIcon(String text) {
    if (text.isEmpty) return AppConstants.lockIcon;
    
    if (ValidationUtils.isValidLicenseFormat(text)) {
      // Verificar si es una licencia válida en nuestro sistema
      if (LicenseManager.isTestLicense(text)) {
        return Icons.check_circle;
      } else {
        return Icons.warning;
      }
    }
    
    if (text.length >= 19) return Icons.error;
    return AppConstants.lockIcon;
  }

  static Color _getIconColor(String text) {
    if (text.isEmpty) return AppConstants.blue;
    
    if (ValidationUtils.isValidLicenseFormat(text)) {
      // Verificar si es una licencia válida en nuestro sistema
      if (LicenseManager.isTestLicense(text)) {
        return Colors.green;
      } else {
        return Colors.orange;
      }
    }
    
    if (text.length >= 19) return Colors.red;
    return AppConstants.blue;
  }

  // Widget reutilizable para el enlace de solicitud de licencia
  static Widget buildLicenseRequestLink(VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Align(
        alignment: Alignment.centerRight,
        child: RichText(
          text: const TextSpan(
            children: [
              TextSpan(
                text: AppConstants.licenseRequestText1,
                style: AppConstants.licenseLinkStyle1,
              ),
              TextSpan(
                text: AppConstants.licenseRequestText2,
                style: AppConstants.licenseLinkStyle2,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget reutilizable para el carrusel de características automático
  static Widget buildFeatureCarousel() {
    return const _AutoCarousel();
  }

  // Widget reutilizable para el header del formulario
  static Widget buildFormHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppConstants.licenseWelcomeText,
          style: AppConstants.licenseTitleStyle,
        ),
        const SizedBox(height: 12),
        Text(
          AppConstants.licenseSubtitleText,
          style: AppConstants.licenseSubtitleStyle,
        ),
        const SizedBox(height: AppConstants.licenseSubtitleSpacing),
      ],
    );
  }

  // Widget para mostrar el estado de validación con animación
  static Widget buildValidationStatus(String text, {Duration animationDuration = const Duration(milliseconds: 300), BuildContext? context}) {
    return AnimatedSwitcher(
      duration: animationDuration,
      transitionBuilder: (Widget child, Animation<double> animation) {
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(1.0, 0.0), // Desde la derecha
            end: Offset.zero,
          ).animate(CurvedAnimation(
            parent: animation,
            curve: Curves.easeOut,
          )),
          child: FadeTransition(
            opacity: animation,
            child: child,
          ),
        );
      },
      child: _buildValidationContent(text, context),
    );
  }

  static Widget _buildValidationContent(String text, BuildContext? context) {
    if (text.isEmpty) {
      return const SizedBox.shrink();
    }

    if (ValidationUtils.isValidLicenseFormat(text)) {
      // Verificar si es una licencia válida en nuestro sistema
      if (LicenseManager.isTestLicense(text)) {
        // Navegar al login después de mostrar el mensaje
        if (context != null) {
          Future.delayed(const Duration(milliseconds: 1500), () {
            if (context.mounted) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const LoginPage()),
              );
            }
          });
        }
        
        return Container(
          key: const ValueKey('valid_license'),
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.green.withOpacity(0.1),
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: Colors.green.withOpacity(0.3)),
            boxShadow: [
              BoxShadow(
                color: Colors.green.withOpacity(0.1),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.check_circle,
                color: Colors.green,
                size: 16,
              ),
              const SizedBox(width: 6),
              const Text(
                'Licencia válida',
                style: TextStyle(
                  color: Colors.green,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        );
      } else {
        return Container(
          key: const ValueKey('invalid_license'),
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.orange.withOpacity(0.1),
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: Colors.orange.withOpacity(0.3)),
            boxShadow: [
              BoxShadow(
                color: Colors.orange.withOpacity(0.1),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.warning,
                color: Colors.orange,
                size: 16,
              ),
              const SizedBox(width: 6),
              const Text(
                'Licencia no encontrada',
                style: TextStyle(
                  color: Colors.orange,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        );
      }
    }

    if (text.length >= 19) {
      return Container(
        key: const ValueKey('invalid_format'),
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.red.withOpacity(0.1),
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: Colors.red.withOpacity(0.3)),
          boxShadow: [
            BoxShadow(
              color: Colors.red.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.error,
              color: Colors.red,
              size: 16,
            ),
            const SizedBox(width: 6),
            const Text(
              'Formato inválido',
              style: TextStyle(
                color: Colors.red,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      );
    }

    return const SizedBox.shrink();
  }
}

class _AutoCarousel extends StatefulWidget {
  const _AutoCarousel();

  @override
  State<_AutoCarousel> createState() => _AutoCarouselState();
}

class _AutoCarouselState extends State<_AutoCarousel> {
  late PageController _pageController;
  late Timer _timer;
  int _currentIndex = 0;
  late List<Map<String, dynamic>> _extendedFeatures;

  @override
  void initState() {
    super.initState();
    // Crear una lista extendida para el carrusel infinito
    _extendedFeatures = [
      ...AppConstants.posFeatures,
      ...AppConstants.posFeatures,
      ...AppConstants.posFeatures,
    ];
    _pageController = PageController(
      viewportFraction: 0.85,
      initialPage: AppConstants.posFeatures.length, // Empezar en el medio
    );
    _currentIndex = AppConstants.posFeatures.length;
    _startAutoPlay();
  }

  @override
  void dispose() {
    _timer.cancel();
    _pageController.dispose();
    super.dispose();
  }

  void _startAutoPlay() {
    _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (_pageController.hasClients) {
        _currentIndex++;
        _pageController.animateToPage(
          _currentIndex,
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  void _onPageChanged(int index) {
    setState(() {
      _currentIndex = index;
      
      // Si llegamos al final de la lista extendida, volver al inicio
      if (index >= _extendedFeatures.length - AppConstants.posFeatures.length) {
        Future.delayed(const Duration(milliseconds: 100), () {
          if (_pageController.hasClients) {
            _pageController.jumpToPage(AppConstants.posFeatures.length);
            _currentIndex = AppConstants.posFeatures.length;
          }
        });
      }
      // Si llegamos al inicio de la lista extendida, volver al final
      else if (index < AppConstants.posFeatures.length) {
        Future.delayed(const Duration(milliseconds: 100), () {
          if (_pageController.hasClients) {
            _pageController.jumpToPage(AppConstants.posFeatures.length * 2 - 1);
            _currentIndex = AppConstants.posFeatures.length * 2 - 1;
          }
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppConstants.licenseFeatureHeight,
      child: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: _onPageChanged,
              itemCount: _extendedFeatures.length,
              itemBuilder: (context, index) {
                final feature = _extendedFeatures[index];
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Colors.grey[300]!, width: 1),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        Icon(
                          feature['icon'] as IconData,
                          size: 32,
                          color: Colors.grey[600],
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                feature['title'] as String,
                                style: TextStyle(
                                  color: Colors.black87,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 3),
                              Text(
                                feature['description'] as String,
                                style: TextStyle(
                                  color: Colors.grey[600],
                                  fontSize: 11,
                                  height: 1.1,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          // Indicadores de página
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              AppConstants.posFeatures.length,
              (index) {
                // Calcular el índice real para los indicadores
                final realIndex = _currentIndex % AppConstants.posFeatures.length;
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: realIndex == index ? 12 : 8,
                  height: realIndex == index ? 12 : 8,
                  decoration: BoxDecoration(
                    color: realIndex == index 
                      ? AppConstants.blue 
                      : Colors.grey[300],
                    shape: BoxShape.circle,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
