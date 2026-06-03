class OrderModel {
  final int? id;
  final int userId;
  final String tipo;
  final String? tipoProduto;
  final String? tamanho;
  final String? sabor;
  final String? decoracao;
  final String? observacoes;
  final String status;
  final String criadoEm;

  OrderModel({this.id, required this.userId, required this.tipo, this.tipoProduto,
    this.tamanho, this.sabor, this.decoracao, this.observacoes,
    this.status = 'pendente', required this.criadoEm});

  Map<String, dynamic> toMap() => {
    'id':id,'user_id':userId,'tipo':tipo,'tipo_produto':tipoProduto,
    'tamanho':tamanho,'sabor':sabor,'decoracao':decoracao,
    'observacoes':observacoes,'status':status,'criado_em':criadoEm,
  };

  factory OrderModel.fromMap(Map<String, dynamic> m) => OrderModel(
    id: m['id'], userId: m['user_id'], tipo: m['tipo'], tipoProduto: m['tipo_produto'],
    tamanho: m['tamanho'], sabor: m['sabor'], decoracao: m['decoracao'],
    observacoes: m['observacoes'], status: m['status'], criadoEm: m['criado_em'],
  );
}