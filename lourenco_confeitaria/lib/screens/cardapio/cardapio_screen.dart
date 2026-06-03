import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../providers/product_provider.dart';
import '../../providers/cart_provider.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/product_card.dart';
import '../../widgets/side_menu.dart';

class CardapioScreen extends ConsumerStatefulWidget {
  const CardapioScreen({super.key});

  @override
  ConsumerState<CardapioScreen> createState() => _CardapioScreenState();
}

class _CardapioScreenState extends ConsumerState<CardapioScreen> {
  String _categoriaSelecionada = 'Todos';

  static const _categorias = [
    'Todos', 'Cupcakes', 'Bolos', 'Macarons',
    'Tortas Doces', 'Salgados', 'Donuts', 'Docinhos', 'Especiais',
  ];

  @override
  Widget build(BuildContext context) {
    final produtosAsync = ref.watch(productProvider);
    final user = ref.watch(authProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      drawer: const SideMenu(),
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        leading: Builder(
          builder: (ctx) => IconButton(
            icon: const Icon(Icons.menu, color: AppColors.primary),
            onPressed: () => Scaffold.of(ctx).openDrawer(),
          ),
        ),
        title: const Text(
          'Lourenço',
          style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w700),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_bag_outlined, color: AppColors.primary),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 20, 16, 12),
            child: Text(
              AppStrings.cardapio,
              style: TextStyle(
                fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.primary,
              ),
            ),
          ),

          // Chips de categoria
          SizedBox(
            height: 42,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _categorias.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, i) {
                final cat = _categorias[i];
                final selected = cat == _categoriaSelecionada;
                return FilterChip(
                  label: Text(cat),
                  selected: selected,
                  onSelected: (_) => setState(() => _categoriaSelecionada = cat),
                  backgroundColor: AppColors.surface,
                  selectedColor: AppColors.primary,
                  labelStyle: TextStyle(
                    color: selected ? AppColors.surface : AppColors.textSecondary,
                    fontSize: 12,
                    fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
                  ),
                  side: BorderSide(
                    color: selected ? AppColors.primary : AppColors.surfacePink,
                  ),
                  showCheckmark: false,
                );
              },
            ),
          ),
          const SizedBox(height: 12),

          // Grid de produtos — vem do banco
          Expanded(
            child: produtosAsync.when(
              loading: () => const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              ),
              error: (e, _) => Center(
                child: Text('Erro ao carregar: $e',
                  style: const TextStyle(color: AppColors.error)),
              ),
              data: (produtos) {
                final filtrados = _categoriaSelecionada == 'Todos'
                    ? produtos
                    : produtos.where((p) {
                        // Mapear nome da categoria com category_id
                        final catMap = {
                          'Cupcakes': 1, 'Bolos': 2, 'Macarons': 3,
                          'Tortas Doces': 4, 'Salgados': 5,
                          'Donuts': 6, 'Docinhos': 7, 'Especiais': 8,
                        };
                        return p.categoryId == catMap[_categoriaSelecionada];
                      }).toList();

                if (filtrados.isEmpty) {
                  return const Center(
                    child: Text('Nenhum produto nessa categoria',
                      style: TextStyle(color: AppColors.textSecondary)),
                  );
                }

                return GridView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.68,
                  ),
                  itemCount: filtrados.length,
                  itemBuilder: (context, i) {
                    final p = filtrados[i];
                    return ProductCard(
                      nome: p.nome,
                      descricao: p.descricao,
                      preco: p.preco,
                      imagemUrl: p.imagemUrl,
                      onVerDetalhes: () {},
                      onAdicionar: () async {
                        if (user == null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Faça login para adicionar ao carrinho'),
                              backgroundColor: AppColors.warning,
                            ),
                          );
                          return;
                        }
                        await ref.read(cartProvider.notifier).adicionar(p.id!);
                        if (!context.mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('${p.nome} adicionado!'),
                            backgroundColor: AppColors.primary,
                            duration: const Duration(seconds: 2),
                          ),
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

//Grid de produtos com filtro por categoria em chips — igual ao protótipo. Dados mockados por enquanto.