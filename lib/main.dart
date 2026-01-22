import 'package:flutter/material.dart';

void main() {
  runApp(const FarmaciaApp());
}

class FarmaciaApp extends StatelessWidget {
  const FarmaciaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Farmacia POS',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: const PantallaVenta(),
    );
  }
}

class PantallaVenta extends StatefulWidget {
  const PantallaVenta({super.key});

  @override
  State<PantallaVenta> createState() => _PantallaVentaState();
}

class _PantallaVentaState extends State<PantallaVenta> {
  final List<Producto> _productos = const [
    Producto(nombre: 'Paracetamol 500mg', precio: 2.50),
    Producto(nombre: 'Ibuprofeno 400mg', precio: 3.20),
    Producto(nombre: 'Omeprazol 20mg', precio: 4.10),
    Producto(nombre: 'Alcohol 70% 250ml', precio: 1.80),
    Producto(nombre: 'Vitamina C 1g', precio: 5.00),
    Producto(nombre: 'Jarabe para tos 120ml', precio: 6.75),
    Producto(nombre: 'Crema antibiotica 30g', precio: 7.40),
  ];

  final Map<Producto, int> _carrito = {};

  void _agregarAlCarrito(Producto producto) {
    setState(() {
      _carrito.update(producto, (cantidad) => cantidad + 1, ifAbsent: () => 1);
    });
  }

  double get _total {
    double total = 0;
    _carrito.forEach((producto, cantidad) {
      total += producto.precio * cantidad;
    });
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Farmacia POS - Caja'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Row(
        children: [
          Expanded(
            flex: 3,
            child: _PanelProductos(
              productos: _productos,
              onAgregar: _agregarAlCarrito,
            ),
          ),
          const VerticalDivider(width: 1),
          Expanded(
            flex: 2,
            child: _PanelCarrito(carrito: _carrito),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        color: Colors.green.shade700,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                const Text(
                  'Total',
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  '\$${_total.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 22,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            ElevatedButton(
              onPressed: _carrito.isEmpty ? null : () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.green.shade800,
                padding: const EdgeInsets.symmetric(
                  horizontal: 28,
                  vertical: 14,
                ),
              ),
              child: const Text(
                'Cobrar',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PanelProductos extends StatelessWidget {
  const _PanelProductos({
    required this.productos,
    required this.onAgregar,
  });

  final List<Producto> productos;
  final void Function(Producto producto) onAgregar;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.all(16),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Productos',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
        ),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: productos.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final producto = productos[index];
              return Card(
                child: ListTile(
                  title: Text(producto.nombre),
                  subtitle: Text('\$${producto.precio.toStringAsFixed(2)}'),
                  trailing: ElevatedButton(
                    onPressed: () => onAgregar(producto),
                    child: const Text('Add'),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _PanelCarrito extends StatelessWidget {
  const _PanelCarrito({required this.carrito});

  final Map<Producto, int> carrito;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.all(16),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Carrito',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
        ),
        Expanded(
          child: carrito.isEmpty
              ? const Center(
                  child: Text(
                    'Carrito vacio',
                    style: TextStyle(fontSize: 16, color: Colors.black54),
                  ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: carrito.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final producto = carrito.keys.elementAt(index);
                    final cantidad = carrito[producto] ?? 0;
                    final subtotal = producto.precio * cantidad;
                    return Card(
                      child: ListTile(
                        title: Text(producto.nombre),
                        subtitle: Text(
                          '\$${producto.precio.toStringAsFixed(2)} x $cantidad',
                        ),
                        trailing: Text(
                          '\$${subtotal.toStringAsFixed(2)}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}

class Producto {
  const Producto({required this.nombre, required this.precio});

  final String nombre;
  final double precio;
}
