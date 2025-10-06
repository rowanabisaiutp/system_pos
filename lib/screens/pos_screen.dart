import 'package:flutter/material.dart';
import '../constants/app_constants.dart';
import '../components/cashier/product_panel.dart';
import '../components/cashier/scanned_products_panel.dart';
import '../components/cashier/action_buttons_panel.dart';
import '../components/cashier/sale_dialogs.dart';
import '../components/cashier/cash_closure_dialog.dart';
import '../components/cashier/floating_action_buttons.dart';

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
      for (int i = 0; i < _carrito.length; i++) {
        if (_carrito[i]['marcado'] == true) {
          _carrito[i]['eliminado'] = true;
          _carrito[i]['marcado'] = false;
        }
      }
      _mostrarBotonesFlotantes = false;
      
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
      builder: (context) => SaleDialogs.buildFinishSaleDialog(
        onCancel: () => Navigator.of(context).pop(),
        onFinalize: () {
          Navigator.of(context).pop();
          _mostrarResumenVenta();
        },
      ),
    );
  }

  void _mostrarResumenVenta() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => SaleDialogs.buildSaleSummaryDialog(
        onCancel: () => Navigator.of(context).pop(),
        onConfirm: () {
          Navigator.of(context).pop();
          _finalizarVentaCompleta();
        },
        carrito: _carrito,
        totalVenta: _totalVenta,
      ),
    );
  }

  void _finalizarVentaCompleta() {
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
      builder: (context) => SaleDialogs.buildReceiptDialog(
        carrito: _carrito,
        totalVenta: _totalVenta,
        context: context,
      ),
    );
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
      builder: (context) => CashClosureDialog(
        totalVenta: _totalVenta,
        montoInicial: widget.montoInicial,
        productosVendidos: _carrito.length,
        reporteController: _reporteController,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          backgroundColor: AppConstants.primaryOrange,
          appBar: _buildAppBar(),
          drawer: _buildDrawer(context),
          body: _buildBody(),
        ),
        FloatingActionButtons(
          mostrarBotones: _mostrarBotonesFlotantes,
          onDeleteSelected: _eliminarProductosSeleccionados,
          onCancelSale: _cancelarVenta,
        ),
      ],
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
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
    );
  }

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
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
    );
  }

  Widget _buildBody() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: ScannedProductsPanel(
              carrito: _carrito,
              onProductDelete: _eliminarProducto,
              onProductSelect: (product, isSelected) {
                setState(() {
                  product['marcado'] = isSelected;
                  _mostrarBotonesFlotantes = isSelected;
                });
              },
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            flex: 1,
            child: ProductPanel(
              filtroCategoria: _filtroCategoria,
              onFilterChange: (filter) => setState(() => _filtroCategoria = filter),
              onProductTap: _agregarProductoFiltrado,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            flex: 1,
            child: ActionButtonsPanel(
              totalVenta: _totalVenta,
              onFinalizarVenta: _finalizarVenta,
              onAgregarProducto: _agregarProducto,
              productoController: _productoController,
              precioController: _precioController,
              cantidadController: _cantidadController,
            ),
          ),
        ],
      ),
    );
  }
}
