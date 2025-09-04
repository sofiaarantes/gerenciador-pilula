import 'package:flutter/material.dart';

class PilulaFunciona extends StatefulWidget {
  @override
  _PilulaFuncionaState createState() => _PilulaFuncionaState();
}

class _PilulaFuncionaState extends State<PilulaFunciona> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Funcionamento da Pílula"),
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
                "Como a Pílula Anticoncepcional Funciona",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 16),
              Text(
                "Um método confiável e eficiente",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey[700],
                ),
              ),
              SizedBox(height: 16),
              Text(
                "A pílula anticoncepcional é um dos métodos mais usados para evitar a gravidez. "
                    "Ela contém hormônios sintéticos que imitam o estrogênio e a progesterona naturais do corpo. "
                    "Esses hormônios atuam de diversas formas para evitar a ovulação e dificultar a gravidez.",
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(height: 16),
              Text(
                "Como ela age no corpo",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Text(
                "1. Bloqueia a ovulação: A pílula impede que o ovário libere óvulos, evitando assim a fertilização.\n"
                    "2. Altera o muco cervical: O muco no colo do útero se torna mais espesso, dificultando a passagem dos espermatozoides.\n"
                    "3. Modifica o revestimento do útero: O endométrio se torna menos receptivo para a implantação de um óvulo fertilizado.",
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(height: 16),
              Text(
                "Benefícios e precauções",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Text(
                "Além de prevenir a gravidez, a pílula pode ajudar a regular ciclos menstruais, reduzir cólicas e tratar condições como a síndrome dos ovários policísticos. "
                    "No entanto, é importante usá-la sob orientação médica para garantir sua eficácia e evitar possíveis efeitos colaterais.",
                style: TextStyle(fontSize: 16),
              ),
              SizedBox(height: 16),
              Text(
                "Qualquer dúvida consultar um(a) ginecologista",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey[700],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
