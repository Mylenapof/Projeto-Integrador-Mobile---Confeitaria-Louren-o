class SweetPointsModel {
  final int? id;
  final int userId;
  final int pontos;

  SweetPointsModel({this.id, required this.userId, required this.pontos});

  Map<String, dynamic> toMap() => {'id':id,'user_id':userId,'pontos':pontos};

  factory SweetPointsModel.fromMap(Map<String, dynamic> m) =>
    SweetPointsModel(id: m['id'], userId: m['user_id'], pontos: m['pontos']);
}