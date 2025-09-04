import 'package:flutter/material.dart';
import 'package:projeto/services/api_service.dart';
import 'package:projeto/views/detalhes_conteudo.dart';

class Conteudos extends StatefulWidget {
  @override
  _ConteudosState createState() => _ConteudosState();
}

class _ConteudosState extends State<Conteudos> {
  // final ApiService apiService = ApiService();
  // List<dynamic> conteudos = [];
  // bool isLoading = true;
  //
  // @override
  // void initState() {
  //   super.initState();
  //   _fetchConteudos();
  // }
  //
  // void _fetchConteudos() async {
  //   try {
  //     final data = await apiService.fetchConteudos();
  //     setState(() {
  //       conteudos = data;
  //       isLoading = false;
  //     });
  //   } catch (e) {
  //     setState(() {
  //       isLoading = false;
  //     });
  //     print("Erro ao carregar conteúdos: $e");
  //   }
  // }
  //
  @override
  Widget build(BuildContext context) {
      return Scaffold(
  //     body: isLoading
  //         ? Center(child: CircularProgressIndicator())
  //         : conteudos.isEmpty
  //         ? Center(child: Text("Nenhum conteúdo encontrado"))
  //         : SingleChildScrollView(
  //       child: Container(
  //         color: Colors.pink.shade200.withOpacity(0.2),
  //         child: Column(
  //           children: [
  //             Padding(
  //               padding: const EdgeInsets.all(20.0),
  //               child: const Text("Conteúdos",
  //                   style: TextStyle(color: Colors.pink, fontSize: 30)),
  //             ),
  //             _buildCategoria("Métodos Contraceptivos"),
  //             _buildCategoria("Doenças Femininas"),
  //           ],
  //         ),
  //       ),
  //     ),
  //   );
  // }
  //
  // Widget _buildCategoria(String titulo) {
  //   return Padding(
  //     padding: const EdgeInsets.all(20.0),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Text(titulo, style: TextStyle(color: Colors.pink, fontSize: 24)),
  //         SizedBox(height: 10),
  //         SingleChildScrollView(
  //           scrollDirection: Axis.horizontal,
  //           child: Row(
  //             children: conteudos.map((conteudo) {
  //               return GestureDetector(
  //                 onTap: () {
  //                   Navigator.push(
  //                     context,
  //                     MaterialPageRoute(
  //                       builder: (context) =>
  //                           DetalhesConteudo(conteudo: conteudo),
  //                     ),
  //                   );
  //                 },
  //                 child: ClipRRect(
  //                   borderRadius: BorderRadius.circular(30),
  //                   child: Container(
  //                     width: 150,
  //                     height: 200,
  //                     color: Colors.white,
  //                     child: Column(
  //                       children: [
  //                         Expanded(
  //                           child: Image.network(
  //                             conteudo['img'],
  //                             fit: BoxFit.cover,
  //                             width: double.infinity,
  //                           ),
  //                         ),
  //                         Padding(
  //                           padding: const EdgeInsets.all(8.0),
  //                           child: Text(
  //                             conteudo['titulo'],
  //                             style: TextStyle(fontSize: 16, color: Colors.pink),
  //                             textAlign: TextAlign.center,
  //                             maxLines: 2,
  //                             overflow: TextOverflow.ellipsis,
  //                           ),
  //                         ),
  //                       ],
  //                     ),
  //                   ),
  //                 ),
  //               );
  //             }).toList(),
  //           ),
  //         ),
  //       ],
  //     ),
     );
   }
}
