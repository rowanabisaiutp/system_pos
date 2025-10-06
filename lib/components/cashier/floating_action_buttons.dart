import 'package:flutter/material.dart';

class FloatingActionButtons extends StatelessWidget {
  final bool mostrarBotones;
  final Function() onDeleteSelected;
  final Function() onCancelSale;

  const FloatingActionButtons({
    super.key,
    required this.mostrarBotones,
    required this.onDeleteSelected,
    required this.onCancelSale,
  });

  @override
  Widget build(BuildContext context) {
    if (!mostrarBotones) return const SizedBox.shrink();

    return Positioned(
      bottom: 20,
      left: 80,
      right: MediaQuery.of(context).size.width * 2 / 3 - 32,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildDeleteButton(),
              const SizedBox(width: 20),
              _buildCancelButton(),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDeleteButton() {
    return ElevatedButton.icon(
      onPressed: onDeleteSelected,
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
    );
  }

  Widget _buildCancelButton() {
    return ElevatedButton.icon(
      onPressed: onCancelSale,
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
    );
  }
}
