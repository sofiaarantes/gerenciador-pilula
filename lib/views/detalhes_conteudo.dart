// import 'package:flutter/material.dart';
//
// class DetalhesConteudo extends StatelessWidget {
//   final Map<String, dynamic> conteudo;
//
//   DetalhesConteudo({required this.conteudo});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(conteudo['titulo']),
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back),
//           onPressed: () {
//             Navigator.pop(context);
//           },
//         ),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Image.network(conteudo['img'], fit: BoxFit.cover),
//             SizedBox(height: 20),
//             Text(
//               conteudo['titulo'],
//               style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//             ),
//             SizedBox(height: 10),
//             Text(
//               conteudo['texto'],
//               style: TextStyle(fontSize: 16),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
