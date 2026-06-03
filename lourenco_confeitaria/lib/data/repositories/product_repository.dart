import '../database/database_helper.dart';
import '../models/product.dart';

class ProductRepository {
  final _db = DatabaseHelper.instance;

  Future<List<ProductModel>> buscarTodos() async {
    final db = await _db.database;
    final res = await db.query('products', where: 'disponivel = ?', whereArgs: [1], orderBy: 'nome ASC');
    return res.map(ProductModel.fromMap).toList();
  }

  Future<List<ProductModel>> buscarPorCategoria(int categoryId) async {
    final db = await _db.database;
    final res = await db.query('products', where: 'category_id = ? AND disponivel = ?', whereArgs: [categoryId, 1]);
    return res.map(ProductModel.fromMap).toList();
  }

  Future<ProductModel?> buscarPorId(int id) async {
    final db = await _db.database;
    final res = await db.query('products', where: 'id = ?', whereArgs: [id], limit: 1);
    if (res.isEmpty) return null;
    return ProductModel.fromMap(res.first);
  }

  Future<int> inserir(ProductModel p) async {
    final db = await _db.database;
    return db.insert('products', p.toMap());
  }
}