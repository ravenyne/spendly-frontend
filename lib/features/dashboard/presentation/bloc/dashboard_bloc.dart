import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_dashboard_usecase.dart';
import '../../domain/usecases/get_monthly_statistics_usecase.dart';
import 'dashboard_event.dart';
import 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  final GetDashboardUseCase _getDashboardUseCase;
  final GetMonthlyStatisticsUseCase _getMonthlyStatisticsUseCase;

  DashboardBloc({
    required GetDashboardUseCase getDashboardUseCase,
    required GetMonthlyStatisticsUseCase getMonthlyStatisticsUseCase,
  }) : _getDashboardUseCase = getDashboardUseCase,
       _getMonthlyStatisticsUseCase = getMonthlyStatisticsUseCase,
       super(DashboardInitial()) {
    on<LoadDashboard>(_onLoadDashboard);
    on<RefreshDashboard>(_onRefreshDashboard);
  }

  Future<void> _onLoadDashboard(
    LoadDashboard event,
    Emitter<DashboardState> emit,
  ) async {
    emit(DashboardLoading());
    await _fetchData(emit);
  }

  Future<void> _onRefreshDashboard(
    RefreshDashboard event,
    Emitter<DashboardState> emit,
  ) async {
    // Only difference is we don't necessarily want a hard UI Shimmer Loading state here
    // if we wanted seamless refresh, but prompt requires RefreshIndicator to reload.
    // For simplicity, we just fetch data again.
    await _fetchData(emit);
  }

  Future<void> _fetchData(Emitter<DashboardState> emit) async {
    try {
      final dashboardResult = await _getDashboardUseCase();
      final statsResult = await _getMonthlyStatisticsUseCase();

      emit(
        DashboardLoaded(dashboard: dashboardResult, statistics: statsResult),
      );
    } catch (e) {
      emit(
        const DashboardError(
          'Failed to load dashboard data. Please try again.',
        ),
      );
    }
  }
}
