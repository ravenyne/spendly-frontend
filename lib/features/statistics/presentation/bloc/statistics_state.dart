import 'package:flutter/foundation.dart';
import '../../domain/entities/statistics_entity.dart';

@immutable
abstract class StatisticsState {}

class StatisticsInitial extends StatisticsState {}

class StatisticsLoading extends StatisticsState {}

class StatisticsLoaded extends StatisticsState {
  final StatisticsEntity data;
  final DateTime selectedMonth;

  StatisticsLoaded({required this.data, required this.selectedMonth});
}

class StatisticsError extends StatisticsState {
  final String message;

  StatisticsError(this.message);
}
