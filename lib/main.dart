import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Joyería JB',
      debugShowCheckedModeBanner: false,
      home: const DetallePedidoPage(),
    );
  }
}

class DetallePedidoPage extends StatelessWidget {
  const DetallePedidoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF6D0026), // Color guinda
        centerTitle: true,
        title: const Text(
          'JB',
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
            letterSpacing: 3,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Subtítulo principal
            const Text(
              'Detalle Pedido:',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF6D0026),
              ),
            ),
            const SizedBox(height: 16),

            // Subtítulo Productos
            const Text(
              'Productos',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black54,
              ),
            ),
            const SizedBox(height: 10),

            // Tarjeta Producto 1
            _ProductCard(
              nombre: 'Anillo Solitario Oro 18k',
              precio: '\$4,500.00',
              imagenUrl: 'https://raw.githubusercontent.com/REGV-0501/imagenes-para-flutter-6J-11-02-2026/refs/heads/main/esmeralda.png',
            ),
            const SizedBox(height: 10),

            // Tarjeta Producto 2
            _ProductCard(
              nombre: 'Collar Tennis Diamantes',
              precio: '\$3,200.00',
              imagenUrl: 'https://raw.githubusercontent.com/REGV-0501/imagenes-para-flutter-6J-11-02-2026/refs/heads/main/24370-2.jpg',
            ),
            const SizedBox(height: 20),

            // Envío gratis
            const Text(
              'Envío gratis',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black54,
              ),
            ),

          ],
        ),
      ),
    );
  }
}

// Widget reutilizable para cada producto
class _ProductCard extends StatelessWidget {
  final String nombre;
  final String precio;
  final String imagenUrl;

  const _ProductCard({
    required this.nombre,
    required this.precio,
    required this.imagenUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            // Imagen del producto
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                imagenUrl,
                width: 70,
                height: 70,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => const Icon(
                  Icons.diamond_outlined,
                  size: 70,
                  color: Color(0xFF6D0026),
                ),
              ),
            ),
            const SizedBox(width: 14),

            // Nombre y precio
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    nombre,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    precio,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF6D0026),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}