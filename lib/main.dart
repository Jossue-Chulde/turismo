import 'package:flutter/material.dart';

//import 'package:material_ui/material_ui.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    const String appTitle = 'Flutter layout demo';
    return MaterialApp(
      title: appTitle,
      home: Scaffold(
        appBar: AppBar(title: const Text(appTitle)),
        body: const SingleChildScrollView(
          child: Column(
            children: [
              // 1
              ImageSection(image: 'images/manta_lugar1.jpg'),
              TitleSection(name: 'Agua Blanca', location: 'Manabí'),
              ButtonSection(),
              TextSection(
                description:
                    'Agua Blanca es una comuna de la Parroquia Machalilla '
                    'Cantón Puerto López, Provincia de Manabí, Ecuador. '
                    'Está al oriente de la ciudad de Puerto López. '
                    'La comunidad tiene una pequeña iglesia y un museo en el centro del pueblo. '
                    'La iglesia está fantásticamente pintada en colores brillantes.',
              ),
              Divider(),

              // 2
              ImageSection(image: 'images/manta_lugar2.jpg'),
              TitleSection(name: 'Puente las Caras', location: 'Manabí'),
              ButtonSection(),
              TextSection(
                description:
                    'Es un puente vial de 1,980 metros sobre el estuario del río Chone '
                    'que conecta Bahía de Caráquez y San Vicente en la provincia de Manabí, Ecuador. '
                    'Fue inaugurado en 2010 como parte de la ruta costera E15 (Ruta del Spondylus) '
                    'y se ha convertido en un punto clave de movilidad y turismo en la zona. ',
              ),
              Divider(),

              // 3
              ImageSection(image: 'images/manta_lugar3.jpg'),
              TitleSection(name: 'Parque Vicente Amador Flor', location: 'Manabí'),
              ButtonSection(),
              TextSection(
                description:
                    'También llamado Parque Central de Portoviejo en el centro histórico de Portoviejo.'
                    'Lleva el nombre del poeta manabita Vicente Amador Flor, conserva una glorieta histórica'
                    'y senderos arbolados, y funciona como punto de encuentro y espacio cultural. '
                    'Abre todos los días de 6:30 a 22:00, cuenta con acceso y estacionamiento accesibles para silla de ruedas y permite mascotas. ',
              ),
              Divider(),

              // 4
              ImageSection(image: 'images/manta_lugar4.jpg'),
              TitleSection(name: ' Catedral Metropolitana de Portoviejo', location: 'Manabí'),
              ButtonSection(),
              TextSection(
                description:
                    'Su edificación comenzó en 1956 y fue inaugurada en 1980. '
                    'Combina un estilo románico con influencias de cúpulas rusas y de Oriente Medio, tres. '
                    'puertas con archivoltas y una bóveda de crucería. '
                    'Altera su recorrido con 26 murales bíblicos y culturales de Luigi Salvetti, un órgano electrónico de origen alemán, '
                    '• una cripta y un odeón para eventos. Su iluminación nocturna fue renovada para potenciar el atractivo de la fachada, un hito detallado en la Alcaldía de Portoviejo. ',
              ),
              Divider(),

              // 5
              ImageSection(image: 'images/manta_lugar5.jpg'),
              TitleSection(name: 'Faro de san lorenzo manabi', location: 'Manabí'),
              ButtonSection(),
              TextSection(
                description:
                    'Es un mirador costero y señal marítima ubicada sobre un cerro o acantilado en la parroquia rural de San Lorenzo, '
                    ', unos 15 km al sur de Manta, en la provincia de Manabí. Es un '
                    'Está al oriente de la ciudad de Puerto López. Es un punto muy buscado por su vista'
                    ' panorámica hacia el océano Pacífico, la costa manabita y el contraste entre mar, acantilados y bosque seco/húmedo ',
              ),
              Divider(),
            ],
          ),
        ),
      ),
    );
  }
}

class TitleSection extends StatelessWidget {
  const TitleSection({super.key, required this.name, required this.location});

  final String name;
  final String location;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Row(
        children: [
          Expanded(
            /*1*/
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /*2*/
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                Text(
                  location,
                  style: TextStyle(
                    color: const Color.fromARGB(255, 158, 160, 160),
                  ),
                ),
              ],
            ),
          ),
          /*3*/
          Icon(Icons.star, color: const Color.fromARGB(255, 244, 101, 54)),
          const Text('50'),
        ],
      ),
    );
  }
}

class ButtonSection extends StatelessWidget {
  const ButtonSection({super.key});

  @override
  Widget build(BuildContext context) {
    final Color color = Theme.of(context).primaryColor;
    return SizedBox(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          ButtonWithText(color: color, icon: Icons.call, label: 'LLAMA'),
          ButtonWithText(color: color, icon: Icons.near_me, label: 'RUTA'),
          ButtonWithText(color: color, icon: Icons.share, label: 'COMPARTE'),
        ],
      ),
    );
  }
}

class ButtonWithText extends StatelessWidget {
  const ButtonWithText({
    super.key,
    required this.color,
    required this.icon,
    required this.label,
  });

  final Color color;
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: color),
        Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: color,
            ),
          ),
        ),
      ],
    );
  }
}

class TextSection extends StatelessWidget {
  const TextSection({super.key, required this.description});

  final String description;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Text(description, softWrap: true),
    );
  }
}

class ImageSection extends StatelessWidget {
  const ImageSection({super.key, required this.image});

  final String image;

  @override
  Widget build(BuildContext context) {
    return Image.asset(image, width: 600, height: 240, fit: BoxFit.cover);
  }
}