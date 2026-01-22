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
      home: const PantallaPrincipal(),
    );
  }
}

class PantallaPrincipal extends StatelessWidget {
  const PantallaPrincipal({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Farmacia POS'),
          backgroundColor: Colors.green,
          foregroundColor: Colors.white,
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Caja'),
              Tab(text: 'Traspasos'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            PantallaVenta(),
            PantallaTraspasos(),
          ],
        ),
      ),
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
    return Column(
      children: [
        Expanded(
          child: Row(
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
        ),
        Container(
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
      ],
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

class PantallaTraspasos extends StatefulWidget {
  const PantallaTraspasos({super.key});

  @override
  State<PantallaTraspasos> createState() => _PantallaTraspasosState();
}

class _PantallaTraspasosState extends State<PantallaTraspasos> {
  final List<String> _sucursales = const [
    'Sucursal Centro',
    'Sucursal Norte',
    'Sucursal Sur',
    'Sucursal Oeste',
  ];

  final List<String> _catalogoProductos = const [
    'Paracetamol 500mg',
    'Ibuprofeno 400mg',
    'Omeprazol 20mg',
    'Alcohol 70% 250ml',
    'Vitamina C 1g',
    'Jarabe para tos 120ml',
    'Crema antibiotica 30g',
  ];

  final TextEditingController _cantidadController = TextEditingController();
  final TextEditingController _motivoController = TextEditingController();
  final List<Transferencia> _traspasos = [];

  String? _origenSeleccionado;
  String? _destinoSeleccionado;
  String? _productoSeleccionado;

  @override
  void dispose() {
    _cantidadController.dispose();
    _motivoController.dispose();
    super.dispose();
  }

  void _registrarTraspaso() {
    final origen = _origenSeleccionado;
    final destino = _destinoSeleccionado;
    final producto = _productoSeleccionado;
    final cantidad = int.tryParse(_cantidadController.text.trim());

    if (origen == null ||
        destino == null ||
        producto == null ||
        cantidad == null ||
        cantidad <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Completa origen, destino, producto y cantidad válida.'),
        ),
      );
      return;
    }

    if (origen == destino) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('El origen y el destino deben ser diferentes.'),
        ),
      );
      return;
    }

