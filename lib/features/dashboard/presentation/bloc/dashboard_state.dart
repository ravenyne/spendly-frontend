import 'package:equatable/equatable.dart';
import '../../data/models/dashboard_model.dart';
import '../../data/models/monthly_statistic_model.dart';

abstract class DashboardState extends Equatable {
  const DashboardState();

  @override
  List<Object?> get props => [];
}

class DashboardInitial extends DashboardState {}

class DashboardLoading extends DashboardState {}

class DashboardLoaded extends DashboardState {
  final DashboardModel dashboard;
  final List<MonthlyStatisticModel> statistics;

  const DashboardLoaded({required this.dashboard, required this.statistics});

  @override
  List<Object?> get props => [dashboard, statistics];
}

class DashboardError extends DashboardState {
  final String message;

  const DashboardError(this.message);

  @override
  List<Object?> get props => [message];
}
