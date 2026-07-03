import 'package:flutter/foundation.dart';

@immutable
abstract class StatisticsEvent {}

class LoadStatistics extends StatisticsEvent {}

class ChangeMonth extends StatisticsEvent {
  final DateTime month;
  ChangeMonth(this.month);
}

class RefreshStatistics extends StatisticsEvent {}
