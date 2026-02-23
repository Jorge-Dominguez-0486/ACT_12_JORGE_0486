import 'package:flutter/material.dart';

// ==========================================
// PÁGINA 3
// ==========================================
class Pagina3 extends StatelessWidget {
  const Pagina3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFF59D), // Código hexadecimal para amarillo pastel
        iconTheme: const IconThemeData(color: Colors.black),
        title: const Text(
          'pagina 3 de Jorge 6J',
          style: TextStyle(
            color: Colors.black, 
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        elevation: 0, // Un diseño más plano y moderno
      ),
      body: Center( // Center the column
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // Center vertically in the column
          children: [
            // 1. Icono de palomita
            const Icon(
              Icons.check_circle_outline,
              color: Colors.green,
              size: 100,
            ),
            const SizedBox(height: 20), // Espacio

            // 2. Texto original
            const Text(
              '¡Has llegado al final!',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w300,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 40), // Espacio

            // 3. Botón para volver al inicio
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.lightBlue, // Un color amigable
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              onPressed: () {
                // Navega de vuelta a la ruta inicial ('/') y elimina todas las rutas intermedias.
                Navigator.popUntil(context, ModalRoute.withName('/'));
              },
              child: const Text(
                'Volver a Inicio',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
