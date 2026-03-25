import 'package:flutter/material.dart';

class SignupPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: const Color(0xFFFDF7FA), // Rosa blanquecino
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios, size: 20, color: Color(0xFF9575CD)),
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          width: double.infinity,
          child: Column(
            children: <Widget>[
              const SizedBox(height: 20),
              const Text("Crear Cuenta",
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Color(0xFF6A1B9A))),
              const SizedBox(height: 10),
              Text("Únete a nuestra exclusiva boutique",
                style: TextStyle(fontSize: 15, color: Colors.grey[600])),
              const SizedBox(height: 30),
              inputFile(label: "Nombre de usuario"),
              inputFile(label: "Email"),
              inputFile(label: "Contraseña", obscureText: true),
              inputFile(label: "Confirmar Contraseña", obscureText: true),
              const SizedBox(height: 20),
              MaterialButton(
                minWidth: double.infinity,
                height: 60,
                onPressed: () {},
                color: const Color(0xFFF06292), // Rosa fuerte
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
                child: const Text("Registrarse", style: TextStyle(color: Colors.white, fontSize: 18)),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Text("¿Ya tienes cuenta?"),
                  Text(" Inicia Sesión", style: TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF9575CD))),
                ],
              )
            ],
          ),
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
            contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 10),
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