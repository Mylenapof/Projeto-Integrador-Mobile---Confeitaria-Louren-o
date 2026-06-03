import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';

import '../../widgets/side_menu.dart';

import '../../providers/auth_provider.dart';

import '../../data/models/order.dart';
import '../../data/repositories/order_repository.dart';

class EncomendasScreen extends ConsumerStatefulWidget {
  const EncomendasScreen({super.key});

  @override
  ConsumerState<EncomendasScreen> createState() =>
      _EncomendasScreenState();
}

class _EncomendasScreenState
    extends ConsumerState<EncomendasScreen> {

  int _tipoSelecionado = 0;

  String? _tipoProduto;
  String? _tamanho;

  final _saborController = TextEditingController();
  final _decoracaoController = TextEditingController();
  final _obsController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  static const _tiposProduto = [
    'Bolo',
    'Torta',
    'Cupcakes',
    'Docinhos',
    'Outro',
  ];

  static const _tamanhos = [
    'Pequeno (10 fatias)',
    'Médio (20 fatias)',
    'Grande (30 fatias)',
    'Personalizado',
  ];

  static const _tiposSalgado = [
    'Coxinha',
    'Esfiha',
    'Kibe',
    'Empada',
    'Bolinha de Queijo',
    'Misto',
  ];

  static const _quantidadesSalgado = [
    '100 unidades',
    '200 unidades',
    '300 unidades',
    '500 unidades',
  ];

  @override
  void dispose() {
    _saborController.dispose();
    _decoracaoController.dispose();
    _obsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      drawer: const SideMenu(),

      appBar: AppBar(
        backgroundColor: AppColors.surface,

        leading: Builder(
          builder: (ctx) => IconButton(
            icon: const Icon(
              Icons.menu,
              color: AppColors.primary,
            ),

            onPressed: () => Scaffold.of(ctx).openDrawer(),
          ),
        ),

        title: const Text(
          'Lourenço',

          style: TextStyle(
            color: AppColors.primary,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Form(
          key: _formKey,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              // Título
              const Text(
                AppStrings.encomendas,

                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),

              const SizedBox(height: 4),

              const Text(
                'Personalize seu pedido ou encomende centos de salgados',

                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 13,
                ),
              ),

              const SizedBox(height: 20),

              // Tipo
              _TipoCard(
                titulo: AppStrings.encPersonalizada,
                subtitulo:
                    'Bolos, tortas e doces especiais sob medida',

                icon: Icons.cake_outlined,

                selecionado: _tipoSelecionado == 0,

                onTap: () {
                  setState(() {
                    _tipoSelecionado = 0;
                    _tipoProduto = null;
                    _tamanho = null;
                  });
                },
              ),

              const SizedBox(height: 10),

              _TipoCard(
                titulo: AppStrings.centoSalgados,

                subtitulo:
                    'Salgados fritos e assados para eventos',

                icon: Icons.restaurant_outlined,

                selecionado: _tipoSelecionado == 1,

                onTap: () {
                  setState(() {
                    _tipoSelecionado = 1;
                    _tipoProduto = null;
                    _tamanho = null;
                  });
                },
              ),

              const SizedBox(height: 24),

              // Formulário
              Container(
                padding: const EdgeInsets.all(16),

                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(16),

                  border: Border.all(
                    color: AppColors.surfacePink,
                  ),
                ),

                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,

                  children: [

                    const Text(
                      'Detalhes da Encomenda',

                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                      ),
                    ),

                    const SizedBox(height: 16),

                    // PERSONALIZADA
                    if (_tipoSelecionado == 0) ...[

                      DropdownButtonFormField<String>(
                        value: _tipoProduto,

                        decoration: const InputDecoration(
                          labelText: 'Tipo de Produto',
                        ),

                        hint: const Text(
                          'Selecione o tipo',
                        ),

                        items: _tiposProduto.map((t) {
                          return DropdownMenuItem(
                            value: t,
                            child: Text(t),
                          );
                        }).toList(),

                        validator: (v) {
                          if (v == null) {
                            return 'Selecione o tipo de produto';
                          }
                          return null;
                        },

                        onChanged: (v) {
                          setState(() {
                            _tipoProduto = v;
                          });
                        },
                      ),

                      const SizedBox(height: 12),

                      DropdownButtonFormField<String>(
                        value: _tamanho,

                        decoration: const InputDecoration(
                          labelText: 'Tamanho',
                        ),

                        hint: const Text(
                          'Selecione o tamanho',
                        ),

                        items: _tamanhos.map((t) {
                          return DropdownMenuItem(
                            value: t,
                            child: Text(t),
                          );
                        }).toList(),

                        validator: (v) {
                          if (v == null) {
                            return 'Selecione o tamanho';
                          }
                          return null;
                        },

                        onChanged: (v) {
                          setState(() {
                            _tamanho = v;
                          });
                        },
                      ),

                      const SizedBox(height: 12),

                      TextFormField(
                        controller: _saborController,

                        decoration: const InputDecoration(
                          labelText: 'Sabor / Recheio',

                          hintText:
                              'Ex: Chocolate com brigadeiro',
                        ),

                        validator: (v) {
                          if (v == null || v.isEmpty) {
                            return 'Informe o sabor ou recheio';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 12),

                      TextFormField(
                        controller: _decoracaoController,

                        decoration: const InputDecoration(
                          labelText: 'Decoração / Tema',

                          hintText:
                              'Descreva a decoração desejada',
                        ),
                      ),

                      const SizedBox(height: 12),
                    ],

                    // SALGADOS
                    if (_tipoSelecionado == 1) ...[

                      DropdownButtonFormField<String>(
                        value: _tipoProduto,

                        decoration: const InputDecoration(
                          labelText: 'Tipo de Salgado',
                        ),

                        hint: const Text(
                          'Selecione o tipo',
                        ),

                        items: _tiposSalgado.map((t) {
                          return DropdownMenuItem(
                            value: t,
                            child: Text(t),
                          );
                        }).toList(),

                        validator: (v) {
                          if (v == null) {
                            return 'Selecione o tipo de salgado';
                          }
                          return null;
                        },

                        onChanged: (v) {
                          setState(() {
                            _tipoProduto = v;
                          });
                        },
                      ),

                      const SizedBox(height: 12),

                      DropdownButtonFormField<String>(
                        value: _tamanho,

                        decoration: const InputDecoration(
                          labelText: 'Quantidade',
                        ),

                        hint: const Text(
                          'Selecione a quantidade',
                        ),

                        items:
                            _quantidadesSalgado.map((t) {
                          return DropdownMenuItem(
                            value: t,
                            child: Text(t),
                          );
                        }).toList(),

                        validator: (v) {
                          if (v == null) {
                            return 'Selecione a quantidade';
                          }
                          return null;
                        },

                        onChanged: (v) {
                          setState(() {
                            _tamanho = v;
                          });
                        },
                      ),

                      const SizedBox(height: 12),
                    ],

                    // OBSERVAÇÕES
                    TextFormField(
                      controller: _obsController,
                      maxLines: 3,

                      decoration: const InputDecoration(
                        labelText:
                            'Observações Adicionais',

                        hintText:
                            'Alergias, preferências...',

                        alignLabelWithHint: true,
                      ),
                    ),

                    const SizedBox(height: 24),

                    // BOTÃO
                    ElevatedButton.icon(
                      onPressed: _enviarEncomenda,

                      icon: const Icon(
                        Icons.send_outlined,
                      ),

                      label: const Text(
                        'Enviar Encomenda',
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  // ENVIO
  Future<void> _enviarEncomenda() async {

    if (!_formKey.currentState!.validate()) return;

    final user = ref.read(authProvider);

    if (user == null) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Faça login para enviar uma encomenda',
          ),

          backgroundColor: AppColors.warning,
        ),
      );

      return;
    }

    final order = OrderModel(
      userId: user.id!,

      tipo: _tipoSelecionado == 0
          ? 'personalizada'
          : 'salgados',

      tipoProduto: _tipoProduto,

      tamanho: _tamanho,

      sabor: _saborController.text,

      decoracao: _decoracaoController.text,

      observacoes: _obsController.text,

      criadoEm: DateTime.now().toIso8601String(),
    );

    await OrderRepository().inserir(order);

    if (!mounted) return;

    showDialog(
      context: context,

      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),

        title: const Row(
          children: [

            Icon(
              Icons.check_circle,
              color: AppColors.success,
            ),

            SizedBox(width: 8),

            Text(
              'Encomenda enviada!',

              style: TextStyle(
                color: AppColors.primary,
                fontSize: 18,
              ),
            ),
          ],
        ),

        content: const Text(
          'Recebemos sua encomenda.\n'
          'Entraremos em contato em breve para confirmar.',

          style: TextStyle(
            color: AppColors.textSecondary,
          ),
        ),

        actions: [

          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },

            child: const Text('OK'),
          ),
        ],
      ),
    );

    setState(() {
      _tipoProduto = null;
      _tamanho = null;
    });

    _saborController.clear();
    _decoracaoController.clear();
    _obsController.clear();
  }
}

