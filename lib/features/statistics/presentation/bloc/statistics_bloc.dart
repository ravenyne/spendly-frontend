import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_statistics_usecase.dart';
import 'statistics_event.dart';
import 'statistics_state.dart';

class StatisticsBloc extends Bloc<StatisticsEvent, StatisticsState> {
  final GetStatisticsUseCase _getStatisticsUseCase;

  StatisticsBloc({required GetStatisticsUseCase getStatisticsUseCase})
    : _getStatisticsUseCase = getStatisticsUseCase,
      super(StatisticsInitial()) {
    on<LoadStatistics>(_onLoadStatistics);
    on<ChangeMonth>(_onChangeMonth);
    on<RefreshStatistics>(_onRefreshStatistics);
  }

  Future<void> _onLoadStatistics(
    LoadStatistics event,
    Emitter<StatisticsState> emit,
  ) async {
    emit(StatisticsLoading());
    try {
      final data = await _getStatisticsUseCase();
      emit(StatisticsLoaded(data: data, selectedMonth: DateTime.now()));
    } catch (e) {
      emit(
        StatisticsError('Failed to load statistics data. Please try again.'),
      );
    }
  }

  void _onChangeMonth(ChangeMonth event, Emitter<StatisticsState> emit) {
    if (state is StatisticsLoaded) {
      final currentState = state as StatisticsLoaded;
      emit(
        StatisticsLoaded(data: currentState.data, selectedMonth: event.month),
      );
    }
  }

  Future<void> _onRefreshStatistics(
    RefreshStatistics event,
    Emitter<StatisticsState> emit,
  ) async {
    if (state is StatisticsLoaded) {
      final currentState = state as StatisticsLoaded;
      try {
        final data = await _getStatisticsUseCase();
        emit(
          StatisticsLoaded(
            data: data,
            selectedMonth: currentState.selectedMonth,
          ),
        );
      } catch (e) {
        emit(
          StatisticsError('Failed to load statistics data. Please try again.'),
        );
      }
    } else {
      emit(StatisticsLoading());
      try {
        final data = await _getStatisticsUseCase();
        emit(StatisticsLoaded(data: data, selectedMonth: DateTime.now()));
      } catch (e) {
        emit(
          StatisticsError('Failed to load statistics data. Please try again.'),
        );
      }
    }
  }
}
