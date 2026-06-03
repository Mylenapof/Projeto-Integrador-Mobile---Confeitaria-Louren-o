import '../database/database_helper.dart';
import '../models/cart_item.dart';

class CartRepository {
  final _db = DatabaseHelper.instance;

  Future<List<CartItemModel>> buscarItens(int userId) async {
    final db = await _db.database;
    final res = await db.rawQuery('''
      SELECT c.*, p.nome, p.preco
      FROM cart_items c
      INNER JOIN products p ON c.product_id = p.id
      WHERE c.user_id = ?
    ''', [userId]);
    return res.map(CartItemModel.fromMap).toList();
  }

  Future<void> adicionar(CartItemModel item) async {
    final db = await _db.database;
    final existing = await db.query('cart_items',
      where: 'user_id = ? AND product_id = ?', whereArgs: [item.userId, item.productId], limit: 1);
    if (existing.isNotEmpty) {
      final atual = existing.first['quantidade'] as int;
      await db.update('cart_items', {'quantidade': atual + 1},
        where: 'id = ?', whereArgs: [existing.first['id']]);
    } else {
      await db.insert('cart_items', item.toMap());
    }
  }

  Future<void> remover(int id) async {
    final db = await _db.database;
    await db.delete('cart_items', where: 'id = ?', whereArgs: [id]);
  }

  Future<void> limpar(int userId) async {
    final db = await _db.database;
    await db.delete('cart_items', where: 'user_id = ?', whereArgs: [userId]);
  }
}