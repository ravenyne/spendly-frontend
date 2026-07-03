import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'core/network/dio_client.dart';
import 'core/router/app_router.dart';
import 'core/services/secure_storage_service.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/data/datasources/auth_remote_data_source.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/usecases/get_current_user_usecase.dart';
import 'features/auth/domain/usecases/login_usecase.dart';
import 'features/auth/domain/usecases/logout_usecase.dart';
import 'features/auth/domain/usecases/register_usecase.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/dashboard/data/datasources/dashboard_remote_data_source.dart';
import 'features/dashboard/data/repositories/dashboard_repository_impl.dart';
import 'features/dashboard/domain/usecases/get_dashboard_usecase.dart';
import 'features/dashboard/domain/usecases/get_monthly_statistics_usecase.dart';
import 'features/dashboard/presentation/bloc/dashboard_bloc.dart';
import 'features/wallet/data/datasources/wallet_remote_data_source.dart';
import 'features/wallet/data/repositories/wallet_repository_impl.dart';
import 'features/wallet/domain/usecases/create_wallet_usecase.dart';
import 'features/wallet/domain/usecases/delete_wallet_usecase.dart';
import 'features/wallet/domain/usecases/get_wallets_usecase.dart';
import 'features/wallet/domain/usecases/update_wallet_usecase.dart';
import 'features/wallet/presentation/bloc/wallet_bloc.dart';
import 'features/transaction/data/datasources/transaction_remote_data_source.dart';
import 'features/transaction/data/repositories/transaction_repository_impl.dart';
import 'features/transaction/domain/usecases/create_transaction_usecase.dart';
import 'features/transaction/domain/usecases/delete_transaction_usecase.dart';
import 'features/transaction/domain/usecases/get_transaction_categories_usecase.dart';
import 'features/transaction/domain/usecases/get_transactions_usecase.dart';
import 'features/transaction/domain/usecases/update_transaction_usecase.dart';
import 'features/transaction/presentation/bloc/transaction_bloc.dart';
import 'features/category/data/datasources/category_remote_data_source.dart';
import 'features/category/data/repositories/category_repository_impl.dart';
import 'features/category/domain/usecases/create_category_usecase.dart';
import 'features/category/domain/usecases/delete_category_usecase.dart';
import 'features/category/domain/usecases/get_categories_usecase.dart';
import 'features/category/domain/usecases/update_category_usecase.dart';
import 'features/category/presentation/bloc/category_bloc.dart';
import 'features/statistics/data/datasources/statistics_remote_data_source.dart';
import 'features/statistics/data/repositories/statistics_repository_impl.dart';
import 'features/statistics/domain/usecases/get_statistics_usecase.dart';
import 'features/statistics/presentation/bloc/statistics_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'features/settings/presentation/bloc/settings_bloc.dart';
import 'features/settings/presentation/bloc/settings_event.dart';
import 'features/settings/presentation/bloc/settings_state.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final sharedPreferences = await SharedPreferences.getInstance();

  // Initialize Core Services
  const secureStorage = FlutterSecureStorage();
  final secureStorageService = SecureStorageService(secureStorage);
  final dioClient = DioClient(Dio(), secureStorageService);

  // Initialize Data Layer
  final authRemoteDataSource = AuthRemoteDataSource(dioClient);
  final authRepository = AuthRepositoryImpl(authRemoteDataSource);

  final dashboardRemoteDataSource = DashboardRemoteDataSource(dioClient);
  final dashboardRepository = DashboardRepositoryImpl(
    dashboardRemoteDataSource,
  );

  final walletRemoteDataSource = WalletRemoteDataSource(dioClient);
  final walletRepository = WalletRepositoryImpl(walletRemoteDataSource);

  final transactionRemoteDataSource = TransactionRemoteDataSource(dioClient);
  final transactionRepository = TransactionRepositoryImpl(
    transactionRemoteDataSource,
  );

  final categoryRemoteDataSource = CategoryRemoteDataSource(dioClient);
  final categoryRepository = CategoryRepositoryImpl(categoryRemoteDataSource);

  final statisticsRemoteDataSource = StatisticsRemoteDataSource(dioClient);
  final statisticsRepository = StatisticsRepositoryImpl(
    statisticsRemoteDataSource,
  );

  // Initialize Domain Layer (Use Cases)
  final loginUseCase = LoginUseCase(authRepository);
  final registerUseCase = RegisterUseCase(authRepository);
  final logoutUseCase = LogoutUseCase(authRepository);
  final getCurrentUserUseCase = GetCurrentUserUseCase(authRepository);

  final getDashboardUseCase = GetDashboardUseCase(dashboardRepository);
  final getMonthlyStatisticsUseCase = GetMonthlyStatisticsUseCase(
    dashboardRepository,
  );

  final getWalletsUseCase = GetWalletsUseCase(walletRepository);
  final createWalletUseCase = CreateWalletUseCase(walletRepository);
  final updateWalletUseCase = UpdateWalletUseCase(walletRepository);
  final deleteWalletUseCase = DeleteWalletUseCase(walletRepository);

  final getTransactionsUseCase = GetTransactionsUseCase(transactionRepository);
  final createTransactionUseCase = CreateTransactionUseCase(
    transactionRepository,
  );
  final updateTransactionUseCase = UpdateTransactionUseCase(
    transactionRepository,
  );
  final deleteTransactionUseCase = DeleteTransactionUseCase(
    transactionRepository,
  );
  final getTransactionCategoriesUseCase = GetTransactionCategoriesUseCase(
    transactionRepository,
  );

  final getCategoriesUseCase = GetCategoriesUseCase(categoryRepository);
  final createCategoryUseCase = CreateCategoryUseCase(categoryRepository);
  final updateCategoryUseCase = UpdateCategoryUseCase(categoryRepository);
  final deleteCategoryUseCase = DeleteCategoryUseCase(categoryRepository);

  final getStatisticsUseCase = GetStatisticsUseCase(statisticsRepository);

  runApp(
    MultiRepositoryProvider(
      providers: [
        RepositoryProvider.value(value: authRepository),
        RepositoryProvider.value(value: dashboardRepository),
        RepositoryProvider.value(value: walletRepository),
        RepositoryProvider.value(value: transactionRepository),
        RepositoryProvider.value(value: categoryRepository),
        RepositoryProvider.value(value: statisticsRepository),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<AuthBloc>(
            create: (context) => AuthBloc(
              loginUseCase: loginUseCase,
              registerUseCase: registerUseCase,
              logoutUseCase: logoutUseCase,
              getCurrentUserUseCase: getCurrentUserUseCase,
              secureStorageService: secureStorageService,
            ),
          ),
          BlocProvider<DashboardBloc>(
            create: (context) => DashboardBloc(
              getDashboardUseCase: getDashboardUseCase,
              getMonthlyStatisticsUseCase: getMonthlyStatisticsUseCase,
            ),
          ),
          BlocProvider<WalletBloc>(
            create: (context) => WalletBloc(
              getWalletsUseCase: getWalletsUseCase,
              createWalletUseCase: createWalletUseCase,
              updateWalletUseCase: updateWalletUseCase,
              deleteWalletUseCase: deleteWalletUseCase,
            ),
          ),
          BlocProvider<TransactionBloc>(
            create: (context) => TransactionBloc(
              getTransactionsUseCase: getTransactionsUseCase,
              createTransactionUseCase: createTransactionUseCase,
              updateTransactionUseCase: updateTransactionUseCase,
              deleteTransactionUseCase: deleteTransactionUseCase,
              getCategoriesUseCase: getTransactionCategoriesUseCase,
            ),
          ),
          BlocProvider<CategoryBloc>(
            create: (context) => CategoryBloc(
              getCategoriesUseCase: getCategoriesUseCase,
              createCategoryUseCase: createCategoryUseCase,
              updateCategoryUseCase: updateCategoryUseCase,
              deleteCategoryUseCase: deleteCategoryUseCase,
            ),
          ),
          BlocProvider<StatisticsBloc>(
            create: (context) =>
                StatisticsBloc(getStatisticsUseCase: getStatisticsUseCase),
          ),
          BlocProvider<SettingsBloc>(
            create: (context) =>
                SettingsBloc(sharedPreferences: sharedPreferences)..add(LoadSettings()),
          ),
        ],
        child: const SpendlyApp(),
      ),
    ),
  );
}

class SpendlyApp extends StatelessWidget {
  const SpendlyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsBloc, SettingsState>(
      builder: (context, settingsState) {
        return MaterialApp.router(
          title: 'Spendly',
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: settingsState.darkMode ? ThemeMode.dark : ThemeMode.light,
          routerConfig: AppRouter.router,
          debugShowCheckedModeBanner: false,
        );
      },
    );
  }
}