class _TipoCard extends StatelessWidget {

  final String titulo;
  final String subtitulo;
  final IconData icon;

  final bool selecionado;

  final VoidCallback onTap;

  const _TipoCard({
    required this.titulo,
    required this.subtitulo,
    required this.icon,
    required this.selecionado,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    return GestureDetector(
      onTap: onTap,

      child: Container(
        padding: const EdgeInsets.all(16),

        decoration: BoxDecoration(
          color: AppColors.surface,

          borderRadius: BorderRadius.circular(12),

          border: Border.all(
            color: selecionado
                ? AppColors.primary
                : AppColors.surfacePink,

            width: selecionado ? 2 : 1,
          ),
        ),

        child: Row(
          children: [

            Container(
              padding: const EdgeInsets.all(10),

              decoration: BoxDecoration(
                color: selecionado
                    ? AppColors.primary
                    : AppColors.surfacePink,

                borderRadius: BorderRadius.circular(10),
              ),

              child: Icon(
                icon,

                color: selecionado
                    ? AppColors.surface
                    : AppColors.primary,

                size: 24,
              ),
            ),

            const SizedBox(width: 14),

            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  Text(
                    titulo,

                    style: TextStyle(
                      fontWeight: FontWeight.w600,

                      color: selecionado
                          ? AppColors.primary
                          : AppColors.textPrimary,
                    ),
                  ),

                  const SizedBox(height: 2),

                  Text(
                    subtitulo,

                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),

            Icon(
              selecionado
                  ? Icons.radio_button_checked
                  : Icons.radio_button_off,

              color: selecionado
                  ? AppColors.primary
                  : AppColors.textHint,
            ),
          ],
        ),
      ),
    );
  }
}
//Formulário de encomenda personalizada e centos de salgados — exatamente como no protótipo.