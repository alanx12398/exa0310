import 'package:flutter/material.dart';

class RouletteScreen extends StatelessWidget {
  const RouletteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Colores basados fielmente en la imagen de referencia (image_08629c.png)
    const Color backgroundBlue = Color(0xFFD0E8FF);
    const Color darkHeaderBlue = Color(0xFF0066CC);
    const Color cardBlue = Color(0xFF89B9F0);
    const Color accentBlue = Color(0xFF154C79);

    return Scaffold(
      backgroundColor: backgroundBlue,
      appBar: AppBar(
        title: const Text("Gira la Ruleta"),
        backgroundColor: darkHeaderBlue,
        elevation: 0,
        actions: const [
          Icon(Icons.refresh),
          SizedBox(width: 15),
          Icon(Icons.share),
          SizedBox(width: 15),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ENCABEZADO (Estilo "Bedroom" de la imagen 3)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(25),
              margin: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: darkHeaderBlue,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text("Categoría:", style: TextStyle(color: Colors.white70, fontSize: 14)),
                      Text("Comida", style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const Icon(Icons.restaurant, size: 45, color: Colors.white30),
                ],
              ),
            ),

            // PANEL CENTRAL DE RULETA (Estilo Termostato 20°C)
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.symmetric(vertical: 40),
              width: double.infinity,
              decoration: BoxDecoration(
                color: cardBlue.withOpacity(0.7),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: Colors.white.withOpacity(0.3)),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      const Icon(Icons.remove, size: 40, color: accentBlue),
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          // Anillo exterior de la ruleta
                          SizedBox(
                            width: 180,
                            height: 180,
                            child: CircularProgressIndicator(
                              value: 0.7, // Simulación de posición
                              strokeWidth: 12,
                              color: Colors.white,
                              backgroundColor: Colors.white24,
                            ),
                          ),
                          // Texto central estilo termostato
                          Column(
                            children: const [
                              Text("PIZZA", 
                                style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)
                              ),
                              Text("OPCIÓN A", 
                                style: TextStyle(color: accentBlue, fontSize: 14, fontWeight: FontWeight.w500)
                              ),
                            ],
                          ),
                        ],
                      ),
                      const Icon(Icons.add, size: 40, color: accentBlue),
                    ],
                  ),
                  const SizedBox(height: 35),
                  // Botón de acción principal
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: darkHeaderBlue,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      elevation: 0,
                    ),
                    onPressed: () {},
                    child: const Text("GIRAR AHORA", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  ),
                ],
              ),
            ),

            // OPCIONES INFERIORES (Estilo Air Conditioner / Lamp / TV)
            _buildOptionCard("Hamburguesa", Icons.fastfood, true, cardBlue, accentBlue),
            _buildOptionCard("Ensalada", Icons.eco, false, cardBlue, accentBlue),
            
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 25),
              child: TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Volver a categorías", 
                  style: TextStyle(color: accentBlue, fontWeight: FontWeight.bold)
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget para las tarjetas de opciones con switch
  Widget _buildOptionCard(String name, IconData icon, bool isActive, Color cardColor, Color textColor) {
    return Container(
      margin: const EdgeInsets.only(left: 20, right: 20, top: 15),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: BoxDecoration(
        color: cardColor.withOpacity(0.5),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Icon(icon, size: 28, color: textColor),
          const SizedBox(width: 20),
          Expanded(
            child: Text(name, 
              style: TextStyle(fontSize: 18, color: textColor, fontWeight: FontWeight.w600)
            ),
          ),
          Switch(
            value: isActive,
            onChanged: (val) {},
            activeColor: Colors.white,
            activeTrackColor: const Color(0xFF0066CC),
          )
        ],
      ),
    );
  }
}