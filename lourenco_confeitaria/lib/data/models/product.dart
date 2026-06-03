class ProductModel {
  final int? id;
  final String nome;
  final String descricao;
  final double preco;
  final String? imagemUrl;
  final String? ingredientes;
  final int categoryId;
  final bool disponivel;

  ProductModel({this.id, required this.nome, required this.descricao, required this.preco,
    this.imagemUrl, this.ingredientes, required this.categoryId, this.disponivel = true});

  Map<String, dynamic> toMap() => {
    'id':id,'nome':nome,'descricao':descricao,'preco':preco,
    'imagem_url':imagemUrl,'ingredientes':ingredientes,
    'category_id':categoryId,'disponivel':disponivel ? 1 : 0,
  };

  factory ProductModel.fromMap(Map<String, dynamic> m) => ProductModel(
    id: m['id'], nome: m['nome'], descricao: m['descricao'], preco: m['preco'],
    imagemUrl: m['imagem_url'], ingredientes: m['ingredientes'],
    categoryId: m['category_id'], disponivel: m['disponivel'] == 1,
  );
}