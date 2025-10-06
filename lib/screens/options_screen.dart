import 'package:flutter/material.dart';
import '../constants/app_constants.dart';
import 'cajero_screen.dart';

class OptionsScreen extends StatelessWidget {
  const OptionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.primaryOrange,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header con información del sistema
            _buildHeader(),
            const SizedBox(height: 32),
            
            // Opciones principales
            Expanded(
              child: Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      width: 160,
                      height: 200,
                      child: _buildOptionCard(
                        context: context,
                        title: 'Cajero',
                        subtitle: 'Acceso al punto de venta',
                        icon: Icons.point_of_sale,
                        color: AppConstants.primaryOrange,
                        onTap: () => _navigateToCajero(context),
                      ),
                    ),
                    const SizedBox(width: 12),
                    SizedBox(
                      width: 160,
                      height: 200,
                      child: _buildOptionCard(
                        context: context,
                        title: 'Configuración',
                        subtitle: 'Configurar sistema y licencias',
                        icon: Icons.settings,
                        color: Colors.blue[600]!,
                        onTap: () => _navigateToConfiguracion(context),
                      ),
                    ),
                    const SizedBox(width: 12),
                    SizedBox(
                      width: 160,
                      height: 200,
                      child: _buildOptionCard(
                        context: context,
                        title: 'Inventario',
                        subtitle: 'Gestionar productos y stock',
                        icon: Icons.inventory_2,
                        color: Colors.green[600]!,
                        onTap: () => _navigateToInventario(context),
                      ),
                    ),
                    const SizedBox(width: 12),
                    SizedBox(
                      width: 160,
                      height: 200,
                      child: _buildOptionCard(
                        context: context,
                        title: 'Ventas',
                        subtitle: 'Ver historial de ventas',
                        icon: Icons.receipt_long,
                        color: Colors.purple[600]!,
                        onTap: () => _navigateToVentas(context),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppConstants.primaryOrange,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  AppConstants.plantIcon,
                  color: Colors.white,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                AppConstants.appName,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppConstants.black87,
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'admin',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppConstants.black87,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'Licencia activa',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOptionCard({
    required BuildContext context,
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: AppConstants.black87,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Icon(
                icon,
                color: AppConstants.grey,
                size: 56,
              ),
            ],
          ),
        ),
      ),
    );
  }


  void _navigateToCajero(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const CajeroScreen(),
      ),
    );
  }

  void _navigateToConfiguracion(BuildContext context) {
    // TODO: Implementar navegación al módulo de configuración
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Módulo de Configuración - En desarrollo'),
        backgroundColor: Colors.blue,
      ),
    );
  }

  void _navigateToInventario(BuildContext context) {
    // TODO: Implementar navegación al módulo de inventario
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Módulo de Inventario - En desarrollo'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _navigateToVentas(BuildContext context) {
    // TODO: Implementar navegación al módulo de ventas
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Módulo de Ventas - En desarrollo'),
        backgroundColor: Colors.purple,
      ),
    );
  }
}
