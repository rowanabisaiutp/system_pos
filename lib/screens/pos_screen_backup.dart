import 'package:flutter/material.dart';
import '../constants/app_constants.dart';

class PosScreen extends StatefulWidget {
  final double montoInicial;
  
  const PosScreen({
    super.key,
    required this.montoInicial,
  });

  @override
  State<PosScreen> createState() => _PosScreenState();
}

class _PosScreenState extends State<PosScreen> {
  final List<Map<String, dynamic>> _carrito = [];
  final _productoController = TextEditingController();
  final _precioController = TextEditingController();
  final _cantidadController = TextEditingController();
  
  double _totalVenta = 0.0;
  double _efectivoRecibido = 0.0;
  final _efectivoController = TextEditingController();
  bool _mostrarBotonesFlotantes = false;
  final _reporteController = TextEditingController();
  String _filtroCategoria = 'Todos';

  @override
  void initState() {
    super.initState();
    _cantidadController.text = '1';
    
    // Agregar productos de prueba al carrito
    _carrito.add({
      'producto': 'Nestle Cacao',
      'precio': 3.50,
      'cantidad': 2,
      'subtotal': 7.00,
      'categoria': 'Bebidas',
      'marcado': false,
      'eliminado': false,
    });
    _carrito.add({
      'producto': 'Nesquik',
      'precio': 4.20,
      'cantidad': 1,
      'subtotal': 4.20,
      'categoria': 'Bebidas',
      'marcado': false,
      'eliminado': false,
    });
    _totalVenta = 11.20;
  }

  @override
  void dispose() {
    _productoController.dispose();
    _precioController.dispose();
    _cantidadController.dispose();
    _efectivoController.dispose();
    _reporteController.dispose();
    super.dispose();
  }

