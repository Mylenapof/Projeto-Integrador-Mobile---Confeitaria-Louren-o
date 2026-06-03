class CartItemModel {
  final int? id;
  final int userId;
  final int productId;
  final int quantidade;
  final String? produtoNome;
  final double? produtoPreco;

  CartItemModel({this.id, required this.userId, required this.productId,
    this.quantidade = 1, this.produtoNome, this.produtoPreco});

  Map<String, dynamic> toMap() => {
    'id':id,'user_id':userId,'product_id':productId,'quantidade':quantidade,
  };

  factory CartItemModel.fromMap(Map<String, dynamic> m) => CartItemModel(
    id: m['id'], userId: m['user_id'], productId: m['product_id'],
    quantidade: m['quantidade'], produtoNome: m['nome'], produtoPreco: m['preco'],
  );

  double get total => (produtoPreco ?? 0) * quantidade;
}