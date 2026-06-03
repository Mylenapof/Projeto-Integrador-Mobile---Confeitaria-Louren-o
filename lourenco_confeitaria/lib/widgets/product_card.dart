import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_strings.dart';

class ProductCard extends StatelessWidget {
  final String nome;
  final String descricao;
  final double preco;
  final String? imagemUrl;
  final VoidCallback? onVerDetalhes;
  final VoidCallback? onAdicionar;

  const ProductCard({
    super.key,
    required this.nome,
    required this.descricao,
    required this.preco,
    this.imagemUrl,
    this.onVerDetalhes,
    this.onAdicionar,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.surfacePink, width: 0.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Imagem do produto
          ClipRRect(
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(16),
            ),
            child: imagemUrl != null
                ? Image.network(
                    imagemUrl!,
                    height: 120,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => _placeholder(),
                  )
                : _placeholder(),
          ),

          // Informações do produto
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Nome
                Text(
                  nome,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                    color: AppColors.textPrimary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),

                // Descrição
                Text(
                  descricao,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.textSecondary,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),

                // Preço
                Text(
                  'R\$ ${preco.toStringAsFixed(2).replaceAll('.', ',')}',
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 8),

                // Botão Ver Detalhes
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: onVerDetalhes,
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      minimumSize: Size.zero,
                      textStyle: const TextStyle(fontSize: 12),
                    ),
                    child: const Text(AppStrings.verDetalhes),
                  ),
                ),

                // Botão Adicionar (aparece só quando onAdicionar for passado)
                if (onAdicionar != null) ...[
                  const SizedBox(height: 6),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: onAdicionar,
                      icon: const Icon(Icons.add, size: 16),
                      label: const Text(AppStrings.adicionar),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        minimumSize: Size.zero,
                        textStyle: const TextStyle(fontSize: 12),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Placeholder quando não há imagem
  Widget _placeholder() {
    return Container(
      height: 120,
      width: double.infinity,
      color: AppColors.surfacePink,
      child: const Icon(
        Icons.cake_outlined,
        size: 40,
        color: AppColors.primaryLight,
      ),
    );
  }
}
//Este widget é reutilizado na home_screen (sem botão adicionar) e na cardapio_screen (com botão adicionar). O botão "Adicionar" só aparece quando você passar o parâmetro onAdicionar.