import 'package:flutter/material.dart';
import '../../constants/app_constants.dart';

class ScannedProductsPanel extends StatelessWidget {
  final List<Map<String, dynamic>> carrito;
  final Function(int) onProductDelete;
  final Function(Map<String, dynamic>, bool) onProductSelect;

  const ScannedProductsPanel({
    super.key,
    required this.carrito,
    required this.onProductDelete,
    required this.onProductSelect,
  });

  @override
  Widget build(BuildContext context) {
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
          Expanded(
            child: carrito.isEmpty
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
                      _buildTableHeader(),
                      const SizedBox(height: 8),
                      Expanded(child: _buildProductList()),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildTableHeader() {
    return Container(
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
    );
  }

  Widget _buildProductList() {
    return ListView.builder(
      itemCount: carrito.length,
      itemBuilder: (context, index) {
        final item = carrito[index];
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
                      onProductSelect(item, value ?? false);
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
                        onPressed: () => onProductDelete(index),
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
    );
  }
}
