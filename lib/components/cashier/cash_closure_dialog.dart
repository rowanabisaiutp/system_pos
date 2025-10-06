import 'package:flutter/material.dart';
import '../../constants/app_constants.dart';

class CashClosureDialog extends StatelessWidget {
  final double totalVenta;
  final double montoInicial;
  final int productosVendidos;
  final TextEditingController reporteController;

  const CashClosureDialog({
    super.key,
    required this.totalVenta,
    required this.montoInicial,
    required this.productosVendidos,
    required this.reporteController,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text(
        'Corte de Caja',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: AppConstants.primaryOrange,
        ),
      ),
      content: SizedBox(
        width: 400,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSalesSummary(),
            const SizedBox(height: 16),
            _buildReportField(),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancelar'),
        ),
        ElevatedButton(
          onPressed: () => _handleCashClosure(context),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppConstants.primaryOrange,
            foregroundColor: Colors.white,
          ),
          child: const Text('Confirmar Corte'),
        ),
      ],
    );
  }

  Widget _buildSalesSummary() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppConstants.primaryOrange.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppConstants.primaryOrange.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Resumen de Ventas',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 8),
          _buildSummaryRow('Total de Ventas:', '\$${totalVenta.toStringAsFixed(2)}'),
          const SizedBox(height: 4),
          _buildSummaryRow('Productos Vendidos:', '$productosVendidos'),
          const SizedBox(height: 4),
          _buildSummaryRow('Monto Inicial:', '\$${montoInicial.toStringAsFixed(2)}'),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label),
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: AppConstants.primaryOrange,
          ),
        ),
      ],
    );
  }

  Widget _buildReportField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Reporte del Día:',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: reporteController,
          maxLines: 3,
          decoration: InputDecoration(
            hintText: 'Escribe un breve reporte del día...',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: AppConstants.primaryOrange),
            ),
          ),
        ),
      ],
    );
  }

  void _handleCashClosure(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Corte de caja realizado. Reporte: ${reporteController.text}'),
        backgroundColor: Colors.green,
      ),
    );
    Navigator.of(context).pop();
    Navigator.of(context).pop(); // Regresar a la pantalla anterior
  }
}
