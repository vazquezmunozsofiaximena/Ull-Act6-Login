import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios, size: 20, color: Color(0xFF9575CD)),
        ),
      ),
      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text("Bienvenida",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Color(0xFF6A1B9A))),
            const SizedBox(height: 10),
            const Text("Ingresa para ver las novedades", style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 30),
            inputFile(label: "Email"),
            inputFile(label: "Contraseña", obscureText: true),
            const SizedBox(height: 30),
            MaterialButton(
              minWidth: double.infinity,
              height: 60,
              onPressed: () {},
              color: const Color(0xFF9575CD), // Morado
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
              child: const Text("Ingresar", style: TextStyle(color: Colors.white, fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }

  Widget inputFile({label, obscureText = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(label, style: const TextStyle(fontSize: 15, color: Color(0xFF6A1B9A))),
        const SizedBox(height: 5),
        TextField(
          obscureText: obscureText,
          decoration: InputDecoration(
            enabledBorder: OutlineInputBorder(
              borderSide: const BorderSide(color: Color(0xFFE1BEE7)),
              borderRadius: BorderRadius.circular(15),
            ),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
          ),
        ),
        const SizedBox(height: 10),
      ],
    );
  }
}