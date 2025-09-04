import 'package:projeto/sqlite/database_helper.dart';
import 'package:projeto/models/beans/usuario_model.dart';

class CUser {
  /// Carrega todos os usuários salvos no SQLite
  static Future<List<Usuario>> loadUsers() async {
    final db = await DatabaseHelper.instance.database;
    final List<Map<String, dynamic>> userMaps = await db.query('usuario');
    return userMaps.map((userMap) => Usuario.fromMap(userMap)).toList();
  }

  /// Autentica o usuário com email e senha
  static Future<bool> authenticate(String email, String senha) async {
    final db = await DatabaseHelper.instance.database;
    final List<Map<String, dynamic>> userMaps = await db.query(
      'usuario',
      where: 'email = ? AND senha = ?',
      whereArgs: [email, senha],
    );
    return userMaps.isNotEmpty;
  }
  //
  // /// Salva o ID do usuário logado no SQLite
  // static Future<void> setLoggedInUser(int userId) async {
  //   final db = await DatabaseHelper().database;
  //   await db.insert(
  //     'logged_user',
  //     {'user_id': userId},
  //     conflictAlgorithm: ConflictAlgorithm.replace,
  //   );
  // }

  /// Retorna o ID do usuário logado atualmente
  static Future<int?> getLoggedInUser() async {
    final db = await DatabaseHelper.instance.database;
    final List<Map<String, dynamic>> loggedUserMaps =
    await db.query('logged_user', limit: 1);
    if (loggedUserMaps.isNotEmpty) {
      return loggedUserMaps.first['user_id'] as int;
    }
    return null;
  }

  /// Faz logout do usuário removendo seu ID do SQLite
  static Future<void> logout() async {
    final db = await DatabaseHelper.instance.database;
    await db.delete('logged_user');
  }
  //
  // /// Verifica se há um usuário logado
  // static Future<bool> isLoggedIn() async {
  //   final loggedInUserId = await getLoggedInUser();
  //   return loggedInUserId != null;
  // }
}
