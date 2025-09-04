import 'package:sqflite/sqflite.dart';

class Customizacao {
  final int idCustomizacao;
  final String horaLembrete;
  final String mensagemLembrete;
  final String cartelaTipo;
  final int diaAtual;

  Customizacao({
    required this.idCustomizacao,
    required this.horaLembrete,
    required this.mensagemLembrete,
    required this.cartelaTipo,
    required this.diaAtual,
  });

  // Converte uma instância de Customizacao em um Map.
  // As chaves devem corresponder aos nomes das colunas no banco de dados.
  Map<String, Object?> toMap() {
    return {
      'idCustomizacao': idCustomizacao,
      'horaLembrete': horaLembrete,
      'mensagemLembrete': mensagemLembrete,
      'cartelaTipo': cartelaTipo,
      'diaAtual': diaAtual,
    };
  }

  // Implementa toString para facilitar a visualização das informações
  // sobre cada customizacao ao usar o comando print.
  @override
  String toString() {
    return 'Customizacao{idCustomizacao: $idCustomizacao, horaLembrete: $horaLembrete, '
        'mensagemLembrete: $mensagemLembrete, cartelaTipo: $cartelaTipo, diaAtual: $diaAtual}';
  }
}

