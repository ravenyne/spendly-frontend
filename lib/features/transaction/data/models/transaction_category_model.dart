class TransactionCategoryModel {
  final int id;
  final String name;
  final String icon;
  final String color;

  TransactionCategoryModel({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
  });

  factory TransactionCategoryModel.fromJson(Map<String, dynamic> json) {
    return TransactionCategoryModel(
      id: json['id'] is int
          ? json['id']
          : int.tryParse(json['id'].toString()) ?? 0,
      name: json['name'] ?? '',
      icon: json['icon'] ?? 'category',
      color: json['color'] ?? '#6200EE',
    );
  }
}
