import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Fondo lavanda claro para contraste
      backgroundColor: const Color.fromARGB(255, 245, 229, 245), 
      appBar: AppBar(
        title: const Text("Categorías de Decisión"),
        backgroundColor: const Color.fromARGB(255, 199, 137, 240),
        elevation: 0,
        // Dos iconos de acciones requeridos
        actions: const [
          Icon(Icons.search),
          SizedBox(width: 15),
          Icon(Icons.notifications_none),
          SizedBox(width: 15),
        ],
      ),
      body: Column(
        children: [
          // ENCABEZADO: Réplica del estilo de la imagen (Welcome Home, Mark)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(25),
            margin: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF512DA8),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text("Selecciona una,", style: TextStyle(color: Colors.white70, fontSize: 16)),
                    Text("Categoría", style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
                  ],
                ),
                const CircleAvatar(
                  radius: 30,
                  backgroundColor: Color(0xFF9575CD),
                  child: Icon(Icons.person, size: 40, color: Colors.white),
                )
              ],
            ),
          ),

          // CUADRICULA DE 6 APARTADOS
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 15,
                crossAxisSpacing: 15,
                childAspectRatio: 0.9, // Ajuste para que quepan bien los 6
                children: [
                  _imageCategoryCard(context, "Comida", "https://raw.githubusercontent.com/alanx12398/imagenes-para-flutter-6-J-11-febrero-2026/refs/heads/main/images.jfif", Colors.deepPurple),
                  _imageCategoryCard(context, "Películas", "https://raw.githubusercontent.com/alanx12398/imagenes-para-flutter-6-J-11-febrero-2026/refs/heads/main/peli.jfif", Colors.indigo),
                  _imageCategoryCard(context, "Viajes", "https://raw.githubusercontent.com/alanx12398/imagenes-para-flutter-6-J-11-febrero-2026/refs/heads/main/destino.jfif", Colors.blueAccent),
                  _imageCategoryCard(context, "Juegos", "https://raw.githubusercontent.com/alanx12398/imagenes-para-flutter-6-J-11-febrero-2026/refs/heads/main/juegos.jfif", Colors.pink),
                  _imageCategoryCard(context, "Ropa", "https://images.unsplash.com/photo-1489987707025-afc232f7ea0f?q=80&w=400", Colors.teal),
                  _imageCategoryCard(context, "Libros", "https://images.unsplash.com/photo-1495446815901-a7297e633e8d?q=80&w=400", Colors.brown),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
        ],
      ),
      
      // BARRA INFERIOR: Estilizada como en la imagen
      bottomNavigationBar: Container(
        margin: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFF512DA8),
          borderRadius: BorderRadius.circular(30),
        ),
        child: BottomNavigationBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white54,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: ""),
            BottomNavigationBarItem(icon: Icon(Icons.add_circle_outline, size: 40), label: ""),
            BottomNavigationBarItem(icon: Icon(Icons.grid_view_rounded), label: ""),
          ],
        ),
      ),
    );
  }

  Widget _imageCategoryCard(BuildContext context, String title, String imageUrl, Color accentColor) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, '/roulette'),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: accentColor.withOpacity(0.15),
              blurRadius: 10,
              offset: const Offset(0, 5),
            )
          ],
        ),
        child: Column(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
                child: Image.network(
                  imageUrl,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, progress) {
                    if (progress == null) return child;
                    return Center(child: CircularProgressIndicator(color: accentColor));
                  },
                  errorBuilder: (context, error, stackTrace) => 
                    Icon(Icons.image_not_supported, size: 40, color: accentColor),
                ),
              ),
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: accentColor.withOpacity(0.05),
                borderRadius: const BorderRadius.vertical(bottom: Radius.circular(25)),
              ),
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: accentColor, 
                  fontWeight: FontWeight.bold, 
                  fontSize: 15
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}