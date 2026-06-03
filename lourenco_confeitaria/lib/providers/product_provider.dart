import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models/product.dart';
import '../data/repositories/product_repository.dart';

final productProvider = FutureProvider<List<ProductModel>>((ref) async {
  return ProductRepository().buscarTodos();
});