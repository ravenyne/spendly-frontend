class WalletRequestModel {
  final String name;
  final double balance;
  final String color;
  final String icon;

  WalletRequestModel({
    required this.name,
    required this.balance,
    required this.color,
    required this.icon,
  });

  Map<String, dynamic> toJson() {
    return {'name': name, 'balance': balance, 'color': color, 'icon': icon};
  }
}
