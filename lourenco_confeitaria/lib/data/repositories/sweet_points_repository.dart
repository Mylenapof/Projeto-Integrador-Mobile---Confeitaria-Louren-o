import '../database/database_helper.dart';
import '../models/sweet_points.dart';

class SweetPointsRepository {
  final _db = DatabaseHelper.instance;

  Future<SweetPointsModel?> buscar(int userId) async {
    final db = await _db.database;
    final res = await db.query('sweet_points', where: 'user_id = ?', whereArgs: [userId], limit: 1);
    if (res.isEmpty) return null;
    return SweetPointsModel.fromMap(res.first);
  }

  Future<void> adicionar(int userId, int pontos) async {
    final db = await _db.database;
    final atual = await buscar(userId);
    if (atual == null) {
      await db.insert('sweet_points', {'user_id': userId, 'pontos': pontos});
    } else {
      await db.update('sweet_points', {'pontos': atual.pontos + pontos},
        where: 'user_id = ?', whereArgs: [userId]);
    }
  }

  Future<void> resgatar(int userId, int pontos) async {
    final db = await _db.database;
    final atual = await buscar(userId);
    if (atual != null && atual.pontos >= pontos) {
      await db.update('sweet_points', {'pontos': atual.pontos - pontos},
        where: 'user_id = ?', whereArgs: [userId]);
    }
  }
}