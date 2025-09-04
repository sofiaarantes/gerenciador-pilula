import 'package:projeto/models/beans/customizacao_model.dart';
import 'package:projeto/sqlite/database_helper.dart';
import 'package:sqflite/sqflite.dart';

class PCustomizacao {
  static const String tableName = 'customizacao';

  // Salva uma nova customização no banco
  static Future<void> addCustomizacao(Customizacao customizacao) async {
    final db = await DatabaseHelper.instance.database;
    await db.insert(
      tableName,
      customizacao.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Recupera todas as customizações do banco
  // static Future<List<Customizacao>> getCustomizacoes() async {
  //   final db = await DatabaseHelper.instance.database;
  //   final List<Map<String, dynamic>> maps = await db.query(tableName);
  //
  //   return List.generate(maps.length, (i) {
  //     return Customizacao.fromMap(maps[i]);
  //   });
  // }

  // Atualiza uma customização existente
  static Future<void> updateCustomizacao(Customizacao customizacao) async {
    final db = await DatabaseHelper.instance.database;
    await db.update(
      tableName,
      customizacao.toMap(),
      where: 'id_customizacao = ?',
      whereArgs: [customizacao.idCustomizacao],
    );
  }

  // Deleta uma customização
  static Future<void> deleteCustomizacao(int idCustomizacao) async {
    final db = await DatabaseHelper.instance.database;
    await db.delete(
      tableName,
      where: 'id_customizacao = ?',
      whereArgs: [idCustomizacao],
    );
  }
}
