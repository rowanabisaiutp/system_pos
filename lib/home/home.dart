import 'package:flutter/material.dart';
import '../constants/app_constants.dart';
import '../utils/widgets/license_activation_widgets.dart';
import '../utils/ui_helpers.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final _licenseKeyController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: UIHelpers.buildTwoColumnLayout(
        leftWidget: UIHelpers.buildImageContainer(
          imagePath: AppConstants.posImagePath,
          padding: 20.0,
          backgroundColor: Colors.white,
        ),
        rightWidget: UIHelpers.buildFormContainer(
          child: Stack(
            children: [
              // Contenido principal sin cambios
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  LicenseActivationWidgets.buildFormHeader(),
                  // Contenedor unificado sin bordes redondos
                  Column(
                    children: [
                      LicenseActivationWidgets.buildActivationBox(),
                      LicenseActivationWidgets.buildLicenseInputField(
                        _licenseKeyController,
                        onValidationChanged: (isValid) {
                          // Solo actualizar el estado para mostrar el mensaje de validación
                          setState(() {});
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: AppConstants.licenseLinkSpacing),
                  LicenseActivationWidgets.buildLicenseRequestLink(() {
                    // Aquí puedes agregar la lógica para solicitar licencia
                  }),
                  const SizedBox(height: AppConstants.licenseFeatureSpacing),
                  LicenseActivationWidgets.buildFeatureCarousel(),
                ],
              ),
              // Mensaje de validación como overlay
              Positioned(
                top: 0,
                right: 0,
                child: LicenseActivationWidgets.buildValidationStatus(_licenseKeyController.text, context: context),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _licenseKeyController.dispose();
    super.dispose();
  }
}