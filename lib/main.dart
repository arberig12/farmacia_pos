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
      home: const PanelEstrategico(),
    );
  }
}

class PanelEstrategico extends StatelessWidget {
  const PanelEstrategico({super.key});

  static const List<_ResumenKpi> _kpis = [
    _ResumenKpi(
      titulo: 'Inventario en tiempo real',
      valor: '12,480',
      detalle: 'unidades activas',
      icono: Icons.inventory_2_outlined,
    ),
    _ResumenKpi(
      titulo: 'Margen promedio',
      valor: '38%',
      detalle: 'meta mensual',
      icono: Icons.trending_up,
    ),
    _ResumenKpi(
      titulo: 'Ventas del día',
      valor: '\$24,980',
      detalle: '247 tickets',
      icono: Icons.receipt_long_outlined,
    ),
    _ResumenKpi(
      titulo: 'Alertas de caducidad',
      valor: '18',
      detalle: 'próximos 60 días',
      icono: Icons.event_busy_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Farmacia POS - Panel Estratégico'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text(
            'Control total del punto de venta, inventario y analítica',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'Gestiona productos por marca, caducidad, sustancia y función. '
            'Conecta sucursales, controla márgenes y analiza el negocio con IA.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.black54,
                ),
          ),
          const SizedBox(height: 24),
          _BuscadorSintomas(),
          const SizedBox(height: 24),
          LayoutBuilder(
            builder: (context, constraints) {
              final crossAxisCount = constraints.maxWidth > 1100
                  ? 4
                  : constraints.maxWidth > 800
                      ? 2
                      : 1;
              return GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: crossAxisCount,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 2.6,
                children: _kpis
                    .map(
                      (kpi) => _TarjetaKpi(
                        titulo: kpi.titulo,
                        valor: kpi.valor,
                        detalle: kpi.detalle,
                        icono: kpi.icono,
                      ),
                    )
                    .toList(),
              );
            },
          ),
          const SizedBox(height: 32),
          Text(
            'Módulos clave',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: 16),
          LayoutBuilder(
            builder: (context, constraints) {
              final crossAxisCount = constraints.maxWidth > 1000 ? 3 : 1;
              return GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: crossAxisCount,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.8,
                children: const [
                  _TarjetaModulo(
                    titulo: 'Inventario inteligente',
                    descripcion:
                        'Alta, edición y categorización por marca, caducidad, '
                        'sustancia y función terapéutica con alertas automáticas.',
                    icono: Icons.category_outlined,
                  ),
                  _TarjetaModulo(
                    titulo: 'Precios y stock en tiempo real',
                    descripcion:
                        'Administra costo, venta, margen y movimientos de stock '
                        'con histórico de ajustes y recomendaciones de margen.',
                    icono: Icons.price_change_outlined,
                  ),
                  _TarjetaModulo(
                    titulo: 'Ventas con código de barras',
                    descripcion:
                        'Escaneo rápido, tickets detallados y registro diario '
                        'con conciliación automática por cajero.',
                    icono: Icons.qr_code_scanner_outlined,
                  ),
                  _TarjetaModulo(
                    titulo: 'Sucursales conectadas',
                    descripcion:
                        'Traspasos entre sucursales, niveles de stock por sede y '
                        'control centralizado de inventario.',
                    icono: Icons.store_mall_directory_outlined,
                  ),
                  _TarjetaModulo(
                    titulo: 'Analítica y cierres de corte',
                    descripcion:
                        'Gráficos por día, mes o año con ventas, gastos, ganancias '
                        'y comparativos históricos.',
                    icono: Icons.insights_outlined,
                  ),
                  _TarjetaModulo(
                    titulo: 'IA predictiva y auditorías',
                    descripcion:
                        'Pronóstico de demanda, flujo de caja y auditorías '
                        'inteligentes para anticipar riesgos.',
                    icono: Icons.auto_graph_outlined,
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 32),
          _SeccionOperativa(),
        ],
      ),
    );
  }
}

class _BuscadorSintomas extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Colors.green.shade50,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        child: Row(
          children: [
            const Icon(Icons.search, color: Colors.green),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'Buscar por síntomas: tos, migraña, alergias...',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: Colors.green.shade900,
                    ),
              ),
            ),
            FilledButton(
              onPressed: () {},
              child: const Text('Explorar'),
            ),
          ],
        ),
      ),
    );
  }
}

class _TarjetaKpi extends StatelessWidget {
  const _TarjetaKpi({
    required this.titulo,
    required this.valor,
    required this.detalle,
    required this.icono,
  });

  final String titulo;
  final String valor;
  final String detalle;
  final IconData icono;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: Colors.green.shade100,
              child: Icon(icono, color: Colors.green.shade800),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    titulo,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    valor,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  Text(
                    detalle,
                    style: const TextStyle(color: Colors.black54),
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

class _TarjetaModulo extends StatelessWidget {
  const _TarjetaModulo({
    required this.titulo,
    required this.descripcion,
    required this.icono,
  });

  final String titulo;
  final String descripcion;
  final IconData icono;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icono, size: 32, color: Colors.green.shade700),
            const SizedBox(height: 16),
            Text(
              titulo,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              descripcion,
              style: const TextStyle(color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }
}

class _SeccionOperativa extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Gestión de usuarios y tablero personalizable',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Perfiles con permisos, tablero por rol y flujos de '
                    'autorización para descuentos, devoluciones y traspasos.',
                    style: TextStyle(color: Colors.black54),
                  ),
                  const SizedBox(height: 20),
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: const [
                      _EtiquetaInfo(texto: 'Roles y permisos'),
                      _EtiquetaInfo(texto: 'Bitácora diaria'),
                      _EtiquetaInfo(texto: 'Alertas por sucursal'),
                      _EtiquetaInfo(texto: 'Tablero KPI'),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 24),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Cierre de caja y reportes',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Resumen de ventas, gastos y ganancias en minutos. '
                    'Exporta reportes automáticos y compara sucursales.',
                    style: TextStyle(color: Colors.black54),
                  ),
                  const SizedBox(height: 20),
                  LinearProgressIndicator(
                    value: 0.76,
                    backgroundColor: Colors.green.shade50,
                    color: Colors.green.shade600,
                    minHeight: 8,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Meta mensual de ventas 76%',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.black54,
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

class _EtiquetaInfo extends StatelessWidget {
  const _EtiquetaInfo({required this.texto});

  final String texto;

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(texto),
      backgroundColor: Colors.green.shade50,
      side: BorderSide(color: Colors.green.shade100),
    );
  }
}

class _ResumenKpi {
  const _ResumenKpi({
    required this.titulo,
    required this.valor,
    required this.detalle,
    required this.icono,
  });

  final String titulo;
  final String valor;
  final String detalle;
  final IconData icono;
}
