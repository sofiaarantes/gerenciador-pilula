import 'package:projeto/models/beans/usuario_model.dart';
import 'package:projeto/sqlite/database_helper.dart';
import 'package:sqflite/sqflite.dart';

class PUser {
  static const String tableName = 'usuario';

  // Salva um novo usuário no banco
  static Future<void> addUser(Usuario user) async {
    final db = await DatabaseHelper.instance.database;  // Usando instance
    await db.insert(
      tableName,
      user.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Recupera todos os usuários do banco
  static Future<List<Usuario>> getUsers() async {
    final db = await DatabaseHelper.instance.database;  // Usando instance
    final List<Map<String, dynamic>> maps = await db.query(tableName);

    return List.generate(maps.length, (i) {
      return Usuario.fromMap(maps[i]);
    });
  }

  // Atualiza um usuário existente
  static Future<void> updateUser(Usuario user) async {
    final db = await DatabaseHelper.instance.database;  // Usando instance
    await db.update(
      tableName,
      user.toMap(),
      where: 'id_usuario = ?',
      whereArgs: [user.idUsuario],
    );
  }

  // Deleta um usuário
  static Future<void> deleteUser(int idUsuario) async {
    final db = await DatabaseHelper.instance.database;  // Usando instance
    await db.delete(
      tableName,
      where: 'id_usuario = ?',
      whereArgs: [idUsuario],
    );
  }
}
