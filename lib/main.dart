// Importa o pacote de widgets do Flutter com suporte ao Material Design
import 'package:flutter/material.dart';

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

// Classe principal do app, que é um StatefulWidget (permite mudanças de estado)
class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState(); // Cria o estado associado à tela
}

// Classe que define o estado da tela Home
class _HomeState extends State<Home> {
  // Controladores de texto para peso e altura
  TextEditingController weightController = TextEditingController();
  TextEditingController heightController = TextEditingController();

  // Chave global para validar o formulário
  GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  // Texto que será exibido com o resultado do IMC
  String _infoText = "Informe seus dados!";

  // Função que limpa os campos e reinicia o texto de informação
  void _resetFields() {
    weightController.text = "";
    heightController.text = "";
    setState(() {
      _infoText = "Informe seus dados!";
    });
  }

  // Função que calcula o IMC com base nos dados inseridos
  void _calculate() {
    setState(() {
      double weight = double.parse(weightController.text);
      double height = double.parse(heightController.text) / 100;
      double imc = weight / (height * height);

      if (imc < 18.6)
        _infoText = "Abaixo do Peso (${imc.toStringAsPrecision(4)})";
      else if (imc >= 18.6 && imc < 24.9)
        _infoText = "Peso Ideal (${imc.toStringAsPrecision(4)})";
      else if (imc >= 24.9 && imc < 29.9)
        _infoText = "Levemente Acima do Peso (${imc.toStringAsPrecision(4)})";
      else if (imc >= 29.9 && imc < 34.9)
        _infoText = "Obesidade Grau I (${imc.toStringAsPrecision(4)})";
      else if (imc >= 34.9 && imc < 39.9)
        _infoText = "Obesidade Grau II (${imc.toStringAsPrecision(4)})";
      else if (imc >= 40)
        _infoText = "Obesidade Grau III (${imc.toStringAsPrecision(4)})";
    });
  }

  @override
  Widget build(BuildContext context) {
    // Retorna a estrutura visual da tela
    return Scaffold(
      // Barra superior (AppBar)
      appBar: AppBar(
        title: Text('Calculadora de IMC'), // Título centralizado
        centerTitle: true,
        backgroundColor: Colors.green, // Cor da AppBar
        actions: <Widget>[
          // Botão para limpar os campos (ícone de "refresh")
          IconButton(onPressed: _resetFields, icon: Icon(Icons.refresh)),
        ],
      ),

      backgroundColor: Colors.white, // Cor de fundo da tela
      // Permite rolar a tela caso o teclado apareça ou o conteúdo fique grande
      body: SingleChildScrollView(
        // Define margens laterais do conteúdo
        padding: EdgeInsets.fromLTRB(10.0, 0.0, 10.0, 0.0),

        // Formulário com validação e campos organizados em coluna
        child: Form(
          key: _formKey, // Chave para validar os campos
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch, // Largura total
            children: <Widget>[
              // Ícone de pessoa como ilustração do app
              Icon(Icons.person_outline, size: 120, color: Colors.green),

              // Campo de entrada para o peso
              TextFormField(
                keyboardType: TextInputType.number, // Só números
                decoration: InputDecoration(
                  labelText: "Peso (kg)",
                  labelStyle: TextStyle(color: Colors.green),
                ),
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.green, fontSize: 25.0),
                controller: weightController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Insira seu peso!";
                  }
                  return null;
                },
              ),

              // Campo de entrada para a altura
              TextFormField(
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Altura (cm)",
                  labelStyle: TextStyle(color: Colors.green),
                ),
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.green, fontSize: 25.0),
                controller: heightController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Insira sua altura!";
                  }
                  return null;
                },
              ),

              // Espaçamento e botão de calcular
              Padding(
                padding: EdgeInsets.only(top: 10, bottom: 10),
                child: Container(
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      // Valida os campos antes de calcular
                      if (_formKey.currentState!.validate()) {
                        _calculate();
                      }
                    },
                    child: Text('Calcular', style: TextStyle(fontSize: 20)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
              ),

              // Texto que exibe o resultado do IMC
              Text(
                _infoText,
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.green, fontSize: 25),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
