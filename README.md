# Calculadora de IMC (Flutter)

Este é um aplicativo Flutter simples que calcula o IMC (Índice de Massa Corporal) do usuário com base no peso e altura informados.

## 📱 Funcionalidades

- Inserção de peso (kg)
- Inserção de altura (cm)
- Cálculo automático do IMC ao pressionar o botão
- Exibição da classificação do IMC (ex: Peso ideal, Obesidade Grau I, etc.)
- Botão para limpar os campos e resetar a informação

## 💻 Tecnologias Utilizadas

- [Flutter](https://flutter.dev/)
- [Dart](https://dart.dev/)
- Material Design

## 🧮 Fórmula Utilizada

\[
IMC = \frac{peso}{altura^2}
\]

- Altura deve ser convertida de centímetros para metros antes do cálculo.

## 🎨 Layout

- AppBar com o título "Calculadora de IMC"
- Ícone central no topo da tela
- Campos centralizados com rótulos verdes
- Botão "Calcular" estilizado em verde
- Resultado apresentado com destaque no final da tela

## 📂 Estrutura Principal

- `main()` - Ponto de entrada do app.
- `Home` - Tela principal do aplicativo.
- `_calculate()` - Lógica para cálculo do IMC.
- `_resetFields()` - Limpa os campos de entrada e reinicia a mensagem informativa.

## ▶️ Como Executar

1. Clone este repositório:
   ```bash
   git clone https://github.com/seu-usuario/flutter-imc-app.git
   ```

2. Acesse o diretório do projeto:
   ```bash
   cd flutter-imc-app
   ```

3. Instale as dependências:
   ```bash
   flutter pub get
   ```

4. Execute o projeto:
   ```bash
   flutter run
   ```

## 📸 Screenshot (opcional)

> *(Adicione uma imagem da interface aqui se desejar)*

## 📄 Licença

Este projeto está sob a licença MIT. Veja o arquivo `LICENSE` para mais detalhes.
