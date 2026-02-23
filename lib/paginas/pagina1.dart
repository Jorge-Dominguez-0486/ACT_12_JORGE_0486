import 'package:flutter/material.dart';

// ==========================================
// PÁGINA 1
// ==========================================
class Pagina1 extends StatelessWidget {
  const Pagina1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Un fondo ligeramente gris para que el AppBar blanco resalte
      backgroundColor: Colors.grey[50], 
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 2, // Le da una sombra elegante al AppBar
        // Configura los iconos en color blanco (Nota: sobre fondo blanco no se verán mucho)
        iconTheme: const IconThemeData(color: Colors.white), 
        title: const Text(
          'inicio Domínguez Jorge 6J',
          style: TextStyle(
            color: Colors.lightBlue, 
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        // Agregamos un icono de ejemplo para aplicar la regla del icono blanco
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {},
          )
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Contenedor redondeado
            Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                color: Colors.lightGreen,
                borderRadius: BorderRadius.circular(20), // Bordes redondeados
                boxShadow: [ // Sombra para darle un aspecto más profesional
                  BoxShadow(
                    color: Colors.black,
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: const Center(
                child: Text(
                  'Hola Mundo',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 50), // Espaciado entre el contenedor y el botón
            
            // Botón para ir a la Página 2
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red[300], // Rojo claro
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30), // Botón redondeado elegante
                ),
                elevation: 3,
              ),
              onPressed: () {
                // Navegación por ruta nombrada
                Navigator.pushNamed(context, '/pagina2');
              },
              child: const Text(
                'Ir a Página 2',
                style: TextStyle(
                  color: Colors.white, // El blanco contrasta perfecto con el rojo claro
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}