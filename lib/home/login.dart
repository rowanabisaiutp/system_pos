import 'package:flutter/material.dart';
import '../utils/widgets/login_widgets.dart';
import '../utils/validation_utils.dart';
import '../screens/options_screen.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  void _login() async {
    if (_usernameController.text.isEmpty || _passwordController.text.isEmpty) {
      setState(() {});
      return;
    }

    setState(() {
      _isLoading = true;
    });

    // Validar credenciales
    bool isValidLogin = _validateCredentials(
      _usernameController.text.trim(),
      _passwordController.text.trim(),
    );

    // Simular tiempo de validación
    await Future.delayed(const Duration(seconds: 1));

    setState(() {
      _isLoading = false;
    });

    if (mounted) {
      if (isValidLogin) {
        // Navegar a la pantalla de opciones
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => const OptionsScreen(),
          ),
        );
      } else {
        // Mostrar error de credenciales
        ValidationUtils.showErrorSnackBar(
          context,
          'Credenciales incorrectas. Intenta nuevamente.',
        );
      }
    }
  }

  bool _validateCredentials(String username, String password) {
    // Credenciales válidas: admin/123456
    return username == 'admin' && password == '123456';
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(48),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Sección del carrusel (izquierda)
              Container(
                width: 400,
                child: Padding(
                  padding: const EdgeInsets.only(right: 24, top: 120),
                  child: LoginWidgets.buildCarouselSection(),
                ),
              ),
              
              // Formulario de login (derecha)
              Container(
                width: 400,
                child: Stack(
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Logo y título
                        LoginWidgets.buildHeader(),
                        const SizedBox(height: 48),
                        
                        // Formulario de login
                        LoginWidgets.buildLoginForm(
                          usernameController: _usernameController,
                          passwordController: _passwordController,
                          onLogin: _login,
                          isLoading: _isLoading,
                          onTextChanged: () {
                            setState(() {});
                          },
                        ),
                      ],
                    ),
                    // Mensaje de validación como overlay
                    Positioned(
                      top: 0,
                      right: 0,
                      child: LoginWidgets.buildValidationStatus(
                        _usernameController.text, 
                        _passwordController.text
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
