import 'package:flutter/material.dart';

class EsqueciPilula extends StatefulWidget {
  @override
  _EsqueciPilulaState createState() => _EsqueciPilulaState();
}

class _EsqueciPilulaState extends State<EsqueciPilula> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Esquecimento da Pílula"),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.of(context).pop(); // Volta para a página anterior
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Esqueci de tomar a pílula anticoncepcional: o que fazer?",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 16),
              Text(
                "Revisão médica: Drª. Sheila Sedicias Ginecologista",
                style: TextStyle(
                  fontSize: 16,
                  fontStyle: FontStyle.italic,
                  color: Colors.grey[700],
                ),
              ),
              SizedBox(height: 16),
              Text(
                "No caso de esquecimento do anticoncepcional, é recomendado tomar a pílula esquecida o mais rápido possível, assim que lembrar, para que se possa ter o efeito desejado e impedir a gravidez.",
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(height: 16),
              Text(
                "Esquecimento da pílula de 21 e 24 dias",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Text(
                "No caso das pílulas de 21 e 24 dias, que contêm hormônios combinados, como estrogênio e progesterona, as recomendações variam de acordo com o tempo de esquecimento:",
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(height: 8),
              Text(
                "1. Até 12 horas: Tomar assim que lembrar, sem risco de gravidez.\n"
                    "2. Mais de 12 horas (1ª semana): Tomar assim que lembrar e usar camisinha nos próximos 7 dias. Há risco se houve relação na semana anterior.\n"
                    "3. Mais de 12 horas (2ª semana): Tomar logo que lembrar. Não é preciso usar camisinha e o risco é menor.\n"
                    "4. Mais de 12 horas (3ª semana): Continuar a cartela e emendar com a próxima, sem pausa.",
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(height: 16),
              Text(
                "Esquecimento da pílula de 28 dias",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Text(
                "No caso das pílulas de 28 dias, as recomendações são:\n"
                    "1. Até 3 horas: Tomar assim que lembrar, sem risco de gravidez.\n"
                    "2. Mais de 3 horas: Tomar assim que lembrar e usar camisinha nos próximos 7 dias.",
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(height: 16),
              Text(
                "Esquecimento da pílula de uso contínuo",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Text(
                "Para pílulas de uso contínuo, recomenda-se:\n"
                    "1. Até 12 horas: Tomar assim que lembrar e continuar normalmente.\n"
                    "2. Mais de 12 horas: Tomar imediatamente, mesmo que tenha que tomar 2 juntas. Usar camisinha por 7 dias.",
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(height: 16),
              Text(
                "Quando tomar a pílula do dia seguinte",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Text(
                "A pílula do dia seguinte pode ser usada até 72 horas após a relação sem proteção. Não deve ser usada habitualmente devido à alta concentração hormonal.",
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(height: 16),
              Text(
                "Como saber se fiquei grávida",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Text(
                "Para saber se está grávida, recomenda-se realizar um teste de gravidez, preferencialmente 5 semanas após o esquecimento da pílula, para resultados mais precisos.",
                style: TextStyle(fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
