import 'package:flutter/material.dart';

// ==========================================
// PÁGINA 2
// ==========================================
class Pagina2 extends StatelessWidget {
  const Pagina2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.yellow,
        iconTheme: const IconThemeData(color: Colors.white), // Botón de retroceso blanco
        title: const Text(
          'segunda pagina de Jorge 6J',
          style: TextStyle(
            color: Colors.pink, 
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Imagen desde la red con bordes redondeados
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.network(
                'https://raw.githubusercontent.com/Jorge-Dominguez-0486/imagenes-para-flutter-6J-11-02-2026/refs/heads/main/libro1.png',
                width: 300,
                height: 200,
                fit: BoxFit.cover,
                // Un pequeño indicador mientras carga la imagen
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return const SizedBox(
                    width: 300,
                    height: 200,
                    child: Center(child: CircularProgressIndicator()),
                  );
                },
              ),
            ),
            const SizedBox(height: 50),
            
            // Botón para ir a la Página 3
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.yellow,
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              onPressed: () {
                Navigator.pushNamed(context, '/pagina3');
              },
              child: const Text(
                'Avanzar a la Página 3',
                style: TextStyle(
                  color: Colors.pink, // Combinando con el texto del AppBar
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