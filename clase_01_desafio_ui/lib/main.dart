import 'package:flutter/material.dart';

void main() => runApp(const DesafioClaseUnoApp());

class DesafioClaseUnoApp extends StatelessWidget {
  const DesafioClaseUnoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      // Tema mínimo para un look consistente
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.deepPurple,
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(),
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  /// controlador para el TextField
  final TextEditingController _controller = TextEditingController();

  /// helper para voler a estado inicial
  void _reset() {
    setState(() {
      _text = 'Hola Flutter 👋';
      _color = Colors.black;
      _fontSize = 24;
      _showText = true;
      _controller.text = _text; // sincroniza el TextField
    });
  }

  /// /* variables de estado */
  bool _showText = true; //si el texto es visible o no
  String _text = 'Hola Flutter 👋'; //contenido del texto
  Color _color = Colors.black; //color en el que se dibja el texto
  double _fontSize = 24; //tamaño de la fuente

  /// /* función de debug, cada vez que se la llama, se imprime en la terminal el estado actual */
  void _logState(String from) {
    debugPrint(
      '[$from] showText=$_showText, text="$_text", color=$_color, fontSize=$_fontSize',
    );
  }

  void _mostrar() {
    setState(() {
      _showText = true;
      if (_text.isEmpty) _text = 'Hola Flutter 👋';
    });
    _logState('mostrar()');
  }

  void _borrar() {
    setState(() => _showText = false);
    _logState('borrar()');
  }

  /// helper para “envolver” secciones y ver límites visualmente
  Widget _box(Widget child) => Container(
    width: double.infinity,
    margin: const EdgeInsets.symmetric(vertical: 8),
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      border: Border.all(color: Colors.purpleAccent, width: 1.5),
      borderRadius: BorderRadius.circular(12),
    ),
    child: child,
  );

  // botón de acción uniforme
  Widget _actionButton({
    required VoidCallback onPressed,
    required String label,
    IconData? icon,
    ButtonStyle? style,
  }) => icon == null
      ? ElevatedButton(onPressed: onPressed, style: style, child: Text(label))
      : ElevatedButton.icon(
          onPressed: onPressed,
          style: style,
          icon: Icon(icon),
          label: Text(label),
        );

  // botón de color reutilizable
  Widget _colorButton(String label, Color color, String fromLog) {
    return OutlinedButton(
      onPressed: () {
        setState(() {
          _color = color;
          _showText = true;
        });
        _logState(fromLog);
      },
      child: Text(label),
    );
  }

  /// /* método que se ejecuta una sola vez cuando el widget se crea por primera vez, donde usamos _logState('initState') para ver en consola cómo arranca nuestro estado. */
  @override
  void initState() {
    super.initState();
    _controller.text = _text; // ← sincroniza al arrancar
    _logState('initState');
  }

  /// /**/
  @override
  Widget build(BuildContext context) {
    _logState('build'); // vemos cada reconstrucción
    return Scaffold(
      appBar: AppBar(title: const Text('Desafío Clase 1'), centerTitle: true),
      body: SafeArea(
        // evita solaparse con notch / barras
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // área del texto (ENVUELTA con _box)

              // Caja con el TextField (edita _text en vivo)
              _box(
                TextField(
                  controller: _controller,
                  textInputAction: TextInputAction.done, // botón "done"
                  decoration: const InputDecoration(
                    labelText: 'Editar texto',
                    hintText: 'Escribí algo...',
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (value) {
                    setState(() {
                      _text = value;
                      _showText =
                          true; // si estaba oculto lo muestro al escribir
                    });
                    _logState('onChanged TextField');
                  },
                  onSubmitted: (_) =>
                      FocusScope.of(context).unfocus(), // cierra teclado
                ),
              ),

              const SizedBox(height: 8),

              // Fila con botón Reset
              _box(
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _actionButton(
                      onPressed: _reset,
                      label: 'Reset',
                      icon: Icons.refresh,
                    ),
                  ],
                ),
              ),
              //const SizedBox(height: 8),

              //_box(
              Expanded(
                child: _box(
                  Center(
                    child: Visibility(
                      visible: _showText,
                      replacement: const SizedBox.shrink(),
                      child: Text(
                        _text,
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: _fontSize, color: _color),
                      ),
                    ),
                  ),
                ),
              ),
              //const SizedBox(height: 8), // separador
              // fila 1: mostrar / borrar (ENVUELTA con _box)
              _box(
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _actionButton(onPressed: _mostrar, label: 'Mostrar'),
                    _actionButton(onPressed: _borrar, label: 'Borrar'),
                  ],
                ),
              ),
              const SizedBox(height: 8), // separador
              // fila 2: colores (ENVUELTA con _box)
              _box(
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _colorButton('Rojo', Colors.red, 'color rojo'),
                    _colorButton('Azul', Colors.blue, 'color azul'),
                  ],
                ),
              ),
              const SizedBox(height: 8), // separador
              // fila 3: tamaño (ENVUELTA con _box)
              _box(
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    FilledButton.icon(
                      onPressed: () {
                        setState(() {
                          _fontSize = (_fontSize + 4).clamp(12, 64).toDouble();
                          _showText = true;
                        });
                        _logState('agrandar');
                      },
                      icon: const Icon(Icons.add),
                      label: const Text('Grande'),
                    ),
                    FilledButton.icon(
                      onPressed: () {
                        setState(() {
                          _fontSize = (_fontSize - 4).clamp(12, 64).toDouble();
                        });
                        _logState('achicar');
                      },
                      icon: const Icon(Icons.remove),
                      label: const Text('Chico'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
