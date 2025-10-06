import 'package:flutter/material.dart';
import '../../constants/app_constants.dart';

class SaleDialogs {
  static Widget buildFinishSaleDialog({
    required Function() onCancel,
    required Function() onFinalize,
  }) {
    return StatefulBuilder(
      builder: (context, setDialogState) {
        int _currentStep = 0;
        String _metodoPago = 'efectivo';
        double _descuento = 0.0;
        final _descuentoController = TextEditingController();
        final _clienteController = TextEditingController();
        final _efectivoController = TextEditingController();
        double _efectivoRecibido = 0.0;
        double _totalVenta = 11.20; // Valor por defecto, debería venir como parámetro

        return Stack(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              color: Colors.black.withOpacity(0.3),
            ),
            AnimatedPositioned(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              right: 0,
              top: 0,
              bottom: 0,
              child: Material(
                elevation: 8,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  bottomLeft: Radius.circular(16),
                ),
                child: Container(
                  width: 380,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(16),
                      bottomLeft: Radius.circular(16),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _buildHeader(setDialogState),
                        const SizedBox(height: 8),
                        _buildStepIndicator(_currentStep),
                        const SizedBox(height: 12),
                        Flexible(
                          child: SingleChildScrollView(
                            physics: const BouncingScrollPhysics(),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (_currentStep == 0) _buildPaymentStep(setDialogState, _metodoPago, _efectivoController, _efectivoRecibido, _totalVenta),
                                if (_currentStep == 1) _buildDetailsStep(setDialogState, _descuentoController, _clienteController, _descuento, _totalVenta),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        _buildNavigationButtons(_currentStep, setDialogState, onCancel, onFinalize),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  static Widget buildSaleSummaryDialog({
    required Function() onCancel,
    required Function() onConfirm,
    required List<Map<String, dynamic>> carrito,
    required double totalVenta,
  }) {
    return StatefulBuilder(
      builder: (context, setDialogState) {
        String _metodoPago = 'efectivo';
        String _cliente = 'Cliente General';
        double _descuento = 0.0;
        double _efectivoRecibido = totalVenta;

        return Stack(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              color: Colors.black.withOpacity(0.3),
            ),
            AnimatedPositioned(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              right: 0,
              top: 0,
              bottom: 0,
              child: Material(
                elevation: 8,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  bottomLeft: Radius.circular(16),
                ),
                child: Container(
                  width: 500,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(16),
                      bottomLeft: Radius.circular(16),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _buildSummaryHeader(setDialogState),
                        const SizedBox(height: 20),
                        Expanded(
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildSummarySection(
                                  'Información de la Venta',
                                  Icons.info,
                                  [
                                    _buildSummaryRow('Fecha', '${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}'),
                                    _buildSummaryRow('Hora', '${DateTime.now().hour}:${DateTime.now().minute.toString().padLeft(2, '0')}'),
                                    _buildSummaryRow('Cliente', _cliente),
                                    _buildSummaryRow('Método de Pago', _metodoPago.toUpperCase()),
                                  ],
                                ),
                                const SizedBox(height: 16),
                                _buildSummarySection(
                                  'Productos Vendidos',
                                  Icons.shopping_cart,
                                  carrito.map((item) => _buildProductRow(item)).toList(),
                                ),
                                const SizedBox(height: 16),
                                _buildSummarySection(
                                  'Resumen Financiero',
                                  Icons.attach_money,
                                  [
                                    _buildSummaryRow('Subtotal', '\$${totalVenta.toStringAsFixed(2)}'),
                                    _buildSummaryRow('Descuento', '-\$${_descuento.toStringAsFixed(2)}'),
                                    _buildSummaryRow('Total', '\$${(totalVenta - _descuento).toStringAsFixed(2)}', isTotal: true),
                                    if (_metodoPago == 'efectivo') ...[
                                      _buildSummaryRow('Efectivo Recibido', '\$${_efectivoRecibido.toStringAsFixed(2)}'),
                                      _buildSummaryRow('Cambio', '\$${(_efectivoRecibido - (totalVenta - _descuento)).toStringAsFixed(2)}', isChange: true),
                                    ],
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        _buildSummaryButtons(setDialogState, onCancel, onConfirm),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  static Widget buildReceiptDialog({
    required List<Map<String, dynamic>> carrito,
    required double totalVenta,
    required BuildContext context,
  }) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        width: 400,
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildReceiptHeader(context),
            const SizedBox(height: 20),
            _buildReceiptContent(carrito, totalVenta),
            const SizedBox(height: 20),
            _buildReceiptButtons(context),
          ],
        ),
      ),
    );
  }

  // Métodos auxiliares para construir las secciones
  static Widget _buildHeader(StateSetter setDialogState) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppConstants.primaryOrange.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(
            Icons.payment,
            color: AppConstants.primaryOrange,
            size: 20,
          ),
        ),
        const SizedBox(width: 12),
        const Text(
          'Finalizar Venta',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppConstants.primaryOrange,
          ),
        ),
        const Spacer(),
        IconButton(
          icon: const Icon(Icons.close, size: 20),
          onPressed: () {
            setDialogState(() {
              // _isVisible = false;
            });
            Future.delayed(const Duration(milliseconds: 300), () {
              Navigator.of(setDialogState as BuildContext).pop();
            });
          },
        ),
      ],
    );
  }

  static Widget _buildStepIndicator(int currentStep) {
    return Row(
      children: [
        _buildStepIndicatorItem(0, 'Pago', currentStep >= 0),
        Expanded(child: _buildStepLine(currentStep > 0)),
        _buildStepIndicatorItem(1, 'Detalles', currentStep >= 1),
      ],
    );
  }

  static Widget _buildStepIndicatorItem(int step, String label, bool isActive) {
    return Column(
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: isActive ? AppConstants.primaryOrange : Colors.grey[300],
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              '${step + 1}',
              style: TextStyle(
                color: isActive ? Colors.white : Colors.grey[600],
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            color: isActive ? AppConstants.primaryOrange : Colors.grey[600],
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }

  static Widget _buildStepLine(bool isActive) {
    return Container(
      height: 2,
      color: isActive ? AppConstants.primaryOrange : Colors.grey[300],
    );
  }

  static Widget _buildPaymentStep(StateSetter setDialogState, String metodoPago, TextEditingController efectivoController, double efectivoRecibido, double totalVenta) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.grey[50],
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey[300]!),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Total:', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
              Text(
                '\$${totalVenta.toStringAsFixed(2)}',
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: AppConstants.primaryOrange,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Método de Pago',
          style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            Expanded(
              child: _buildPaymentMethodCard(
                'Efectivo',
                Icons.money,
                metodoPago == 'efectivo',
                () => setDialogState(() => metodoPago = 'efectivo'),
              ),
            ),
            const SizedBox(width: 6),
            Expanded(
              child: _buildPaymentMethodCard(
                'Tarjeta',
                Icons.credit_card,
                metodoPago == 'tarjeta',
                () => setDialogState(() => metodoPago = 'tarjeta'),
              ),
            ),
            const SizedBox(width: 6),
            Expanded(
              child: _buildPaymentMethodCard(
                'Transferencia',
                Icons.account_balance,
                metodoPago == 'transferencia',
                () => setDialogState(() => metodoPago = 'transferencia'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        if (metodoPago == 'efectivo') ...[
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: efectivoController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Efectivo recibido',
                  prefixText: '\$ ',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                  prefixIcon: const Icon(Icons.money, size: 16),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  isDense: true,
                ),
                onChanged: (value) {
                  setDialogState(() {
                    efectivoRecibido = double.tryParse(value) ?? 0.0;
                  });
                },
              ),
              if (efectivoRecibido > 0 && efectivoRecibido >= totalVenta) ...[
                const SizedBox(height: 6),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.green[50],
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: Colors.green[300]!),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.check_circle, color: Colors.green, size: 14),
                      const SizedBox(width: 4),
                      Text(
                        'Cambio: \$${(efectivoRecibido - totalVenta).toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ],
      ],
    );
  }

  static Widget _buildDetailsStep(StateSetter setDialogState, TextEditingController descuentoController, TextEditingController clienteController, double descuento, double totalVenta) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          'Cliente (Opcional)',
          style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        TextField(
          controller: clienteController,
          decoration: InputDecoration(
            hintText: 'Nombre del cliente',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            prefixIcon: const Icon(Icons.person, size: 16),
            contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            isDense: true,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Descuento',
          style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: descuentoController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Monto',
                prefixText: '\$ ',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                prefixIcon: const Icon(Icons.discount, size: 16),
                contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                isDense: true,
              ),
              onChanged: (value) {
                setDialogState(() {
                  descuento = double.tryParse(value) ?? 0.0;
                });
              },
            ),
            const SizedBox(height: 6),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  setDialogState(() {
                    descuento = totalVenta * 0.1;
                    descuentoController.text = descuento.toStringAsFixed(2);
                  });
                },
                icon: const Icon(Icons.percent, size: 14),
                label: const Text('Aplicar 10% de descuento', style: TextStyle(fontSize: 11)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue[50],
                  foregroundColor: Colors.blue[700],
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                ),
              ),
            ),
          ],
        ),
        if (descuento > 0) ...[
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Colors.orange[50],
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: Colors.orange[300]!),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Total con descuento:', style: TextStyle(fontSize: 11)),
                Text(
                  '\$${(totalVenta - descuento).toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: AppConstants.primaryOrange,
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  static Widget _buildPaymentMethodCard(String title, IconData icon, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isSelected ? AppConstants.primaryOrange.withOpacity(0.1) : Colors.grey[50],
          borderRadius: BorderRadius.circular(6),
          border: Border.all(
            color: isSelected ? AppConstants.primaryOrange : Colors.grey[300]!,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isSelected ? AppConstants.primaryOrange : Colors.grey[600],
              size: 18,
            ),
            const SizedBox(height: 2),
            Text(
              title,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: isSelected ? AppConstants.primaryOrange : Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _buildNavigationButtons(int currentStep, StateSetter setDialogState, Function() onCancel, Function() onFinalize) {
    return Row(
      children: [
        if (currentStep > 0)
          Expanded(
            child: TextButton(
              onPressed: () => setDialogState(() => currentStep--),
              child: const Text('Anterior'),
            ),
          ),
        if (currentStep > 0) const SizedBox(width: 12),
        Expanded(
          child: TextButton(
            onPressed: onCancel,
            child: const Text('Cancelar'),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: ElevatedButton(
            onPressed: onFinalize,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              foregroundColor: Colors.white,
            ),
            child: const Text('Finalizar Venta'),
          ),
        ),
      ],
    );
  }

  static Widget _buildSummaryHeader(StateSetter setDialogState) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppConstants.primaryOrange.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(
            Icons.receipt_long,
            color: AppConstants.primaryOrange,
            size: 24,
          ),
        ),
        const SizedBox(width: 12),
        const Text(
          'Resumen de Venta',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppConstants.primaryOrange,
          ),
        ),
        const Spacer(),
        IconButton(
          onPressed: () {
            setDialogState(() {
              // _isVisible = false;
            });
            Future.delayed(const Duration(milliseconds: 300), () {
              Navigator.of(setDialogState as BuildContext).pop();
            });
          },
          icon: const Icon(Icons.close, size: 20),
        ),
      ],
    );
  }

  static Widget _buildSummarySection(String title, IconData icon, List<Widget> children) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: AppConstants.primaryOrange, size: 20),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppConstants.primaryOrange,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...children,
        ],
      ),
    );
  }

  static Widget _buildSummaryRow(String label, String value, {bool isTotal = false, bool isChange = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              color: isTotal ? AppConstants.primaryOrange : Colors.black87,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: isTotal ? 16 : 14,
              fontWeight: FontWeight.bold,
              color: isChange ? Colors.green : (isTotal ? AppConstants.primaryOrange : Colors.black87),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _buildProductRow(Map<String, dynamic> item) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(
              item['producto'],
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
          ),
          Expanded(
            flex: 1,
            child: Text(
              'x${item['cantidad']}',
              style: const TextStyle(fontSize: 14),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              '\$${item['subtotal'].toStringAsFixed(2)}',
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }

  static Widget _buildSummaryButtons(StateSetter setDialogState, Function() onCancel, Function() onConfirm) {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: onCancel,
            icon: const Icon(Icons.cancel),
            label: const Text('Cancelar'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.grey[600],
              foregroundColor: Colors.white,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: ElevatedButton.icon(
            onPressed: onConfirm,
            icon: const Icon(Icons.check),
            label: const Text('Confirmar Venta'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppConstants.primaryOrange,
              foregroundColor: Colors.white,
            ),
          ),
        ),
      ],
    );
  }

  static Widget _buildReceiptHeader(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppConstants.primaryOrange.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(
            Icons.receipt,
            color: AppConstants.primaryOrange,
            size: 24,
          ),
        ),
        const SizedBox(width: 12),
        const Text(
          'Recibo de Venta',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppConstants.primaryOrange,
          ),
        ),
        const Spacer(),
        IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.close),
        ),
      ],
    );
  }

  static Widget _buildReceiptContent(List<Map<String, dynamic>> carrito, double totalVenta) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Column(
        children: [
          const Text(
            'Sistema POS',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            'Fecha: ${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}',
            style: const TextStyle(fontSize: 12),
          ),
          Text(
            'Hora: ${DateTime.now().hour}:${DateTime.now().minute.toString().padLeft(2, '0')}',
            style: const TextStyle(fontSize: 12),
          ),
          const Divider(),
          ...carrito.map((item) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 2),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    '${item['producto']} x${item['cantidad']}',
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
                Text(
                  '\$${item['subtotal'].toStringAsFixed(2)}',
                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          )).toList(),
          const Divider(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'TOTAL:',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '\$${totalVenta.toStringAsFixed(2)}',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppConstants.primaryOrange,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  static Widget _buildReceiptButtons(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: () {
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Recibo enviado a impresora'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            icon: const Icon(Icons.print),
            label: const Text('Imprimir'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: ElevatedButton.icon(
            onPressed: () {
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Recibo guardado'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            icon: const Icon(Icons.save),
            label: const Text('Guardar'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppConstants.primaryOrange,
              foregroundColor: Colors.white,
            ),
          ),
        ),
      ],
    );
  }
}
