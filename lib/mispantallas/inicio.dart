import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Mantenemos un AppBar con tus requerimientos de color e iconos
      appBar: AppBar(
        title: const Text("Bienvenido"),
        backgroundColor: const Color(0xFF7B61FF), // Tono morado/azul de tu código previo
        elevation: 0,
        actions: const [
          Icon(Icons.info_outline), 
          SizedBox(width: 15),
          Icon(Icons.help_center),
          SizedBox(width: 15),
        ],
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          // Degradado de fondo similar al de la imagen
          gradient: LinearGradient(
            colors: [Color.fromARGB(255, 179, 255, 179), Color(0xFFD0E8FF)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Tus datos personales en la parte superior
            const Text(
              "Alan Antonio Pacheco Gutierrez",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF4A4A4A), 
                fontSize: 20, 
                fontWeight: FontWeight.bold
              ),
            ),
            const Text(
              "Grupo: 6-J",
              style: TextStyle(color: Color(0xFF666666), fontSize: 16),
            ),
            const SizedBox(height: 40),

            // EL CUADRO DE LOGIN (Efecto exacto a la imagen)
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 40),
              padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
              decoration: BoxDecoration(
                // Color azul translúcido con degradado interno
                gradient: LinearGradient(
                  colors: [
                    const Color.fromARGB(255, 230, 240, 137).withOpacity(0.7),
                    const Color(0xFF6DA4E7).withOpacity(0.8),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  )
                ],
                border: Border.all(color: Colors.white.withOpacity(0.2)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    "Welcome!",
                    style: TextStyle(
                      color: Color(0xFF154C79),
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 25),
                  
                  // Campo de Usuario con icono circular pequeño
                  _buildTextField(Icons.person_outline, "Usuario"),
                  const SizedBox(height: 15),
                  
                  // Campo de Password con icono circular pequeño
                  _buildTextField(Icons.lock_outline, "Contraseña", obscure: true),
                  const SizedBox(height: 25),

                  // Botón "Sign In" con estilo exacto
                  SizedBox(
                    width: double.infinity,
                    height: 45,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 112, 0, 204),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ),
                      onPressed: () => Navigator.pushNamed(context, '/home'),
                      child: const Text(
                        "Sign in",
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 15),
                  
                  // Link de Crear Cuenta
                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      "Create Account",
                      style: TextStyle(color: Color(0xFF4A86C5), fontSize: 13),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 100), // Espacio para balancear visualmente
          ],
        ),
      ),
    );
  }

  // Widget para replicar los inputs de la imagen
  Widget _buildTextField(IconData icon, String hint, {bool obscure = false}) {
    return Container(
      height: 45,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: TextField(
        obscureText: obscure,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
          prefixIcon: Container(
            margin: const EdgeInsets.all(8),
            decoration: const BoxDecoration(
              color: Color(0xFFE0EAFC),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 18, color: Colors.blueAccent),
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 10),
        ),
      ),
    );
  }
}