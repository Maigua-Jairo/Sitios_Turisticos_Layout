import 'package:material_ui/material_ui.dart';

void main() => runApp(const MyApp());

//Modelo

class Sitio {
  final String nombre;
  final String ubicacion;
  final String descripcion;
  final String imagen;

  const Sitio({
    required this.nombre,
    required this.ubicacion,
    required this.descripcion,
    required this.imagen,
  });
}

const List<Sitio> sitios = [
  Sitio(
    nombre: 'Volcán Cotopaxi',
    ubicacion: 'Latacunga, Cotopaxi, Ecuador',
    descripcion:
        'Uno de los volcanes activos más altos del mundo, con un cono nevado '
        'casi perfecto que domina el paisaje de la Sierra central. Es ideal '
        'para caminatas, ciclismo de montaña y observar la fauna del páramo.',
    imagen: 'images/cotopaxi.jpg',
  ),
  Sitio(
    nombre: 'Laguna del Quilotoa',
    ubicacion: 'Zumbahua, Cotopaxi, Ecuador',
    descripcion:
        'Laguna de color verde turquesa ubicada dentro del cráter de un volcán '
        'a más de 3.800 metros de altitud. Su borde se recorre a pie en una '
        'ruta de varias horas con vistas espectaculares.',
    imagen: 'images/quilotoa.jpg',
  ),
  Sitio(
    nombre: 'Baños de Agua Santa',
    ubicacion: 'Baños, Tungurahua, Ecuador',
    descripcion:
        'Ciudad rodeada de montañas, famosa por sus aguas termales, cascadas '
        'y la vista del volcán Tungurahua. Es la puerta de entrada a la '
        'Amazonía ecuatoriana.',
    imagen: 'images/banos_agua_santa.jpg',
  ),
  Sitio(
    nombre: 'Cascada Pailón del Diablo',
    ubicacion: 'Baños, Tungurahua, Ecuador',
    descripcion:
        'Una de las cascadas más impresionantes del país, a la que se llega '
        'por un sendero junto al río Pastaza. El agua cae con una fuerza que '
        'levanta una densa neblina.',
    imagen: 'images/cascada_pailon_del_diablo.jpg',
  ),
  Sitio(
    nombre: 'Laguna Cuicocha',
    ubicacion: 'Cotacachi, Imbabura, Ecuador',
    descripcion:
        'Laguna de origen volcánico con dos islas en su interior. Se puede '
        'rodear a pie o en bote, y desde los miradores se aprecia el paisaje '
        'de los Andes del norte.',
    imagen: 'images/laguna_cuicocha.jpg',
  ),
  Sitio(
    nombre: 'Mindo',
    ubicacion: 'Pichincha, Ecuador',
    descripcion:
        'Bosque nublado con una gran biodiversidad de aves, mariposas y '
        'orquídeas. Es un destino popular para el avistamiento de aves y las '
        'caminatas entre cascadas.',
    imagen: 'images/mindo.jpg',
  ),
  Sitio(
    nombre: 'Otavalo',
    ubicacion: 'Imbabura, Ecuador',
    descripcion:
        'Conocida por su mercado de artesanías, especialmente textiles, que '
        'atrae a visitantes de todo el mundo, sobre todo los sábados. La '
        'cultura indígena kichwa se mantiene viva en la zona.',
    imagen: 'images/otavalo.jpg',
  ),
  Sitio(
    nombre: 'Catedral de Cuenca',
    ubicacion: 'Cuenca, Azuay, Ecuador',
    descripcion:
        'Cuenca es Patrimonio Cultural de la Humanidad por la UNESCO. Su '
        'catedral, con cúpula azul, y su centro histórico con casas coloniales '
        'son los principales atractivos de la ciudad.',
    imagen: 'images/cuenca_catedral.jpg',
  ),
  Sitio(
    nombre: 'Malecón 2000',
    ubicacion: 'Guayaquil, Guayas, Ecuador',
    descripcion:
        'Paseo junto al río Guayas, con jardines, monumentos, restaurantes y '
        'una vista amplia del río. Es uno de los espacios urbanos más visitados '
        'de Guayaquil.',
    imagen: 'images/malecon_guayaquil.jpg',
  ),
  Sitio(
    nombre: 'Islas Galápagos',
    ubicacion: 'Galápagos, Ecuador',
    descripcion:
        'Archipiélago famoso por su fauna única, como las tortugas gigantes, '
        'las iguanas y los lobos marinos. Fue declarado Patrimonio Natural de la '
        'Humanidad por la UNESCO.',
    imagen: 'images/galapagos_tortugas.jpg',
  ),
];

//MyApp

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const String appTitle = 'Sitios turísticos del Ecuador';
    return MaterialApp(
      title: appTitle,
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(useMaterial3: true),
      home: Scaffold(
        appBar: AppBar(title: const Text(appTitle)),
        body: LayoutBuilder(
          builder: (context, constraints) {
            return Center(
              child: SizedBox(
                width: double.infinity,
                height: constraints.maxHeight * 0.9,
                child: const SitiosCarrusel(),
              ),
            );
          },
        ),
      ),
    );
  }
}

//SitiosCarrusel

class SitiosCarrusel extends StatefulWidget {
  const SitiosCarrusel({super.key});

  @override
  State<SitiosCarrusel> createState() => _SitiosCarruselState();
}

class _SitiosCarruselState extends State<SitiosCarrusel> {
  final ScrollController _controller = ScrollController();

  // Nombres de los sitios marcados como favoritos.
  final Set<String> _favoritos = {};

