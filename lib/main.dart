// Importa o pacote de widgets do Flutter com suporte ao Material Design
import 'package:flutter/material.dart';
import '../home.dart';

// Função principal que executa o aplicativo
void main() {
  // Inicializa o app com um widget MaterialApp, define a tela inicial como "Home"
  runApp(
    MaterialApp(
      home: Home(),
      debugShowCheckedModeBanner:
          false, // Remove a faixa "debug" do canto superior
    ),
  );
}
