class CategoryRequestModel {
  final String name;
  final String icon;
  final String color;

  CategoryRequestModel({
    required this.name,
    required this.icon,
    required this.color,
  });

  Map<String, dynamic> toJson() {
    return {'name': name, 'icon': icon, 'color': color};
  }
}
