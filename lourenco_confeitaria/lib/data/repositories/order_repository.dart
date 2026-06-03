import '../database/database_helper.dart';
import '../models/order.dart';

class OrderRepository {
  final _db = DatabaseHelper.instance;

  Future<int> inserir(OrderModel order) async {
    final db = await _db.database;
    return db.insert('orders', order.toMap());
  }

  Future<List<OrderModel>> buscarPorUsuario(int userId) async {
    final db = await _db.database;
    final res = await db.query('orders',
      where: 'user_id = ?', whereArgs: [userId], orderBy: 'criado_em DESC');
    return res.map(OrderModel.fromMap).toList();
  }
}