  void _agregarProducto() {
    if (_productoController.text.isEmpty || _precioController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Por favor completa todos los campos'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final producto = _productoController.text.trim();
    final precio = double.tryParse(_precioController.text) ?? 0.0;
    final cantidad = int.tryParse(_cantidadController.text) ?? 1;

    setState(() {
      _carrito.add({
        'producto': producto,
        'precio': precio,
        'cantidad': cantidad,
        'subtotal': precio * cantidad,
        'categoria': 'General',
        'marcado': false,
        'eliminado': false,
      });
      _totalVenta += precio * cantidad;
    });

    _productoController.clear();
    _precioController.clear();
    _cantidadController.text = '1';
  }

  void _eliminarProducto(int index) {
    setState(() {
      _totalVenta -= _carrito[index]['subtotal'];
      _carrito.removeAt(index);
    });
  }

  void _eliminarProductosSeleccionados() {
    setState(() {
      // Marcar productos seleccionados como eliminados (rojo con letras blancas)
      for (int i = 0; i < _carrito.length; i++) {
        if (_carrito[i]['marcado'] == true) {
          _carrito[i]['eliminado'] = true;
          _carrito[i]['marcado'] = false; // Desmarcar después de eliminar
        }
      }
      
      // Ocultar botones después de la acción
      _mostrarBotonesFlotantes = false;
      
      // Mostrar mensaje de confirmación
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Productos marcados para eliminación'),
          backgroundColor: Colors.orange,
        ),
      );
    });
  }

  void _cancelarVenta() {
    setState(() {
      _carrito.clear();
      _totalVenta = 0.0;
      _mostrarBotonesFlotantes = false;
      
      // Mostrar mensaje de confirmación
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Venta cancelada'),
          backgroundColor: Colors.orange,
        ),
      );
    });
  }

  void _limpiarCarrito() {
    setState(() {
      _carrito.clear();
      _totalVenta = 0.0;
      _efectivoRecibido = 0.0;
      _efectivoController.clear();
    });
  }

  void _finalizarVenta() {
    if (_carrito.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('El carrito está vacío'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => _buildFinishSaleDialog(),
    );
  }

  Widget _buildFinishSaleDialog() {
    return StatefulBuilder(
      builder: (context, setDialogState) {
        int _currentStep = 0;
        String _metodoPago = 'efectivo';
        double _descuento = 0.0;
        bool _isVisible = true;
        final _descuentoController = TextEditingController();
        final _clienteController = TextEditingController();
        
        // El dialog inicia visible
        
        return Stack(
          children: [
            // Fondo semi-transparente con animación
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              color: _isVisible ? Colors.black.withOpacity(0.3) : Colors.transparent,
            ),
            // Dialog posicionado a la derecha con animación
            AnimatedPositioned(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              right: _isVisible ? 0 : -380,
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
                      // Header con indicador de progreso
                      Row(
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
                            onPressed: () {
                              setDialogState(() {
                                _isVisible = false;
                              });
                              Future.delayed(const Duration(milliseconds: 300), () {
                                Navigator.of(context).pop();
                              });
                            },
                            icon: const Icon(Icons.close, size: 20),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      
                      // Indicador de pasos
                      Row(
                        children: [
                          _buildStepIndicator(0, 'Pago', _currentStep >= 0),
                          Expanded(child: _buildStepLine(_currentStep > 0)),
                          _buildStepIndicator(1, 'Detalles', _currentStep >= 1),
                        ],
                      ),
                      const SizedBox(height: 12),
                      
                      // Contenido del paso actual
                      Flexible(
                        child: SingleChildScrollView(
                          physics: const BouncingScrollPhysics(),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (_currentStep == 0) _buildPaymentStep(setDialogState, _metodoPago, _efectivoController),
                              if (_currentStep == 1) _buildDetailsStep(setDialogState, _descuentoController, _clienteController, _descuento),
                            ],
                          ),
                        ),
                      ),
                      
                      const SizedBox(height: 12),
                      
                      // Botones de navegación
                      Row(
                        children: [
                          if (_currentStep > 0)
                            Expanded(
                              child: TextButton(
                                onPressed: () => setDialogState(() => _currentStep--),
                                child: const Text('Anterior'),
                              ),
                            ),
                          if (_currentStep > 0) const SizedBox(width: 12),
                          Expanded(
                            child: TextButton(
                              onPressed: () {
                                setDialogState(() {
                                  _isVisible = false;
                                });
                                Future.delayed(const Duration(milliseconds: 300), () {
                                  Navigator.of(context).pop();
                                });
                              },
                              child: const Text('Cancelar'),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                setDialogState(() {
                                  _isVisible = false;
                                });
                                Future.delayed(const Duration(milliseconds: 300), () {
                                  Navigator.of(context).pop();
                                  _mostrarResumenVenta();
                                });
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green,
                                foregroundColor: Colors.white,
                              ),
                              child: const Text('Finalizar Venta'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
        )],
        );
      },
    );
  }

  Widget _buildStepIndicator(int step, String label, bool isActive) {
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

  Widget _buildStepLine(bool isActive) {
    return Container(
      height: 2,
      color: isActive ? AppConstants.primaryOrange : Colors.grey[300],
    );
  }

  Widget _buildPaymentStep(StateSetter setDialogState, String metodoPago, TextEditingController efectivoController) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Resumen de la venta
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
                '\$${_totalVenta.toStringAsFixed(2)}',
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
        
        // Método de pago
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
        
        // Efectivo recibido (solo si es pago en efectivo)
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
                  _efectivoRecibido = double.tryParse(value) ?? 0.0;
                });
              },
            ),
              if (_efectivoRecibido > 0 && _efectivoRecibido >= _totalVenta) ...[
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
                  'Cambio: \$${(_efectivoRecibido - _totalVenta).toStringAsFixed(2)}',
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

  Widget _buildDetailsStep(StateSetter setDialogState, TextEditingController descuentoController, TextEditingController clienteController, double descuento) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Cliente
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
        
        // Descuento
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
                    descuento = _totalVenta * 0.1;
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
                  '\$${(_totalVenta - descuento).toStringAsFixed(2)}',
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

  Widget _buildPaymentMethodCard(String title, IconData icon, bool isSelected, VoidCallback onTap) {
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

  void _confirmarVenta() {
    Navigator.of(context).pop();
    _mostrarResumenVenta();
  }

  void _mostrarResumenVenta() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => _buildSaleSummaryDialog(),
    );
  }

  Widget _buildSaleSummaryDialog() {
    return StatefulBuilder(
      builder: (context, setDialogState) {
        bool _isVisible = true;
        String _metodoPago = 'efectivo';
        String _cliente = 'Cliente General';
        double _descuento = 0.0;
        double _efectivoRecibido = _totalVenta;
        
        return Stack(
          children: [
            // Fondo semi-transparente con animación
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              color: _isVisible ? Colors.black.withOpacity(0.3) : Colors.transparent,
            ),
            // Dialog posicionado a la derecha con animación
            AnimatedPositioned(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              right: _isVisible ? 0 : -500,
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
                        // Header
                        Row(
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
                                  _isVisible = false;
                                });
                                Future.delayed(const Duration(milliseconds: 300), () {
                                  Navigator.of(context).pop();
                                });
                              },
                              icon: const Icon(Icons.close, size: 20),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        
                        // Contenido del resumen
                        Expanded(
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Información de la venta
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
                                
                                // Productos vendidos
                                _buildSummarySection(
                                  'Productos Vendidos',
                                  Icons.shopping_cart,
                                  _carrito.map((item) => _buildProductRow(item)).toList(),
                                ),
                                const SizedBox(height: 16),
                                
                                // Resumen financiero
                                _buildSummarySection(
                                  'Resumen Financiero',
                                  Icons.attach_money,
                                  [
                                    _buildSummaryRow('Subtotal', '\$${_totalVenta.toStringAsFixed(2)}'),
                                    _buildSummaryRow('Descuento', '-\$${_descuento.toStringAsFixed(2)}'),
                                    _buildSummaryRow('Total', '\$${(_totalVenta - _descuento).toStringAsFixed(2)}', isTotal: true),
                                    if (_metodoPago == 'efectivo') ...[
                                      _buildSummaryRow('Efectivo Recibido', '\$${_efectivoRecibido.toStringAsFixed(2)}'),
                                      _buildSummaryRow('Cambio', '\$${(_efectivoRecibido - (_totalVenta - _descuento)).toStringAsFixed(2)}', isChange: true),
                                    ],
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        
                        const SizedBox(height: 20),
                        
                        // Botones de acción
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: () {
                                  setDialogState(() {
                                    _isVisible = false;
                                  });
                                  Future.delayed(const Duration(milliseconds: 300), () {
                                    Navigator.of(context).pop();
                                  });
                                },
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
                                onPressed: () {
                                  setDialogState(() {
                                    _isVisible = false;
                                  });
                                  Future.delayed(const Duration(milliseconds: 300), () {
                                    Navigator.of(context).pop();
                                    _finalizarVentaCompleta();
                                  });
                                },
                                icon: const Icon(Icons.check),
                                label: const Text('Confirmar Venta'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppConstants.primaryOrange,
                                  foregroundColor: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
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

  Widget _buildSummarySection(String title, IconData icon, List<Widget> children) {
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

  Widget _buildSummaryRow(String label, String value, {bool isTotal = false, bool isChange = false}) {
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

  Widget _buildProductRow(Map<String, dynamic> item) {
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

  void _finalizarVentaCompleta() {
    // Aquí se procesaría la venta real
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Venta completada por \$${_totalVenta.toStringAsFixed(2)}'),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 3),
      ),
    );
    _mostrarRecibo();
    _limpiarCarrito();
  }

  void _mostrarRecibo() {
    showDialog(
      context: context,
      builder: (context) => _buildReceiptDialog(),
    );
  }

  Widget _buildReceiptDialog() {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        width: 400,
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header del recibo
            Row(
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
            ),
            const SizedBox(height: 20),
            
            // Contenido del recibo
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey[300]!),
              ),
              child: Column(
                children: [
                  // Información de la tienda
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
                  
                  // Lista de productos
                  ..._carrito.map((item) => Padding(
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
                  
                  // Total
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
                        '\$${_totalVenta.toStringAsFixed(2)}',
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
            ),
            const SizedBox(height: 20),
            
            // Botones de acción
            Row(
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
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> stackChildren = [
      Scaffold(
        backgroundColor: AppConstants.primaryOrange,
        appBar: AppBar(
          title: const Text('Punto de Venta'),
          backgroundColor: AppConstants.primaryOrange,
          foregroundColor: Colors.white,
          elevation: 0,
          actions: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              margin: const EdgeInsets.only(right: 16),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                'Caja: \$${widget.montoInicial.toStringAsFixed(2)}',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),
          ],
        ),
        drawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              DrawerHeader(
                decoration: const BoxDecoration(
                  color: AppConstants.primaryOrange,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    const Text(
                      'Sistema POS',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Usuario: admin',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.8),
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
              ListTile(
                leading: const Icon(Icons.logout, color: Colors.red),
                title: const Text('Corte de Caja'),
                onTap: () {
                  Navigator.pop(context);
                  _mostrarDialogoCorteCaja(context);
                },
              ),
            ],
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Panel izquierdo - Productos escaneados
              Expanded(
                flex: 2,
                child: _buildPanelEscaneados(),
              ),
              const SizedBox(width: 16),
              // Panel central - Productos más vendidos
              Expanded(
                flex: 1,
                child: _buildPanelProductos(),
              ),
              const SizedBox(width: 16),
              // Panel derecho - Botones de acción
              Expanded(
                flex: 1,
                child: _buildPanelBotones(),
              ),
            ],
          ),
        ),
      ),
    ];
    
    // Agregar botones flotantes si hay productos seleccionados
    if (_mostrarBotonesFlotantes) {
      stackChildren.add(
              Positioned(
                bottom: 20,
                left: 80, // Movido más hacia la derecha
                right: MediaQuery.of(context).size.width * 2 / 3 - 32, // Ajustado para mantener en panel izquierdo
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                // Botón Eliminar
                ElevatedButton.icon(
                  onPressed: _eliminarProductosSeleccionados,
                  icon: const Icon(Icons.delete, color: Colors.white),
                  label: const Text(
                    'Eliminar',
                    style: TextStyle(color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
                const SizedBox(width: 20), // Espaciado entre botones
                // Botón Cancelar Venta
                ElevatedButton.icon(
                  onPressed: _cancelarVenta,
                  icon: const Icon(Icons.cancel, color: Colors.white),
                  label: const Text(
                    'Cancelar Venta',
                    style: TextStyle(color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ],
              ),
            ],
          ),
        ),
      );
    }
    
    return Stack(
      children: stackChildren,
    );
  }

  Widget _buildPanelBotones() {
    return Column(
      children: [
        // Botón de escáner
        Container(
          width: double.infinity,
          height: 80,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.shopping_cart,
                size: 36,
                color: AppConstants.primaryOrange,
              ),
              const SizedBox(width: 12),
              Text(
                '7',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: AppConstants.primaryOrange,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        
        // Card de producto escaneado
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.image,
                  color: Colors.grey,
                  size: 40,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _productoController.text.isEmpty ? 'COCO' : _productoController.text,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Categoría: Bebidas',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Precio: \$${_precioController.text.isEmpty ? '2.50' : _precioController.text}',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: AppConstants.primaryOrange,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        
        // Input de búsqueda
        TextField(
          decoration: InputDecoration(
            hintText: 'Buscar producto',
            hintStyle: TextStyle(
              color: Colors.grey[600],
              fontSize: 14,
            ),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            prefixIcon: Icon(
              Icons.search,
              color: Colors.grey[600],
              size: 20,
            ),
          ),
          style: TextStyle(
            color: Colors.grey[800],
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 12),
        
        // Botón Agregar
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: _agregarProducto,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: AppConstants.primaryOrange,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text(
              'Agregar',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        
        // Cuadro de Anuncios de Patrocinios
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            children: [
              const Text(
                'Patrocinadores',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: AppConstants.black87,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                height: 80,
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey[300]!),
                ),
                child: const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.campaign,
                        size: 24,
                        color: Colors.grey,
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Anuncio de Patrocinador',
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.grey,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        
        const Spacer(),
        
        // Sección de Finalizar Venta
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppConstants.primaryOrange,
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Total:',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '\$${_totalVenta.toStringAsFixed(2)}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _totalVenta > 0 ? _finalizarVenta : null,
                  icon: const Icon(
                    Icons.payment,
                    size: 32,
                    color: AppConstants.primaryOrange,
                  ),
                  label: const Text(
                    'Pay',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      color: AppConstants.primaryOrange,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPanelProductos() {
    final productos = [
      {'nombre': 'Nestle Cacao', 'precio': 3.50, 'imagen': Icons.coffee, 'stock': 45, 'vendidos': 120, 'estado': 'normal', 'categoria': 'Bebidas'},
      {'nombre': 'Nesquik', 'precio': 4.20, 'imagen': Icons.local_drink, 'stock': 8, 'vendidos': 95, 'estado': 'bajo', 'categoria': 'Bebidas'},
      {'nombre': 'Nescafe', 'precio': 5.80, 'imagen': Icons.coffee, 'stock': 0, 'vendidos': 150, 'estado': 'agotado', 'categoria': 'Bebidas'},
      {'nombre': 'Aceite de Coco', 'precio': 8.90, 'imagen': Icons.opacity, 'stock': 32, 'vendidos': 80, 'estado': 'normal', 'categoria': 'Aceites'},
      {'nombre': 'Almendras', 'precio': 12.50, 'imagen': Icons.eco, 'stock': 15, 'vendidos': 200, 'estado': 'bajo', 'categoria': 'Frutos Secos'},
      {'nombre': 'Semillas de Calabaza', 'precio': 6.75, 'imagen': Icons.grass, 'stock': 28, 'vendidos': 65, 'estado': 'normal', 'categoria': 'Frutos Secos'},
      {'nombre': 'Avena', 'precio': 4.50, 'imagen': Icons.grain, 'stock': 50, 'vendidos': 180, 'estado': 'normal', 'categoria': 'Cereales'},
      {'nombre': 'Miel Natural', 'precio': 15.00, 'imagen': Icons.water_drop, 'stock': 12, 'vendidos': 90, 'estado': 'bajo', 'categoria': 'Endulzantes'},
      {'nombre': 'Quinoa', 'precio': 18.75, 'imagen': Icons.eco, 'stock': 25, 'vendidos': 75, 'estado': 'normal', 'categoria': 'Cereales'},
      {'nombre': 'Chia', 'precio': 9.25, 'imagen': Icons.circle, 'stock': 35, 'vendidos': 110, 'estado': 'normal', 'categoria': 'Superalimentos'},
      {'nombre': 'Cacao en Polvo', 'precio': 12.00, 'imagen': Icons.coffee, 'stock': 20, 'vendidos': 85, 'estado': 'normal', 'categoria': 'Bebidas'},
      {'nombre': 'Aceite de Oliva', 'precio': 22.50, 'imagen': Icons.opacity, 'stock': 8, 'vendidos': 45, 'estado': 'bajo', 'categoria': 'Aceites'},
    ];

    // Estadísticas de inventario
    final enVenta = productos.where((p) => p['estado'] == 'normal').length;
    final agotados = productos.where((p) => p['estado'] == 'agotado').length;
    final bajos = productos.where((p) => p['estado'] == 'bajo').length;
    final masVendidos = productos.where((p) => p['vendidos'] as int > 100).length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Ecoweek',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    '40% OFF',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 8,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Icon(Icons.eco, color: Colors.white, size: 20),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.yellow,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Productos',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Icon(Icons.cake, color: Colors.white, size: 20),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
        ),
        const SizedBox(height: 12),
        
        // Sección de estadísticas de inventario (más pequeña)
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 5,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      _filtroCategoria = 'En Venta';
                    });
                  },
                  child: _buildStatCard('En Venta', enVenta.toString(), Colors.green, Icons.store, _filtroCategoria == 'En Venta'),
                ),
              ),
              const SizedBox(width: 4),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      _filtroCategoria = 'Bajos';
                    });
                  },
                  child: _buildStatCard('Bajos', bajos.toString(), Colors.orange, Icons.warning, _filtroCategoria == 'Bajos'),
                ),
              ),
              const SizedBox(width: 4),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      _filtroCategoria = 'Agotados';
                    });
                  },
                  child: _buildStatCard('Agotados', agotados.toString(), Colors.red, Icons.error, _filtroCategoria == 'Agotados'),
                ),
              ),
              const SizedBox(width: 4),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      _filtroCategoria = 'Más Vendidos';
                    });
                  },
                  child: _buildStatCard('Más Vendidos', masVendidos.toString(), Colors.blue, Icons.trending_up, _filtroCategoria == 'Más Vendidos'),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        
        // Botón para limpiar filtro
        if (_filtroCategoria != 'Todos')
          Container(
            width: double.infinity,
            child: TextButton.icon(
              onPressed: () {
                setState(() {
                  _filtroCategoria = 'Todos';
                });
              },
              icon: const Icon(Icons.clear, size: 16),
              label: const Text('Limpiar Filtro'),
              style: TextButton.styleFrom(
                foregroundColor: AppConstants.primaryOrange,
                padding: const EdgeInsets.symmetric(vertical: 8),
              ),
            ),
          ),
        
        const SizedBox(height: 12),
        
        // Grid de productos
        Expanded(
          child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              childAspectRatio: 0.8,
              crossAxisSpacing: 6,
              mainAxisSpacing: 6,
            ),
            itemCount: _getProductosFiltrados(productos).length,
            itemBuilder: (context, index) {
              final productosFiltrados = _getProductosFiltrados(productos);
              final producto = productosFiltrados[index];
              return GestureDetector(
                onTap: () {
                  _agregarProductoFiltrado(producto);
                },
                child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 5,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Expanded(
                      child: Container(
                        margin: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: _getEstadoColor(producto['estado'] as String),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Stack(
                          children: [
                            Icon(
                              producto['imagen'] as IconData,
                              size: 40,
                              color: Colors.white,
                            ),
                            if ((producto['vendidos'] as int) > 100)
                              Positioned(
                                top: 2,
                                right: 2,
                                child: Container(
                                  padding: const EdgeInsets.all(2),
                                  decoration: const BoxDecoration(
                                    color: Colors.blue,
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.star,
                                    color: Colors.white,
                                    size: 12,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8),
                      child: Column(
                        children: [
                          Text(
                            producto['nombre'] as String,
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '\$${producto['precio'].toString()}',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: AppConstants.primaryOrange,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Stock: ${producto['stock']}',
                            style: TextStyle(
                              fontSize: 8,
                              color: _getEstadoColor(producto['estado'] as String),
                              fontWeight: FontWeight.bold,
                            ),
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
      ],
    );
  }

  Widget _buildPanelEscaneados() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
                const Text(
                  'Productos Escaneados',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
          const SizedBox(height: 16),
          
          // Tabla de productos escaneados
                Expanded(
                  child: _carrito.isEmpty
                      ? const Center(
                          child: Text(
                            'No hay productos escaneados',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey,
                            ),
                          ),
                        )
                      : Column(
                          children: [
                            // Header de la tabla de productos escaneados
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                              decoration: BoxDecoration(
                                color: AppConstants.primaryOrange.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Row(
                                children: [
                                  Expanded(
                                    flex: 1,
                                    child: Text(
                                      '✓',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  Expanded(
                                    flex: 2,
                                    child: Text(
                                      'Producto',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 1,
                                    child: Text(
                                      'Precio',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 1,
                                    child: Text(
                                      'Categoría',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 1,
                                    child: Text(
                                      'Cant.',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 1,
                                    child: Text(
                                      'Total',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 8),
                            // Tabla de productos escaneados
                            Expanded(
                              child: ListView.builder(
                                itemCount: _carrito.length,
                                itemBuilder: (context, index) {
                                  final item = _carrito[index];
                                  final isEliminado = item['eliminado'] == true;
                                  return Container(
                                    margin: const EdgeInsets.only(bottom: 4),
                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                    decoration: BoxDecoration(
                                      color: isEliminado ? Colors.red : Colors.grey[50],
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(color: Colors.grey[300]!),
                                    ),
                                    child: Row(
                                      children: [
                                        // Checkbox
                                        Expanded(
                                          flex: 1,
                                          child: Center(
                                            child: Checkbox(
                                              value: item['marcado'] ?? false,
                                              onChanged: isEliminado ? null : (value) {
                                                setState(() {
                                                  _carrito[index]['marcado'] = value ?? false;
                                                  // Mostrar botones cuando se marque un producto escaneado
                                                  _mostrarBotonesFlotantes = value ?? false;
                                                });
                                              },
                                              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                              visualDensity: VisualDensity.compact,
                                            ),
                                          ),
                                        ),
                                        // Nombre del producto
                                        Expanded(
                                          flex: 2,
                                          child: Text(
                                            item['producto'],
                                            style: TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.w500,
                                              color: isEliminado ? Colors.white : Colors.black,
                                            ),
                                          ),
                                        ),
                                        // Precio
                                        Expanded(
                                          flex: 1,
                                          child: Text(
                                            '\$${item['precio'].toStringAsFixed(2)}',
                                            style: TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.bold,
                                              color: isEliminado ? Colors.white : AppConstants.primaryOrange,
                                            ),
                                            textAlign: TextAlign.center,
                                          ),
                                        ),
                                        // Categoría
                                        Expanded(
                                          flex: 1,
                                          child: Text(
                                            item['categoria'] ?? 'General',
                                            style: TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.w500,
                                              color: isEliminado ? Colors.white : Colors.black,
                                            ),
                                            textAlign: TextAlign.center,
                                          ),
                                        ),
                                        // Cantidad
                                        Expanded(
                                          flex: 1,
                                          child: Text(
                                            item['cantidad'].toString(),
                                            style: TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.bold,
                                              color: isEliminado ? Colors.white : Colors.black,
                                            ),
                                            textAlign: TextAlign.center,
                                          ),
                                        ),
                                        // Total
                                        Expanded(
                                          flex: 1,
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                '\$${item['subtotal'].toStringAsFixed(2)}',
                                                style: TextStyle(
                                                  fontSize: 11,
                                                  fontWeight: FontWeight.bold,
                                                  color: isEliminado ? Colors.white : AppConstants.primaryOrange,
                                                ),
                                              ),
                                              if (!isEliminado)
                                                IconButton(
                                                  icon: const Icon(Icons.delete, color: Colors.red, size: 14),
                                                  onPressed: () => _eliminarProducto(index),
                                                  padding: EdgeInsets.zero,
                                                  constraints: const BoxConstraints(),
                                                ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, String value, Color color, IconData icon, [bool isSelected = false]) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: isSelected ? color.withOpacity(0.3) : color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: isSelected ? color : color.withOpacity(0.3), width: isSelected ? 2 : 1),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 12),
          const SizedBox(height: 2),
          Text(
            value,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            title,
            style: TextStyle(
              fontSize: 7,
              color: color,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Color _getEstadoColor(String estado) {
    switch (estado) {
      case 'normal':
        return Colors.green;
      case 'bajo':
        return Colors.orange;
      case 'agotado':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  List<Map<String, dynamic>> _getProductosFiltrados(List<Map<String, dynamic>> productos) {
    switch (_filtroCategoria) {
      case 'En Venta':
        return productos.where((p) => p['estado'] == 'normal').toList();
      case 'Bajos':
        return productos.where((p) => p['estado'] == 'bajo').toList();
      case 'Agotados':
        return productos.where((p) => p['estado'] == 'agotado').toList();
      case 'Más Vendidos':
        return productos.where((p) => (p['vendidos'] as int) > 100).toList();
      default:
        return productos;
    }
  }

  void _agregarProductoFiltrado(Map<String, dynamic> producto) {
    setState(() {
      _carrito.add({
        'producto': producto['nombre'],
        'precio': producto['precio'],
        'cantidad': 1,
        'subtotal': producto['precio'],
        'categoria': producto['categoria'],
        'marcado': false,
        'eliminado': false,
      });
      _totalVenta += producto['precio'] as double;
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${producto['nombre']} agregado al carrito'),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void _mostrarDialogoCorteCaja(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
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
                // Resumen de ventas
                Container(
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
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Total de Ventas:'),
                          Text(
                            '\$${_totalVenta.toStringAsFixed(2)}',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: AppConstants.primaryOrange,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Productos Vendidos:'),
                          Text(
                            '${_carrito.length}',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: AppConstants.primaryOrange,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Monto Inicial:'),
                          Text(
                            '\$${widget.montoInicial.toStringAsFixed(2)}',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: AppConstants.primaryOrange,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                
                // Campo de reporte
                const Text(
                  'Reporte del Día:',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _reporteController,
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
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () {
                // Aquí puedes agregar lógica para guardar el reporte
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Corte de caja realizado. Reporte: ${_reporteController.text}'),
                    backgroundColor: Colors.green,
                  ),
                );
                Navigator.of(context).pop();
                Navigator.of(context).pop(); // Regresar a la pantalla anterior
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppConstants.primaryOrange,
                foregroundColor: Colors.white,
              ),
              child: const Text('Confirmar Corte'),
            ),
          ],
        );
      },
    );
  }

}
