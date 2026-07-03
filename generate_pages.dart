import 'dart:io';

void main() {
  final pages = {
    'features/splash/presentation/pages/splash_page.dart': 'Splash',
    'features/auth/presentation/pages/login_page.dart': 'Login',
    'features/auth/presentation/pages/register_page.dart': 'Register',
    'features/dashboard/presentation/pages/dashboard_page.dart': 'Dashboard',
    'features/wallet/presentation/pages/wallet_page.dart': 'Wallet',
    'features/category/presentation/pages/category_page.dart': 'Category',
    'features/transaction/presentation/pages/transaction_page.dart':
        'Transaction',
    'features/statistics/presentation/pages/statistics_page.dart': 'Statistics',
    'features/settings/presentation/pages/settings_page.dart': 'Settings',
  };

  pages.forEach((path, name) {
    final file = File('lib/\$path');
    file.createSync(recursive: true);
    file.writeAsStringSync('''
import 'package:flutter/material.dart';
import '../../../../shared/widgets/placeholder_widget.dart';

class \${name}Page extends StatelessWidget {
  const \${name}Page({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderWidget(title: '\$name');
  }
}
''');
  });
}