  void _desplazar(double distancia) {
    if (!_controller.hasClients) return;
    final double destino = (_controller.offset + distancia).clamp(
      0.0,
      _controller.position.maxScrollExtent,
    );
    _controller.jumpTo(destino);
  }

  void _alternarFavorito(Sitio sitio) {
    final bool quedaFavorito = !_favoritos.contains(sitio.nombre);
    setState(() {
      if (quedaFavorito) {
        _favoritos.add(sitio.nombre);
      } else {
        _favoritos.remove(sitio.nombre);
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          quedaFavorito ? 'Añadido a favoritos' : 'Quitado de favoritos',
        ),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double cardWidth = (constraints.maxWidth * 0.9)
            .clamp(0.0, 360.0)
            .toDouble();

        return Stack(
          children: [
            ListView.builder(
              controller: _controller,
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: sitios.length,
              itemBuilder: (context, index) {
                final sitio = sitios[index];
                return SizedBox(
                  height: constraints.maxHeight,
                  child: SitioCard(
                    sitio: sitio,
                    width: cardWidth,
                    isFavorited: _favoritos.contains(sitio.nombre),
                    onFavoriteToggle: () => _alternarFavorito(sitio),
                  ),
                );
              },
            ),
            Positioned(
              left: 4,
              top: 0,
              bottom: 0,
              child: Center(
                child: _BotonFlecha(
                  icono: Icons.chevron_left,
                  onPressed: () => _desplazar(-cardWidth),
                ),
              ),
            ),
            Positioned(
              right: 4,
              top: 0,
              bottom: 0,
              child: Center(
                child: _BotonFlecha(
                  icono: Icons.chevron_right,
                  onPressed: () => _desplazar(cardWidth),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _BotonFlecha extends StatelessWidget {
  const _BotonFlecha({required this.icono, required this.onPressed});

  final IconData icono;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black54,
      shape: const CircleBorder(),
      child: IconButton(
        icon: Icon(icono, color: Colors.white),
        onPressed: onPressed,
      ),
    );
  }
}

//SitioCard

class SitioCard extends StatelessWidget {
  const SitioCard({
    super.key,
    required this.sitio,
    required this.width,
    required this.isFavorited,
    required this.onFavoriteToggle,
  });

  final Sitio sitio;
  final double width;
  final bool isFavorited;
  final VoidCallback onFavoriteToggle;

  @override
  Widget build(BuildContext context) {
    final Color color = Theme.of(context).colorScheme.primary;

    void mostrarMensaje(String mensaje) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(mensaje), duration: const Duration(seconds: 1)),
      );
    }

    return SizedBox(
      width: width,
      height: double.infinity,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final double scale = (constraints.maxWidth / 260)
              .clamp(1.0, 1.25)
              .toDouble();

          return GestureDetector(
            onTap: () => mostrarMensaje('Viendo ${sitio.nombre}'),
            child: Card(
              clipBehavior: Clip.antiAlias,
              margin: const EdgeInsets.only(right: 16),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    //Imagen
                    Image.asset(
                      sitio.imagen,
                      width: double.infinity,
                      height: constraints.maxHeight * 0.42,
                      fit: BoxFit.cover,
                    ),

                    //Título y estrella
                    Padding(
                      padding: EdgeInsets.all(12 * scale),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  sitio.nombre,
                                  style: TextStyle(
                                    fontSize: 16 * scale,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  sitio.ubicacion,
                                  style: TextStyle(
                                    color: Colors.grey[500],
                                    fontSize: 12 * scale,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          FavoriteWidget(
                            isFavorited: isFavorited,
                            count: 41 + (isFavorited ? 1 : 0),
                            scale: scale,
                            onPressed: onFavoriteToggle,
                          ),
                        ],
                      ),
                    ),

                    //Botones CALL, ROUTE y SHARE
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12 * scale),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          BotonAccion(
                            icono: Icons.call,
                            etiqueta: 'CALL',
                            color: color,
                            onTap: () =>
                                mostrarMensaje('Llamar a ${sitio.nombre}'),
                          ),
                          BotonAccion(
                            icono: Icons.near_me,
                            etiqueta: 'ROUTE',
                            color: color,
                            onTap: () =>
                                mostrarMensaje('Ruta a ${sitio.nombre}'),
                          ),
                          BotonAccion(
                            icono: Icons.share,
                            etiqueta: 'SHARE',
                            color: color,
                            onTap: () =>
                                mostrarMensaje('Compartir ${sitio.nombre}'),
                          ),
                        ],
                      ),
                    ),

                    //Descripción completa
                    Padding(
                      padding: EdgeInsets.all(12 * scale),
                      child: Text(
                        sitio.descripcion,
                        style: TextStyle(fontSize: 14 * scale),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class BotonAccion extends StatelessWidget {
  const BotonAccion({
    super.key,
    required this.icono,
    required this.etiqueta,
    required this.color,
    required this.onTap,
  });

  final IconData icono;
  final String etiqueta;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icono, color: color),
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(etiqueta, style: TextStyle(fontSize: 12, color: color)),
          ),
        ],
      ),
    );
  }
}
//FavoriteWidget

class FavoriteWidget extends StatelessWidget {
  const FavoriteWidget({
    super.key,
    required this.isFavorited,
    required this.count,
    required this.scale,
    required this.onPressed,
  });

  final bool isFavorited;
  final int count;
  final double scale;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          padding: EdgeInsets.zero,
          visualDensity: VisualDensity.compact,
          icon: Icon(isFavorited ? Icons.star : Icons.star_border),
          iconSize: 24 * scale,
          color: Colors.red[500],
          onPressed: onPressed,
        ),
        Text('$count', style: TextStyle(fontSize: 12 * scale)),
      ],
    );
  }
}
