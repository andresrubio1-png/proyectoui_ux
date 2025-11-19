import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class Mapa extends StatefulWidget {
  const Mapa({super.key});

  @override
  State<Mapa> createState() => _MapaState();
}

class _MapaState extends State<Mapa> {
  final MapController _mapController = MapController();

  bool mostrarAlto = true;
  bool mostrarMedio = true;
  bool mostrarBajo = true;

  final List<ZonaRiesgo> _zonas = [
    ZonaRiesgo(
      punto: LatLng(4.4280, -75.2450),
      nivel: NivelRiesgo.alto,
      titulo: 'Sur-occidente (Boquerón)',
      descripcion:
          'Zona con alta concentración de casos reportados y riesgos ambientales.',
      color: Colors.red,
      radio: 80,
    ),
    ZonaRiesgo(
      punto: LatLng(4.4350, -75.2150),
      nivel: NivelRiesgo.alto,
      titulo: 'Oriente de Ibagué',
      descripcion:
          'Área con historial de problemas respiratorios y contaminación.',
      color: Colors.red,
      radio: 80,
    ),
    ZonaRiesgo(
      punto: LatLng(4.4389, -75.2322),
      nivel: NivelRiesgo.medio,
      titulo: 'Zona Centro',
      descripcion:
          'Zona con movilidad alta y exposición moderada a factores de riesgo.',
      color: Colors.yellow,
      radio: 70,
    ),
    ZonaRiesgo(
      punto: LatLng(4.4520, -75.2300),
      nivel: NivelRiesgo.medio,
      titulo: 'Zona Norte',
      descripcion:
          'Área residencial con riesgo intermedio por flujo vehicular.',
      color: Colors.yellow,
      radio: 70,
    ),
    ZonaRiesgo(
      punto: LatLng(4.4600, -75.2500),
      nivel: NivelRiesgo.bajo,
      titulo: 'Zona La Samaria',
      descripcion:
          'Zona principalmente residencial con bajo nivel de reportes.',
      color: Colors.green,
      radio: 65,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final zonasVisibles = _zonas.where((z) {
      switch (z.nivel) {
        case NivelRiesgo.alto:
          return mostrarAlto;
        case NivelRiesgo.medio:
          return mostrarMedio;
        case NivelRiesgo.bajo:
          return mostrarBajo;
      }
    }).toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D7377),
        title: const Text(
          'Mapa de Riesgo - Ibagué',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Column(
        children: [
          // Filtros
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            child: Wrap(
              spacing: 8,
              children: [
                FilterChip(
                  label: const Text('Riesgo alto'),
                  selected: mostrarAlto,
                  selectedColor: Colors.red.withOpacity(0.2),
                  onSelected: (v) => setState(() => mostrarAlto = v),
                  avatar: const CircleAvatar(
                    backgroundColor: Colors.red,
                    radius: 5,
                  ),
                ),
                FilterChip(
                  label: const Text('Riesgo medio'),
                  selected: mostrarMedio,
                  selectedColor: Colors.yellow.withOpacity(0.2),
                  onSelected: (v) => setState(() => mostrarMedio = v),
                  avatar: CircleAvatar(
                    backgroundColor: Colors.yellow.shade700,
                    radius: 5,
                  ),
                ),
                FilterChip(
                  label: const Text('Riesgo bajo'),
                  selected: mostrarBajo,
                  selectedColor: Colors.green.withOpacity(0.2),
                  onSelected: (v) => setState(() => mostrarBajo = v),
                  avatar: const CircleAvatar(
                    backgroundColor: Colors.green,
                    radius: 5,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Stack(
              children: [
                FlutterMap(
                  mapController: _mapController,
                  options: MapOptions(
                    initialCenter: const LatLng(4.4389, -75.2322),
                    initialZoom: 12.5,
                    interactionOptions:
                        const InteractionOptions(flags: InteractiveFlag.all),
                  ),
                  children: [
                    TileLayer(
                      urlTemplate:
                          'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                      userAgentPackageName: 'com.example.acshealth',
                    ),

                    // Círculos de riesgo
                    CircleLayer(
                      circles: zonasVisibles
                          .map(
                            (z) => CircleMarker(
                              point: z.punto,
                              color: z.color.withOpacity(
                                  z.nivel == NivelRiesgo.bajo ? 0.35 : 0.45),
                              radius: z.radio,
                              borderColor: z.color,
                              borderStrokeWidth: 2,
                            ),
                          )
                          .toList(),
                    ),

                    // Marcadores interactivos
                    MarkerLayer(
                      markers: zonasVisibles
                          .map(
                            (z) => Marker(
                              point: z.punto,
                              width: 40,
                              height: 40,
                              child: GestureDetector(
                                onTap: () => _mostrarInfoZona(context, z),
                                child: Icon(
                                  Icons.location_on,
                                  color: z.color,
                                  size: 32,
                                ),
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ],
                ),

                // Leyenda
                Positioned(
                  left: 12,
                  bottom: 12,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.15),
                          blurRadius: 6,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        _ItemLeyenda(color: Colors.red, label: 'Alto'),
                        SizedBox(width: 10),
                        _ItemLeyenda(color: Colors.yellow, label: 'Medio'),
                        SizedBox(width: 10),
                        _ItemLeyenda(color: Colors.green, label: 'Bajo'),
                      ],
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

  void _mostrarInfoZona(BuildContext context, ZonaRiesgo zona) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
      ),
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 18),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                zona.titulo,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                _textoNivel(zona.nivel),
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: zona.color,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                zona.descripcion,
                style: const TextStyle(fontSize: 13.5),
              ),
              const SizedBox(height: 14),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cerrar'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  String _textoNivel(NivelRiesgo nivel) {
    switch (nivel) {
      case NivelRiesgo.alto:
        return 'Nivel de riesgo: ALTO';
      case NivelRiesgo.medio:
        return 'Nivel de riesgo: MEDIO';
      case NivelRiesgo.bajo:
        return 'Nivel de riesgo: BAJO';
    }
  }
}

enum NivelRiesgo { alto, medio, bajo }

class ZonaRiesgo {
  final LatLng punto;
  final NivelRiesgo nivel;
  final String titulo;
  final String descripcion;
  final Color color;
  final double radio;

  ZonaRiesgo({
    required this.punto,
    required this.nivel,
    required this.titulo,
    required this.descripcion,
    required this.color,
    required this.radio,
  });
}

class _ItemLeyenda extends StatelessWidget {
  final Color color;
  final String label;

  const _ItemLeyenda({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: const TextStyle(fontSize: 11),
        ),
      ],
    );
  }
}
