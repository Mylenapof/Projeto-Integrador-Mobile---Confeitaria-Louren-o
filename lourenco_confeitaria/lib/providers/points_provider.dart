import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models/sweet_points.dart';
import '../data/repositories/sweet_points_repository.dart';
import 'auth_provider.dart';

class PointsNotifier extends StateNotifier<SweetPointsModel?> {
  final SweetPointsRepository _repo;
  final int? userId;

  PointsNotifier(this._repo, this.userId) : super(null) {
    if (userId != null) carregar();
  }

  Future<void> carregar() async {
    if (userId == null) return;
    state = await _repo.buscar(userId!);
  }

  Future<void> adicionarPontos(int pontos) async {
    if (userId == null) return;
    await _repo.adicionar(userId!, pontos);
    await carregar();
  }

  Future<void> resgatarPontos(int pontos) async {
    if (userId == null) return;
    await _repo.resgatar(userId!, pontos);
    await carregar();
  }
}

final pointsProvider = StateNotifierProvider<PointsNotifier, SweetPointsModel?>((ref) {
  final user = ref.watch(authProvider);
  return PointsNotifier(SweetPointsRepository(), user?.id);
});