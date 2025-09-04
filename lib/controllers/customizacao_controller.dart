// import 'package:projeto/repositories/p_customizacao.dart';
// import 'package:projeto/sqlite/database_helper.dart';
// import 'package:projeto/models/beans/usuario_model.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// class CCustomizacao {
//   void carregarDadosCustomizacao() async {
//     try {
//       // Supondo que o `idCustomizacao` esteja armazenado nas preferências ou seja passado pela sessão do usuário
//       int idCustomizacao = await SharedPreferences.getInstance()
//           .then((prefs) => prefs.getInt('idCustomizacao') ?? 0);
//
//       if (idCustomizacao > 0) {
//         var customizacao = await PCustomizacao.buscarPorId(idCustomizacao);
//
//         if (customizacao != null) {
//           setState(() {
//             cartela = customizacao.cartelaTipo.toString(); // Adapte a exibição do tipo
//             hora = TimeOfDay.fromDateTime(customizacao.horaLembrete)
//                 .format(context);
//             mensagem = customizacao.mensagemLembrete;
//           });
//         }
//       }
//     } catch (e) {
//       print('Erro ao carregar dados de customização: $e');
//     }
//   }
// }
