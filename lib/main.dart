import 'package:flutter/material.dart';
import 'login.dart';  // Importante: conecta con login.dart
import 'signup.dart'; // Importante: conecta con signup.dart

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: HomePage(),
  ));
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: MediaQuery.of(context).size.height,
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 50),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              colors: [Color(0xFFFCE4EC), Colors.white],
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Column(
                children: const [
                  Text("Mi Boutique",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 40, color: Color(0xFF6A1B9A))),
                  SizedBox(height: 20),
                  Text("Elegancia y estilo en cada detalle.",
                    textAlign: TextAlign.center, style: TextStyle(color: Colors.grey, fontSize: 16)),
                ],
              ),
              // Representación visual (Icono en lugar de imagen para evitar errores de assets)
              const Icon(Icons.shopping_bag_outlined, size: 150, color: Color(0xFFF06292)),
              Column(
                children: <Widget>[
                  MaterialButton(
                    minWidth: double.infinity,
                    height: 60,
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => LoginPage()));
                    },
                    shape: RoundedRectangleBorder(
                      side: const BorderSide(color: Color(0xFF9575CD)),
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: const Text("Login", style: TextStyle(fontSize: 18, color: Color(0xFF6A1B9A))),
                  ),
                  const SizedBox(height: 20),
                  MaterialButton(
                    minWidth: double.infinity,
                    height: 60,
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => SignupPage()));
                    },
                    color: const Color(0xFFF06292),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
                    child: const Text("Sign up", style: TextStyle(color: Colors.white, fontSize: 18)),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}