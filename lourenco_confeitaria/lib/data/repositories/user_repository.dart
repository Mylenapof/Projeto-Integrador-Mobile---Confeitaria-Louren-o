import '../database/database_helper.dart';
import '../models/user.dart';

class UserRepository {
  final _db = DatabaseHelper.instance;

  Future<int> inserir(UserModel user) async {
    final db = await _db.database;
    return db.insert('users', user.toMap());
  }

  Future<UserModel?> login(String email, String senha) async {
    final db = await _db.database;
    final res = await db.query('users', where: 'email = ? AND senha = ?', whereArgs: [email, senha], limit: 1);
    if (res.isEmpty) return null;
    return UserModel.fromMap(res.first);
  }

  Future<bool> emailExiste(String email) async {
    final db = await _db.database;
    final res = await db.query('users', where: 'email = ?', whereArgs: [email], limit: 1);
    return res.isNotEmpty;
  }

  Future<UserModel?> buscarPorId(int id) async {
    final db = await _db.database;
    final res = await db.query('users', where: 'id = ?', whereArgs: [id], limit: 1);
    if (res.isEmpty) return null;
    return UserModel.fromMap(res.first);
  }
}