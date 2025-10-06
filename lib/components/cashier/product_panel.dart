import 'package:flutter/material.dart';
import '../../constants/app_constants.dart';

class ProductPanel extends StatelessWidget {
  final String filtroCategoria;
  final Function(String) onFilterChange;
  final Function(Map<String, dynamic>) onProductTap;

  const ProductPanel({
    super.key,
    required this.filtroCategoria,
    required this.onFilterChange,
    required this.onProductTap,
  });

  @override
  Widget build(BuildContext context) {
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

    final enVenta = productos.where((p) => p['estado'] == 'normal').length;
    final agotados = productos.where((p) => p['estado'] == 'agotado').length;
    final bajos = productos.where((p) => p['estado'] == 'bajo').length;
    final masVendidos = productos.where((p) => p['vendidos'] as int > 100).length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildPromoSection(),
        const SizedBox(height: 12),
        _buildStatsSection(enVenta, agotados, bajos, masVendidos),
        const SizedBox(height: 8),
        if (filtroCategoria != 'Todos') _buildClearFilterButton(),
        const SizedBox(height: 12),
        Expanded(child: _buildProductGrid(productos)),
      ],
    );
  }

  Widget _buildPromoSection() {
    return Container(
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
    );
  }

  Widget _buildStatsSection(int enVenta, int agotados, int bajos, int masVendidos) {
    return Container(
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
          Expanded(child: _buildStatCard('En Venta', enVenta.toString(), Colors.green, Icons.store, filtroCategoria == 'En Venta')),
          const SizedBox(width: 4),
          Expanded(child: _buildStatCard('Bajos', bajos.toString(), Colors.orange, Icons.warning, filtroCategoria == 'Bajos')),
          const SizedBox(width: 4),
          Expanded(child: _buildStatCard('Agotados', agotados.toString(), Colors.red, Icons.error, filtroCategoria == 'Agotados')),
          const SizedBox(width: 4),
          Expanded(child: _buildStatCard('Más Vendidos', masVendidos.toString(), Colors.blue, Icons.trending_up, filtroCategoria == 'Más Vendidos')),
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, String value, Color color, IconData icon, bool isSelected) {
    return GestureDetector(
      onTap: () => onFilterChange(title),
      child: Container(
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
      ),
    );
  }

  Widget _buildClearFilterButton() {
    return Container(
      width: double.infinity,
      child: TextButton.icon(
        onPressed: () => onFilterChange('Todos'),
        icon: const Icon(Icons.clear, size: 16),
        label: const Text('Limpiar Filtro'),
        style: TextButton.styleFrom(
          foregroundColor: AppConstants.primaryOrange,
          padding: const EdgeInsets.symmetric(vertical: 8),
        ),
      ),
    );
  }

  Widget _buildProductGrid(List<Map<String, dynamic>> productos) {
    return GridView.builder(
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
          onTap: () => onProductTap(producto),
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
    switch (filtroCategoria) {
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
}
