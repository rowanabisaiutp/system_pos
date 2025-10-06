import 'package:flutter/material.dart';
import '../../constants/app_constants.dart';

class LoginWidgets {
  // Widget para el header del login
  static Widget buildHeader() {
    return Column(
      children: [
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            color: AppConstants.primaryOrange,
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Icon(
            AppConstants.plantIcon,
            color: Colors.white,
            size: 50,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          AppConstants.appName,
          style: const TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: AppConstants.primaryOrange,
          ),
        ),
      ],
    );
  }

  // Widget para el formulario de login
  static Widget buildLoginForm({
    required TextEditingController usernameController,
    required TextEditingController passwordController,
    required VoidCallback onLogin,
    required bool isLoading,
    required VoidCallback onTextChanged,
  }) {
    return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          
          // Campo de usuario
          TextField(
            controller: usernameController,
            onChanged: (value) => onTextChanged(),
            decoration: InputDecoration(
              labelText: 'Ingresar nombre de usuario',
              hintText: 'Mi_usuario01',
              prefix: Container(
                width: 4,
                height: 20,
                margin: const EdgeInsets.only(right: 12),
                decoration: BoxDecoration(
                  color: AppConstants.primaryOrange,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: AppConstants.primaryOrange, width: 1),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: AppConstants.primaryOrange, width: 1),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: AppConstants.primaryOrange, width: 2),
              ),
              contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
            ),
          ),
          const SizedBox(height: 16),
          
          // Campo de contraseña
          TextField(
            controller: passwordController,
            obscureText: true,
            onChanged: (value) => onTextChanged(),
            decoration: InputDecoration(
              labelText: 'Ingresa su contraseña',
              hintText: 'Ingresa tu contraseña',
              prefix: Container(
                width: 4,
                height: 20,
                margin: const EdgeInsets.only(right: 12),
                decoration: BoxDecoration(
                  color: AppConstants.primaryOrange,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: AppConstants.primaryOrange, width: 1),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: AppConstants.primaryOrange, width: 1),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: AppConstants.primaryOrange, width: 2),
              ),
              contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
            ),
          ),
          const SizedBox(height: 16),
          
          // Checkbox
          Row(
            children: [
              Checkbox(
                value: false,
                onChanged: (value) {
                  // TODO: Implementar funcionalidad de recordar contraseña
                },
                activeColor: AppConstants.primaryOrange,
              ),
              const Text(
                'Recordar mi contraseña',
                style: TextStyle(
                  fontSize: 14,
                  color: AppConstants.black87,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          
          // Botón de login
          ElevatedButton(
            onPressed: isLoading ? null : onLogin,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppConstants.primaryOrange,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              elevation: 2,
            ),
            child: isLoading
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  )
                : const Text(
                    'Iniciar Sesion',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
          ),
        ],
    );
  }

  // Widget para la sección del carrusel
  static Widget buildCarouselSection() {
    return Container(
      margin: const EdgeInsets.only(top: 24),
      padding: const EdgeInsets.all(40),
      height: 300,
      decoration: BoxDecoration(
        color: AppConstants.grey.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppConstants.grey.withOpacity(0.3)),
      ),
      child: const Center(
        child: Text(
          'AQUI HABRA UN CARRUSEL DE LO QUE ESTA APP CONTIENE EN FUNCIONES',
          style: TextStyle(
            fontSize: 14,
            color: AppConstants.grey,
            fontWeight: FontWeight.w500,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  // Widget para mostrar información de credenciales
  static Widget buildCredentialsInfo() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppConstants.blueTransparent,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppConstants.blueBorder),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Icon(Icons.info_outline, color: AppConstants.blue, size: 20),
              const SizedBox(width: 8),
              Text(
                'Credenciales de prueba:',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppConstants.blue,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Usuario: admin\nContraseña: 123456',
            style: TextStyle(
              color: AppConstants.blue,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  // Widget para mostrar el estado de validación con animación
  static Widget buildValidationStatus(String username, String password) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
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
      child: _buildValidationContent(username, password),
    );
  }

  static Widget _buildValidationContent(String username, String password) {
    if (username.isEmpty && password.isEmpty) {
      return const SizedBox.shrink();
    }

    if (username.isEmpty || password.isEmpty) {
      return Container(
        key: const ValueKey('empty_fields'),
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: AppConstants.primaryOrange.withOpacity(0.1),
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: AppConstants.primaryOrange.withOpacity(0.3)),
          boxShadow: [
            BoxShadow(
              color: AppConstants.primaryOrange.withOpacity(0.1),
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
              color: AppConstants.primaryOrange,
              size: 16,
            ),
            const SizedBox(width: 6),
            const Text(
              'Campos requeridos',
              style: TextStyle(
                color: AppConstants.primaryOrange,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      );
    }

    if (username == 'admin' && password == '123456') {
      return Container(
        key: const ValueKey('valid_credentials'),
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: AppConstants.green.withOpacity(0.1),
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: AppConstants.green.withOpacity(0.3)),
          boxShadow: [
            BoxShadow(
              color: AppConstants.green.withOpacity(0.1),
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
              color: AppConstants.green,
              size: 16,
            ),
            const SizedBox(width: 6),
            const Text(
              'Credenciales válidas',
              style: TextStyle(
                color: AppConstants.green,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      key: const ValueKey('invalid_credentials'),
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: AppConstants.red.withOpacity(0.1),
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: AppConstants.red.withOpacity(0.3)),
          boxShadow: [
            BoxShadow(
              color: AppConstants.red.withOpacity(0.1),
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
            color: AppConstants.red,
            size: 16,
          ),
          const SizedBox(width: 6),
          const Text(
            'Credenciales incorrectas',
            style: TextStyle(
              color: AppConstants.red,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