    setState(() {
      _traspasos.insert(
        0,
        Transferencia(
          origen: origen,
          destino: destino,
          producto: producto,
          cantidad: cantidad,
          motivo: _motivoController.text.trim(),
          estado: 'Pendiente',
        ),
      );
      _cantidadController.clear();
      _motivoController.clear();
      _origenSeleccionado = null;
      _destinoSeleccionado = null;
      _productoSeleccionado = null;
    });
  }

  void _ajustarCantidad(Transferencia traspaso, int delta) {
    setState(() {
      final nuevaCantidad = traspaso.cantidad + delta;
      if (nuevaCantidad > 0) {
        traspaso.cantidad = nuevaCantidad;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Traspasos entre sucursales',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          const Text(
            'Registra movimientos de stock y ajusta cantidades antes de enviar.',
            style: TextStyle(color: Colors.black54),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Card(
                    margin: const EdgeInsets.only(right: 12),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Nuevo traspaso',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              Expanded(
                                child: DropdownButtonFormField<String>(
                                  value: _origenSeleccionado,
                                  decoration: const InputDecoration(
                                    labelText: 'Sucursal origen',
                                    border: OutlineInputBorder(),
                                  ),
                                  items: _sucursales
                                      .map(
                                        (sucursal) => DropdownMenuItem(
                                          value: sucursal,
                                          child: Text(sucursal),
                                        ),
                                      )
                                      .toList(),
                                  onChanged: (value) {
                                    setState(() {
                                      _origenSeleccionado = value;
                                    });
                                  },
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: DropdownButtonFormField<String>(
                                  value: _destinoSeleccionado,
                                  decoration: const InputDecoration(
                                    labelText: 'Sucursal destino',
                                    border: OutlineInputBorder(),
                                  ),
                                  items: _sucursales
                                      .map(
                                        (sucursal) => DropdownMenuItem(
                                          value: sucursal,
                                          child: Text(sucursal),
                                        ),
                                      )
                                      .toList(),
                                  onChanged: (value) {
                                    setState(() {
                                      _destinoSeleccionado = value;
                                    });
                                  },
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          DropdownButtonFormField<String>(
                            value: _productoSeleccionado,
                            decoration: const InputDecoration(
                              labelText: 'Producto',
                              border: OutlineInputBorder(),
                            ),
                            items: _catalogoProductos
                                .map(
                                  (producto) => DropdownMenuItem(
                                    value: producto,
                                    child: Text(producto),
                                  ),
                                )
                                .toList(),
                            onChanged: (value) {
                              setState(() {
                                _productoSeleccionado = value;
                              });
                            },
                          ),
                          const SizedBox(height: 12),
                          TextField(
                            controller: _cantidadController,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: 'Cantidad',
                              border: OutlineInputBorder(),
                            ),
                          ),
                          const SizedBox(height: 12),
                          TextField(
                            controller: _motivoController,
                            maxLines: 3,
                            decoration: const InputDecoration(
                              labelText: 'Motivo o nota',
                              border: OutlineInputBorder(),
                            ),
                          ),
                          const SizedBox(height: 16),
                          Align(
                            alignment: Alignment.centerRight,
                            child: ElevatedButton.icon(
                              onPressed: _registrarTraspaso,
                              icon: const Icon(Icons.swap_horiz),
                              label: const Text('Registrar traspaso'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Card(
                    margin: const EdgeInsets.only(left: 12),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Traspasos en curso',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Expanded(
                            child: _traspasos.isEmpty
                                ? const Center(
                                    child: Text(
                                      'No hay traspasos registrados.',
                                      style: TextStyle(color: Colors.black54),
                                    ),
                                  )
                                : ListView.separated(
                                    itemCount: _traspasos.length,
                                    separatorBuilder: (_, __) =>
                                        const SizedBox(height: 12),
                                    itemBuilder: (context, index) {
                                      final traspaso = _traspasos[index];
                                      return Card(
                                        color: Colors.green.shade50,
                                        child: Padding(
                                          padding: const EdgeInsets.all(12),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                traspaso.producto,
                                                style: const TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              const SizedBox(height: 4),
                                              Text(
                                                '${traspaso.origen} → ${traspaso.destino}',
                                                style: const TextStyle(
                                                  color: Colors.black54,
                                                ),
                                              ),
                                              if (traspaso.motivo.isNotEmpty)
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                    top: 4,
                                                  ),
                                                  child: Text(
                                                    traspaso.motivo,
                                                    style: const TextStyle(
                                                      fontSize: 12,
                                                      color: Colors.black54,
                                                    ),
                                                  ),
                                                ),
                                              const SizedBox(height: 8),
                                              Row(
                                                children: [
                                                  IconButton(
                                                    onPressed: () =>
                                                        _ajustarCantidad(
                                                      traspaso,
                                                      -1,
                                                    ),
                                                    icon: const Icon(
                                                      Icons.remove_circle,
                                                    ),
                                                  ),
                                                  Text(
                                                    '${traspaso.cantidad} unidades',
                                                    style: const TextStyle(
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                  ),
                                                  IconButton(
                                                    onPressed: () =>
                                                        _ajustarCantidad(
                                                      traspaso,
                                                      1,
                                                    ),
                                                    icon: const Icon(
                                                      Icons.add_circle,
                                                    ),
                                                  ),
                                                  const Spacer(),
                                                  DropdownButton<String>(
                                                    value: traspaso.estado,
                                                    items: const [
                                                      DropdownMenuItem(
                                                        value: 'Pendiente',
                                                        child: Text('Pendiente'),
                                                      ),
                                                      DropdownMenuItem(
                                                        value: 'Enviado',
                                                        child: Text('Enviado'),
                                                      ),
                                                      DropdownMenuItem(
                                                        value: 'Recibido',
                                                        child: Text('Recibido'),
                                                      ),
                                                      DropdownMenuItem(
                                                        value: 'Ajuste requerido',
                                                        child: Text(
                                                          'Ajuste requerido',
                                                        ),
                                                      ),
                                                    ],
                                                    onChanged: (value) {
                                                      if (value == null) {
                                                        return;
                                                      }
                                                      setState(() {
                                                        traspaso.estado = value;
                                                      });
                                                    },
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class Transferencia {
  Transferencia({
    required this.origen,
    required this.destino,
    required this.producto,
    required this.cantidad,
    required this.motivo,
    required this.estado,
  });

  final String origen;
  final String destino;
  final String producto;
  int cantidad;
  final String motivo;
  String estado;
}
