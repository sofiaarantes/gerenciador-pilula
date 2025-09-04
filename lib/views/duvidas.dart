import 'package:flutter/material.dart';

class Duvidas extends StatefulWidget {
  @override
  _DuvidasState createState() => _DuvidasState();
}

class _DuvidasState extends State<Duvidas> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Dúvidas sobre a Pílula"),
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
                "6 dúvidas frequentes sobre o uso da pílula anticoncepcional",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 16),
              _buildParagraph(
                "Quem quer prevenir a gravidez sabe que existem diversos tipos de contraceptivos no mercado, certo? Entre eles, está a pílula anticoncepcional, um dos métodos mais utilizados no mundo, especialmente no Brasil.",
              ),
              _buildParagraph(
                "Por questões hormonais e sexuais, é comum que seu uso comece na adolescência e siga até a vida adulta, quando a mulher decidir ter filhos. "
                    "A pílula anticoncepcional é um pequeno comprimido que contém hormônios que impedem seus ovários de ovularem e, como consequência, de fecundarem.",
              ),
              _buildParagraph(
                "Com uma taxa de sucesso bastante alta, é imprescindível optar por pílulas confiáveis e de qualidade, pois se trata da sua saúde e de um assunto sério: gravidez!",
              ),
              _buildParagraph(
                "Pensando nisso, criamos este post para responder a 6 dúvidas frequentes sobre o uso da pílula anticoncepcional. Confira!",
              ),
              _buildTitle("1. Quando começar a cartela?"),
              _buildParagraph(
                "Para ter a maior certeza possível de que não haverá risco de gravidez, o ideal é que a primeira pílula seja ingerida no primeiro dia de menstruação.",
              ),
              _buildParagraph(
                "Isso porque é nesse dia que começa um novo ciclo de ovulação. Dessa forma, os hormônios encontrados no remédio impedirão o corpo de ovular e, portanto, a mulher não entrará no período fértil.",
              ),
              _buildTitle("2. Como ela deve ser tomada?"),
              _buildParagraph(
                "A partir da primeira pílula, deve-se continuar tomando um comprimido por dia, sempre no mesmo horário até o fim da cartela.",
              ),
              _buildTitle("3. Há riscos de engravidar tomando anticoncepcional?"),
              _buildParagraph(
                "Quando ingerida corretamente, a eficácia da pílula é de mais de 90%. Deve-se sempre prestar atenção, pois algumas coisas podem cortar o efeito, como remédios antibióticos e vômitos.",
              ),
              _buildTitle("4. Quais os tipos de pílula anticoncepcional?"),
              _buildParagraph(
                "Existem, basicamente, dois tipos de pílulas: as de progesterona ou minipílulas e as de hormônios combinados. Ambas têm eficácia alta.",
              ),
              _buildTitle("5. Existem efeitos colaterais?"),
              _buildParagraph(
                "Como qualquer remédio, as pílulas anticoncepcionais possuem efeitos colaterais que variam de acordo com cada organismo.",
              ),
              _buildTitle("6. Poderei engravidar depois que parar de tomar?"),
              _buildParagraph(
                "O uso de contraceptivo hormonal não causa infertilidade. Grande parte das mulheres restabelecem a fertilidade logo após pararem de tomar a pílula.",
              ),
              SizedBox(height: 16),
              Text(
                "Lembre-se: nunca comece a tomar a pílula anticoncepcional sem acompanhamento médico!",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.redAccent,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildParagraph(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Text(
        text,
        style: TextStyle(fontSize: 16, height: 1.5),
      ),
    );
  }

  Widget _buildTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 16.0, bottom: 8.0),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
