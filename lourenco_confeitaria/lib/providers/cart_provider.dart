import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models/cart_item.dart';
import '../data/repositories/cart_repository.dart';
import 'auth_provider.dart';

class CartNotifier extends StateNotifier<List<CartItemModel>> {
  final CartRepository _repo;
  final int? userId;

  CartNotifier(this._repo, this.userId) : super([]) {
    if (userId != null) carregar();
  }

  Future<void> carregar() async {
    if (userId == null) return;
    state = await _repo.buscarItens(userId!);
  }

  Future<void> adicionar(int productId) async {
    if (userId == null) return;
    await _repo.adicionar(CartItemModel(userId: userId!, productId: productId));
    await carregar();
  }

  Future<void> remover(int itemId) async {
    await _repo.remover(itemId);
    await carregar();
  }

  Future<void> limpar() async {
    if (userId == null) return;
    await _repo.limpar(userId!);
    state = [];
  }

  double get total => state.fold(0, (sum, item) => sum + item.total);
  int get quantidade => state.length;
}

final cartProvider = StateNotifierProvider<CartNotifier, List<CartItemModel>>((ref) {
  final user = ref.watch(authProvider);
  return CartNotifier(CartRepository(), user?.id);
});